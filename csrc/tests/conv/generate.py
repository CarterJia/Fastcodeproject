"""Generate standalone convolution fixtures; no SiLU or BN computation."""
import argparse
import csv
import json
from pathlib import Path
import struct
import torch
import torch.nn.functional as F

ROOT = Path(__file__).resolve().parents[3]

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--suite', choices=['small', 'yolo', 'tiles'], default='small')
    p.add_argument('--output', type=Path, required=True)
    args = p.parse_args()
    torch.set_num_threads(1)
    torch.manual_seed(645)
    # n, cin, h, w, cout, kh, kw, sh, sw, ph, pw, bias_present
    cases = [(1,3,9,11,16,3,3,2,2,1,1,1),
             (2,5,7,9,7,3,3,1,1,1,1,1),
             (1,3,5,7,5,1,1,1,1,0,0,1),
             (1,4,8,10,3,3,3,2,2,0,0,0),
             (1,1,1,1,1,3,3,1,1,1,1,1)]
    if args.suite == 'tiles':
        # Exercise 96-position boundaries, channel tails, batches and padding.
        # Spatial kernels and strides remain square in every case.
        cases = [(2,3,7,width,7,1,1,1,1,0,0,1)
                 for width in (95,96,97,191,192,193)]
        cases += [(2,3,7,(width-1)*s+1,7,3,3,s,s,1,1,0)
                  for s in (1,2) for width in (96,112,113,193)]
    if args.suite == 'yolo':
        cases = []
        path = ROOT / 'computation reference/YOLOv8n-CONV-WORKLOADS.csv'
        with path.open() as f:
            for row in csv.DictReader(f):
                keys = ['batch','input_channels','input_height','input_width',
                        'output_channels','kernel_height','kernel_width']
                dims = tuple(int(row[k]) for k in keys)
                s, pad = int(row['stride']), int(row['padding'])
                case = dims + (s,s,pad,pad,1)
                if case not in cases:
                    cases.append(case)
    args.output.mkdir(parents=True, exist_ok=True)
    names = []
    with torch.inference_mode():
        for i, dims in enumerate(cases):
            n,ci,h,w,co,kh,kw,sh,sw,ph,pw,has_bias = dims
            x = torch.randn(n,ci,h,w)
            weights = torch.randn(co,ci,kh,kw) / (ci*kh*kw)**0.5
            bias = torch.randn(co) if has_bias else None
            expected = F.conv2d(x,weights,bias,stride=(sh,sw),padding=(ph,pw))
            name = f'case_{i:03d}.bin'
            with (args.output / name).open('wb') as f:
                f.write(b'CONV001\0')
                f.write(struct.pack('<12q', *dims))
                for t in [x, weights] + ([bias] if has_bias else []) + [expected]:
                    f.write(t.contiguous().numpy().astype('<f4',copy=False).tobytes())
            names.append(name)
    (args.output/'manifest.txt').write_text('\n'.join(names)+'\n')
    (args.output/'metadata.json').write_text(json.dumps(
        {'suite':args.suite,'seed':645,'torch':torch.__version__,
         'data':'synthetic random tensors; YOLO suite uses actual model shapes',
         'dimensions':cases},indent=2)+'\n')
    print(f'Generated {len(cases)} cases in {args.output}')

if __name__ == '__main__':
    main()
