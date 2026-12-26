#pragma once
#include <cstddef>
extern "C" size_t pt_r1_vlmax();
using R1Kernel = void (*)(float* const*, size_t, const float*);
extern "C" void pt_r1_seg_h1_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h1_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h2_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h2_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h2_p2(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h3_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h3_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h3_p2(float* const*,size_t,const float*);
extern "C" void pt_r1_seg_h3_p3(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h1_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h1_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h2_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h2_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h2_p2(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h3_p0(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h3_p1(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h3_p2(float* const*,size_t,const float*);
extern "C" void pt_r1_stride_h3_p3(float* const*,size_t,const float*);
inline R1Kernel R1GetKernel(unsigned h,unsigned p,bool strided) {
  switch (h*4+p) {
  case 4: return strided ? pt_r1_stride_h1_p0 : pt_r1_seg_h1_p0;
  case 5: return strided ? pt_r1_stride_h1_p1 : pt_r1_seg_h1_p1;
  case 8: return strided ? pt_r1_stride_h2_p0 : pt_r1_seg_h2_p0;
  case 9: return strided ? pt_r1_stride_h2_p1 : pt_r1_seg_h2_p1;
  case 10: return strided ? pt_r1_stride_h2_p2 : pt_r1_seg_h2_p2;
  case 12: return strided ? pt_r1_stride_h3_p0 : pt_r1_seg_h3_p0;
  case 13: return strided ? pt_r1_stride_h3_p1 : pt_r1_seg_h3_p1;
  case 14: return strided ? pt_r1_stride_h3_p2 : pt_r1_seg_h3_p2;
  case 15: return strided ? pt_r1_stride_h3_p3 : pt_r1_seg_h3_p3;
  default: return nullptr;
  }
}
