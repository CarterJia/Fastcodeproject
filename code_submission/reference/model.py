"""Explicit YOLOv8n architecture using Ultralytics' reusable blocks."""
import torch
from torch import nn
from ultralytics.nn.modules import Conv, C2f, SPPF, Concat, Detect
from ultralytics.utils.torch_utils import fuse_conv_and_bn


class YOLOv8Detect(Detect):
    # Use the original YOLOv8 classification-head convolution structure.
    legacy = True


class LayerByLayerYOLOv8n(nn.Module):
    # -1 means previous output; other indices are saved skip connections.
    sources = (-1, -1, -1, -1, -1, -1, -1, -1, -1, -1,
               -1, (-1, 6), -1, -1, (-1, 4), -1,
               -1, (-1, 12), -1, -1, (-1, 9), -1, (15, 18, 21))

    def __init__(self):
        super().__init__()
        # Tensors use NCHW: batch, channels, height, width.
        # Conv(c1, c2, k, s): input/output channels, square kernel size, stride.
        # These Conv blocks include batch normalization and SiLU activation;
        # automatic padding preserves H/W for stride 1, and stride 2 halves H/W.
        # C2f(c1, c2, n, shortcut): input/output channels, number of internal
        # Bottleneck blocks, and whether those bottlenecks use residual addition.
        # C2f defaults: shortcut=False, groups=1, hidden channels=int(c2 * 0.5).
        # SPPF(c1, c2, k): input/output channels and max-pooling kernel size;
        # three stride-1 pooling stages preserve H/W and aggregate spatial context.
        # Concat(1): concatenate along the channel axis, not elementwise addition.
        self.model = nn.ModuleList([
            # 0: 3 RGB input channels -> 16 output channels; 3x3 kernel, stride 2.
            Conv(3, 16, 3, 2),
            # 1: 16 -> 32 channels; 3x3 kernel, stride 2.
            Conv(16, 32, 3, 2),
            # 2: 32 -> 32 channels; 1 bottleneck with residual addition.
            C2f(32, 32, n=1, shortcut=True),
            # 3: 32 -> 64 channels; 3x3 kernel, stride 2.
            Conv(32, 64, 3, 2),
            # 4: 64 -> 64 channels; 2 bottlenecks with residual addition.
            C2f(64, 64, n=2, shortcut=True),
            # 5: 64 -> 128 channels; 3x3 kernel, stride 2.
            Conv(64, 128, 3, 2),
            # 6: 128 -> 128 channels; 2 bottlenecks with residual addition.
            C2f(128, 128, n=2, shortcut=True),
            # 7: 128 -> 256 channels; 3x3 kernel, stride 2.
            Conv(128, 256, 3, 2),
            # 8: 256 -> 256 channels; 1 bottleneck with residual addition.
            C2f(256, 256, n=1, shortcut=True),
            # 9: 256 -> 256 channels; repeated 5x5 max pooling, padding 2.
            SPPF(256, 256, k=5),
            # 10: double H/W using nearest-neighbor sampling; keep 256 channels.
            nn.Upsample(scale_factor=2, mode="nearest"),
            # 11: channel axis=1; join layers 10 (256 channels) and 6 (128) -> 384.
            Concat(1),
            # 12: 384 -> 128 channels; 1 bottleneck, no residual addition.
            C2f(384, 128, n=1),
            # 13: double H/W using nearest-neighbor sampling; keep 128 channels.
            nn.Upsample(scale_factor=2, mode="nearest"),
            # 14: channel axis=1; join layers 13 (128 channels) and 4 (64) -> 192.
            Concat(1),
            # 15: 192 -> 64 channels; 1 bottleneck, no residual addition.
            C2f(192, 64, n=1),
            # 16: 64 -> 64 channels; 3x3 kernel, stride 2.
            Conv(64, 64, 3, 2),
            # 17: channel axis=1; join layers 16 (64 channels) and 12 (128) -> 192.
            Concat(1),
            # 18: 192 -> 128 channels; 1 bottleneck, no residual addition.
            C2f(192, 128, n=1),
            # 19: 128 -> 128 channels; 3x3 kernel, stride 2.
            Conv(128, 128, 3, 2),
            # 20: channel axis=1; join layers 19 (128 channels) and 9 (256) -> 384.
            Concat(1),
            # 21: 384 -> 256 channels; 1 bottleneck, no residual addition.
            C2f(384, 256, n=1),
            # 22: nc=80 object classes; ch lists input channels from layers 15,
            # 18, 21, respectively. Default reg_max=16 bins per box side for DFL;
            # default end2end=False uses ordinary predictions followed by NMS.
            YOLOv8Detect(nc=80, ch=(64, 128, 256)),
        ])
        # Original YOLOv8 checkpoints use SiLU here; newer SPPF defaults omit it.
        self.model[9].cv1.act = nn.SiLU(inplace=True)
        # Feature-map spacing in input pixels for the three detection scales:
        # at 640x640 input, strides 8/16/32 correspond to 80x80/40x40/20x20 grids.
        self.model[-1].stride = torch.tensor([8., 16., 32.])
        # Ultralytics changes BN settings during model initialization.
        # eps stabilizes variance normalization; momentum weights new batch
        # statistics during training (inference uses the stored running stats).
        for module in self.modules():
            if isinstance(module, nn.BatchNorm2d):
                module.eps, module.momentum = 1e-3, 0.03

    def fuse(self):
        self.eval()
        for module in self.modules():
            if isinstance(module, Conv) and hasattr(module, "bn"):
                module.conv = fuse_conv_and_bn(module.conv, module.bn)
                delattr(module, "bn")
                module.forward = module.forward_fuse
        return self

    def forward(self, x, observer=None):
        saved = []
        for index, (layer, source) in enumerate(zip(self.model, self.sources)):
            if isinstance(source, tuple):
                inputs = [x if j == -1 else saved[j] for j in source]
            else:
                inputs = x if source == -1 else saved[source]
            x = layer(inputs)
            saved.append(x)
            if observer is not None:
                observer(index, layer, source, x)
        return x
