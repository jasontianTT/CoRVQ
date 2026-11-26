#pragma once
#include "paths.h"
#include "../generated/candidates.h"
#include "../generated/full_cast.h"
#include "../generated/full_cast_clang.h"
#include "seqfor.h"
#ifndef R10_K230
#include "parfor.h"
#endif
namespace r11 {
struct Choice{unsigned mode=0,prefix=0;};
struct Selection{std::string identity="UNLOCKED_FALLBACK_S36";std::map<r10::Key,Choice>entries;};
inline const Selection* active_selection=nullptr;
inline r10::Trace Describe(unsigned n,const std::vector<unsigned>&q,Choice c){
 r10::Trace t{{c.mode,c.prefix}};if(q.empty()||q.size()>3)return {};
 unsigned h=q.size(),p=r10::Prefix(q);uint64_t width=pt_r1_vlmax(),groups=uint64_t{1}<<(n-h);
 if(c.mode==0||c.mode==5){r10::Simulator<qsim::SequentialFor,r10::S36>base(1);r10::Simulator<qsim::SequentialFor,r10::Half>half(1);return c.mode==0?base.Describe(n,q):half.Describe(n,q);}
 if(c.mode>=1&&c.mode<=4){auto a=r10::Plan(n,q,width,c.prefix);t.prefix=c.prefix;t.vl=a.unit;t.batch=a.batch;t.span=a.span;return t;}
 if(c.mode==18||c.mode==19){width*=4;if(groups<width)return Describe(n,q,{});unsigned free=0,b=0,k=0;while((1u<<free)<width){if(k<h&&q[k]==b)++k;else ++free;++b;}t.prefix=p;t.vl=width;t.span=k==h?groups:uint64_t{1}<<(q[k]-k);t.batch=std::min(uint64_t{256},t.span);return t;}
 if(c.mode==8||c.mode==13||c.mode==14){t.prefix=std::min(p,2u);t.vl=std::min(width,groups);t.batch=std::min(c.mode==14?width:uint64_t{256},groups);if(c.mode==13){auto a=r10::Plan(n,q,width,p);t.vl=a.unit;}return t;}
 if(c.mode==9){if(p==h||q[p]-p>2||h+q[p]-p>3||q[p]>2){return Describe(n,q,{});}unsigned r=q[p]-p;uint64_t C=1u<<r,outer=groups/C,span=p+1==h?outer:uint64_t{1}<<(q[p+1]-(p+1)-r);t.prefix=p;t.batch=std::min(uint64_t{256}/C,span)*C;t.vl=std::min(width,t.batch/C);t.span=span*C;return t;}
 if((c.mode>=10&&c.mode<=12)||(c.mode>=15&&c.mode<=17)){unsigned m=c.mode>=15?c.mode-5:c.mode;if(m==11)width*=2;if(m==12)width/=2;if(groups<width)return Describe(n,q,{});unsigned free=0,b=0,k=0;while((1u<<free)<width){if(k<h&&q[k]==b)++k;else ++free;++b;}t.prefix=p;t.vl=width;t.span=k==h?groups:uint64_t{1}<<(q[k]-k);t.batch=std::min(uint64_t{256},t.span);return t;}
 return t;
}
template<class For,class F> void Owners(const For& loop,uint64_t logical_work,uint64_t count,F&& fn){
#ifndef R10_K230
 if constexpr(std::is_same<For,qsim::ParallelFor>::value){qsim::ParallelForT<1>(logical_work>=1024?loop.num_threads:1).Run(count,std::forward<F>(fn));return;}
#endif
 loop.Run(count,std::forward<F>(fn));
}
// All matched paths enumerate only actual batch owners. This is shared plumbing,
// not a claimed new parallelization algorithm.
template<class For> void Owner(const For& loop,unsigned n,const std::vector<unsigned>&q,float*s,const float*m,unsigned access,unsigned p){
 auto a=r10::Plan(n,q,pt_r1_vlmax(),p);auto kernel=access==1||access==2?R1GetKernel(a.h,p,access==2):access==3?R10Auto(a.h,p):R10Cast(a.h,p,a.unit);
 if(!kernel)throw std::logic_error("owner kernel");unsigned packed=std::min(p,2u),streams=1u<<(a.h-packed);uint64_t offsets[8]={};
 for(unsigned t=0;t<streams;++t)offsets[t]=2*r1::Offset(t<<packed,q);
 Owners(loop,a.callbacks,a.groups/a.batch,[&](unsigned,unsigned,uint64_t b){float* ptr[8];auto base=s+2*r1::Base(b*a.batch,q);for(unsigned t=0;t<streams;++t)ptr[t]=base+offsets[t];kernel(ptr,a.batch,m);});
}
template<class For> void Indexed(const For& loop,unsigned n,const std::vector<unsigned>&q,float*s,const float*m,unsigned requested_batch=256,unsigned limit=0){
 unsigned p=std::min(r10::Prefix(q),2u),h=q.size(),streams=1u<<(h-p);uint64_t groups=uint64_t{1}<<(n-h),batch=std::min(uint64_t{requested_batch},groups);unsigned indices[256];uint64_t off[8];
 for(unsigned j=0;j<batch;++j)indices[j]=8*r1::Base(j,q);
 for(unsigned t=0;t<streams;++t)off[t]=2*r1::Offset(t<<p,q);
 auto kernel=limit?R11IndexShort(h,p,limit):R11Index(h,p);if(!kernel||batch<limit)throw std::logic_error("indexed kernel");
 Owners(loop,groups/std::min(uint64_t(pt_r1_vlmax()),groups),groups/batch,[&](unsigned,unsigned,uint64_t b){float*ptr[8];auto base=s+2*r1::Base(b*batch,q);for(unsigned t=0;t<streams;++t)ptr[t]=base+off[t];kernel(ptr,batch,m,indices);});
}
inline bool FoldSupported(const std::vector<unsigned>&q){unsigned p=r10::Prefix(q);if(p==q.size())return false;unsigned r=q[p]-p;return r>=1&&r<=2&&q.size()+r<=3&&p+r<=2&&R11Fold(q.size(),p,r);}
template<class For> void Folded(const For&loop,unsigned n,const std::vector<unsigned>&q,float*s,const float*m){
 unsigned h=q.size(),p=r10::Prefix(q),r=q[p]-p,C=1u<<r,low=1u<<p,streams=1u<<(h-p);auto kernel=R11Fold(h,p,r);if(!kernel)throw std::logic_error("fold kernel");
 uint64_t groups=uint64_t{1}<<(n-h),outer=groups/C,span=p+1==h?outer:uint64_t{1}<<(q[p+1]-(p+1)-r),batch=std::min(uint64_t{256}/C,span),offset[8];
 for(unsigned t=0;t<streams;++t)offset[t]=2*r1::Offset(t<<p,q);
 Owners(loop,groups/std::min(uint64_t(pt_r1_vlmax()),groups),outer/batch,[&](unsigned,unsigned,uint64_t b){float*ptr[8];auto base=s+2*r1::Base(b*batch*C,q);for(unsigned t=0;t<streams;++t)ptr[t]=base+offset[t];kernel(ptr,batch,m);});
}
template<class For> bool FullCast(const For&loop,unsigned n,const std::vector<unsigned>&q,float*s,const float*m,unsigned width,bool clang=false){
 unsigned free=0,b=0,k=0,mask=0,h=q.size();uint64_t groups=uint64_t{1}<<(n-h);if(groups<width||(width!=2&&width!=4&&width!=8&&width!=16&&width!=32))return false;
 while((1u<<free)<width){if(k<h&&q[k]==b){mask|=1u<<b;++k;}else ++free;++b;}
 auto kernel=clang?R11ClangCast(width,h,mask):R11FullCast(width,h,mask);if(!kernel)throw std::logic_error("full CAST family");
 uint64_t span=k==h?groups:uint64_t{1}<<(q[k]-k),batch=std::min(uint64_t{256},span),off[8];unsigned streams=1u<<(h-k);
 for(unsigned t=0;t<streams;++t)off[t]=2*r1::Offset(t<<k,q);
 Owners(loop,groups/std::min(uint64_t(pt_r1_vlmax()),groups),groups/batch,[&](unsigned,unsigned,uint64_t owner){float*ptr[8];auto base=s+2*r1::Base(owner*batch,q);for(unsigned t=0;t<streams;++t)ptr[t]=base+off[t];kernel(ptr,batch,m);});return true;
}
template<class For,unsigned Mode> class Simulator {
 public:
 using fp_type=float;using StateSpace=qsim::StateSpaceBasic<For,float>;using State=typename StateSpace::State;
 explicit Simulator(unsigned t):loop_(t),fallback_(t),half_(t){}
 Choice Choose(unsigned n,const std::vector<unsigned>&q)const{
  if(q.empty()||q.size()>3)return {};
  if constexpr(Mode==20){if(active_selection){auto it=active_selection->entries.find(r10::Features(n,q,pt_r1_vlmax()));if(it!=active_selection->entries.end())return it->second;}return {};}
  return {Mode,r10::Prefix(q)};
 }
 void ApplyChoice(Choice c,const std::vector<unsigned>&q,const float*m,State&s)const{
  if(q.empty()||q.size()>3||c.mode==0){fallback_.ApplyGate(q,m,s);return;}
  if(c.mode==5){half_.ApplyGate(q,m,s);return;}
  if(c.mode<=4){Owner(loop_,s.num_qubits(),q,s.get(),m,c.mode,c.prefix);return;}
  if(c.mode==8){Indexed(loop_,s.num_qubits(),q,s.get(),m);return;}
  if(c.mode==13){auto a=r10::Plan(s.num_qubits(),q,pt_r1_vlmax(),r10::Prefix(q));Indexed(loop_,s.num_qubits(),q,s.get(),m,256,a.unit<pt_r1_vlmax()?unsigned(a.unit):0);return;}
  if(c.mode==14){Indexed(loop_,s.num_qubits(),q,s.get(),m,pt_r1_vlmax());return;}
  if(c.mode==9){if(FoldSupported(q)){Folded(loop_,s.num_qubits(),q,s.get(),m);return;}fallback_.ApplyGate(q,m,s);return;}
  if(c.mode>=10&&c.mode<=12){unsigned w=pt_r1_vlmax();if(c.mode==11)w*=2;if(c.mode==12)w/=2;if(!FullCast(loop_,s.num_qubits(),q,s.get(),m,w))fallback_.ApplyGate(q,m,s);return;}
  if(c.mode>=15&&c.mode<=17){unsigned w=pt_r1_vlmax();if(c.mode==16)w*=2;if(c.mode==17)w/=2;if(!FullCast(loop_,s.num_qubits(),q,s.get(),m,w,true))fallback_.ApplyGate(q,m,s);return;}
  if(c.mode==18||c.mode==19){if(!FullCast(loop_,s.num_qubits(),q,s.get(),m,4*pt_r1_vlmax(),c.mode==19))fallback_.ApplyGate(q,m,s);return;}
  throw std::logic_error("unadmitted R11 choice");
 }
 void ApplyGate(const std::vector<unsigned>&q,const float*m,State&s)const{
   ApplyChoice(Choose(s.num_qubits(),q),q,m,s);
 }
 void ApplyControlledGate(const std::vector<unsigned>&q,const std::vector<unsigned>&c,uint64_t mask,const float*m,State&s)const{if(c.empty())ApplyGate(q,m,s);else fallback_.ApplyControlledGate(q,c,mask,m,s);}
 std::complex<double> ExpectationValue(const std::vector<unsigned>&q,const float*m,const State&s)const{return fallback_.ExpectationValue(q,m,s);}
 static unsigned SIMDRegisterSize(){return pt_r1_vlmax();}
 private:For loop_;r5future::Selective<For> fallback_;r10::Simulator<For,r10::Half> half_;
};
}
