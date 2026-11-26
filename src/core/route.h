#pragma once
#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>
#include "../generated/kernels.h"

namespace r1 {
enum class Policy { OriginalDomain, BoundaryOnly, PrefixPacked, Unpacked, PrefixSplit };
struct Plan {
  unsigned h=0,p=0,fields=0;
  uint64_t groups=0,span=0,unit=0,batch=0,owner_stride=0,callbacks=0;
  bool supported=false;
};
inline Plan MakePlan(unsigned n,const std::vector<unsigned>& qs,uint64_t width,
                     Policy policy=Policy::PrefixPacked,uint64_t batch_cap=256) {
  if (!width || (width&(width-1)) || !batch_cap || (batch_cap&(batch_cap-1)))
    throw std::invalid_argument("width and batch cap must be positive powers of two");
  if (!n || n>=63 || qs.empty() || !std::is_sorted(qs.begin(),qs.end()) ||
      std::adjacent_find(qs.begin(),qs.end())!=qs.end() || qs.back()>=n)
    throw std::invalid_argument("invalid state size or ordered distinct targets");
  Plan a; a.h=static_cast<unsigned>(qs.size());
  if (a.h>3) return a;
  if (policy==Policy::PrefixPacked || policy==Policy::PrefixSplit) {
    const unsigned cap=policy==Policy::PrefixSplit?3u:2u;
    while (a.p<std::min(a.h,cap) && qs[a.p]==a.p) ++a.p;
  } else if (policy!=Policy::Unpacked && qs[0]==0) a.p=1;
  a.fields=2u<<std::min(a.p,2u); a.groups=uint64_t{1}<<(n-a.h);
  a.span=a.p==a.h ? a.groups : uint64_t{1}<<(qs[a.p]-a.p);
  if (policy==Policy::OriginalDomain && a.span<width && !(a.h==1 && a.p==1)) return a;
  a.unit=std::min({width,a.span,a.groups});
  a.batch=std::min(a.span,std::max(batch_cap,width));
  a.owner_stride=a.batch/a.unit; a.callbacks=a.groups/a.unit;
  a.supported=true; return a;
}
// Insert target zero bits into a compressed non-target group number.
inline uint64_t Base(uint64_t i,const std::vector<unsigned>& qs) {
  for (unsigned q:qs) {
    const uint64_t low=(uint64_t{1}<<q)-1;
    i=(i&low)|((i&~low)<<1);
  }
  return i;
}
inline uint64_t Offset(unsigned member,const std::vector<unsigned>& qs) {
  uint64_t out=0;
  for(unsigned k=0;k<qs.size();++k) if(member&(1u<<k)) out|=uint64_t{1}<<qs[k];
  return out;
}
template<class For>
void Apply(const For& loop,const Plan& plan,const std::vector<unsigned>& qs,
           float* data,const float* matrix,bool strided) {
  if(!plan.supported) throw std::invalid_argument("fallback required");
  auto kernel=R1GetKernel(plan.h,plan.p,strided);
  if(!kernel) throw std::logic_error("missing kernel family");
  // Precompute gate offsets once; callbacks do no dynamic allocation.
  uint64_t offsets[8]={};
  const unsigned packed=std::min(plan.p,2u);
  for(unsigned s=0;s<(1u<<(plan.h-packed));++s) offsets[s]=2*Offset(s<<packed,qs);
  loop.Run(plan.callbacks,[&](unsigned,unsigned,uint64_t block) {
    if(block&(plan.owner_stride-1)) return;
    float* streams[8];
    float* base=data+2*Base(block*plan.unit,qs);
    for(unsigned s=0;s<(1u<<(plan.h-packed));++s) streams[s]=base+offsets[s];
    kernel(streams,plan.batch,matrix);
  });
}
}  // namespace r1
