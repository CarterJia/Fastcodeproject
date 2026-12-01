#pragma once
void stride2_direct(const float*x,const float*w,float*y,int ci,int co,int hi,int wi);
void stride2_direct_block16(const float*x,const float*w,float*y,int ci,int co,int hi,int wi);
