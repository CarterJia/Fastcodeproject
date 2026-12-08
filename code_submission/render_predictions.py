"""Same class-aware NMS and drawing for native and PyTorch decoded outputs."""
import json
import numpy as np
from PIL import Image,ImageDraw

def render_predictions(image, prediction, names, output, confidence=0.25, iou_threshold=0.7):
    p=prediction[0].T
    cls=p[:,4:].argmax(axis=1);score=p[np.arange(len(p)),cls+4]
    take=np.flatnonzero(score>=confidence)
    center=p[take,:2];size=p[take,2:4]
    boxes=np.concatenate((center-size/2,center+size/2),axis=1)
    scores=score[take];classes=cls[take]
    order=np.argsort(-scores,kind='stable');keep=[]
    while len(order) and len(keep)<300:
        i=order[0];keep.append(int(i));rest=order[1:]
        a=np.maximum(boxes[i,:2],boxes[rest,:2]);b=np.minimum(boxes[i,2:],boxes[rest,2:])
        inter=np.prod(np.maximum(b-a,0),axis=1)
        area=np.prod(np.maximum(boxes[i,2:]-boxes[i,:2],0))
        other=np.prod(np.maximum(boxes[rest,2:]-boxes[rest,:2],0),axis=1)
        iou=inter/np.maximum(area+other-inter,1e-12)
        order=rest[(classes[rest]!=classes[i]) | (iou<=iou_threshold)]
    im=Image.open(image).convert('RGB');draw=ImageDraw.Draw(im);records=[]
    for i in keep:
        c=int(classes[i]);label=str(names[c]);box=boxes[i].tolist();prob=float(scores[i])
        color=((37*c+70)%200+55,(71*c+30)%200+55,(113*c+10)%200+55)
        x0,y0,x1,y1=box;x0=max(0,min(im.width-1,x0));x1=max(x0,min(im.width-1,x1));y0=max(0,min(im.height-1,y0));y1=max(y0,min(im.height-1,y1))
        draw.rectangle((x0,y0,x1,y1),outline=color,width=2)
        text=f'{label} {prob:.2f}';ty=max(0,y0-13)
        bounds=draw.textbbox((x0,ty),text);draw.rectangle(bounds,fill=color);draw.text((x0,ty),text,fill='black')
        records.append(dict(class_id=c,label=label,confidence=prob,xyxy=box))
    im.save(output)
    output.with_suffix('.json').write_text(json.dumps(dict(confidence_threshold=confidence,iou_threshold=iou_threshold,detections=records),indent=2))
