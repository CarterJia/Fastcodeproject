#!/usr/bin/env python3
"""Image I/O and visualization around the C YOLOv8n inference engine."""
import argparse,json,os,subprocess,tempfile
from pathlib import Path
import numpy as np
from PIL import Image,ImageOps
from render_predictions import render_predictions

def main():
    root=Path(__file__).resolve().parent
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('image',type=Path)
    p.add_argument('--weights',type=Path,default=root/'data/weights.f32')
    p.add_argument('--output',type=Path,default=Path('output'))
    p.add_argument('--threads',type=int,default=4)
    p.add_argument('--iterations',type=int,default=7)
    a=p.parse_args()
    if a.threads<1 or a.iterations<1:p.error('threads and iterations must be positive')
    if not (root/'yolo_native').exists():p.error('Run make first')
    im=ImageOps.exif_transpose(Image.open(a.image)).convert('RGB')
    scale=min(640/im.width,640/im.height)
    nw,nh=max(1,round(im.width*scale)),max(1,round(im.height*scale))
    left,top=(640-nw)//2,(640-nh)//2
    canvas=Image.new('RGB',(640,640),(114,114,114))
    canvas.paste(im.resize((nw,nh),Image.Resampling.BILINEAR),(left,top))
    a.output.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='yolov8-') as tmp:
        tmp=Path(tmp);inp=tmp/'input.f32';out=tmp/'predictions.f32'
        (np.asarray(canvas,dtype=np.float32)/np.float32(255)).tofile(inp)
        subprocess.run([str(root/'yolo_native'),str(a.weights.resolve()),str(inp),str(out),str(a.iterations),str(a.threads)],check=True)
        prediction=np.fromfile(out,dtype='<f4').reshape(8400,84).T[None].copy()
        np.save(a.output/'predictions.npy',prediction)
        # Preserve the raw decoded model output in PyTorch's [1,84,8400] order.
        prediction.tofile(a.output/'predictions.f32')
        draw=prediction.copy()
        draw[:,0,:]=(draw[:,0,:]-left)/(nw/im.width)
        draw[:,1,:]=(draw[:,1,:]-top)/(nh/im.height)
        draw[:,2,:]/=nw/im.width;draw[:,3,:]/=nh/im.height
        original=tmp/'original.png';im.save(original)
        names=json.loads((root/'data/classes.json').read_text())
        render_predictions(original,draw,names,a.output/'boxes.png')
    (a.output/'preprocessing.json').write_text(json.dumps(dict(original_size=list(im.size),resized_size=[nw,nh],padding_left=left,padding_top=top,model_shape=[1,84,8400]),indent=2))
    print('Outputs:',a.output.resolve())
    print((a.output/'boxes.json').read_text())
if __name__=='__main__':main()
