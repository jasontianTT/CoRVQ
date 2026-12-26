#pragma once
#include "kernels.h"
extern "C" void pt_r3_unit_h1_p0(float* const*,size_t,const float*);
extern "C" void pt_r3_unit_h1_p1(float* const*,size_t,const float*);
extern "C" void pt_r3_unit_h2_p0(float* const*,size_t,const float*);
extern "C" void pt_r3_unit_h2_p1(float* const*,size_t,const float*);
extern "C" void pt_r3_unit_h3_p0(float* const*,size_t,const float*);
extern "C" void pt_r3_unit_h3_p1(float* const*,size_t,const float*);
inline R1Kernel R3GetKernel(unsigned h,unsigned p,unsigned access) {
  if(access==2 && p<=1) { switch(h*4+p) {
    case 4: return pt_r3_unit_h1_p0;
    case 5: return pt_r3_unit_h1_p1;
    case 8: return pt_r3_unit_h2_p0;
    case 9: return pt_r3_unit_h2_p1;
    case 12: return pt_r3_unit_h3_p0;
    case 13: return pt_r3_unit_h3_p1;
    default: return nullptr; } }
  // Access 2 changes p=0/1 only; seg8 and split paths retain R1 segmented access.
  return R1GetKernel(h,p,access==1);
}
