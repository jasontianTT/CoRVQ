#pragma once
#include <map>
#include <string>
#include <tuple>
#include "selective.h"
#include "controls.h"
namespace r10 {
enum Access { S36=0, Segment=1, Stride=2, Auto=3, Cast=4, Half=5, Table=6 };
struct Path {unsigned access=S36,p=0;};
inline bool operator==(Path a,Path b){return a.access==b.access&&a.p==b.p;}
inline unsigned Prefix(const std::vector<unsigned>&q){unsigned p=0;while(p<q.size()&&q[p]==p)++p;return p;}
inline r1::Plan Plan(unsigned n,const std::vector<unsigned>&q,uint64_t width,unsigned p){
  auto a=r1::MakePlan(n,q,width,r1::Policy::PrefixSplit);
  if(!a.supported||p>Prefix(q))throw std::invalid_argument("illegal prefix");
  a.p=p;a.fields=2u<<std::min(p,2u);a.span=p==q.size()?a.groups:uint64_t{1}<<(q[p]-p);
  a.unit=std::min({width,a.span,a.groups});a.batch=std::min(uint64_t{256},a.span);
  // Widths above the retained batch cap are outside the R10 experiment contract.
  if(width>256)throw std::invalid_argument("R10 width exceeds batch cap");
  a.owner_stride=a.batch/a.unit;a.callbacks=a.groups/a.unit;return a;
}
// Predeclared n bucket (<=12 or 13..20), h, prefix and log2(min(C,256)/L).
// The span cap is the fixed batch limit, not a fitted circuit-dependent threshold.
using Key=std::tuple<unsigned,unsigned,unsigned,int>;
inline Key Features(unsigned n,const std::vector<unsigned>&q,uint64_t width){
  unsigned p=Prefix(q);uint64_t span=p==q.size()?uint64_t{1}<<(n-q.size()):uint64_t{1}<<(q[p]-p);
  span=std::min(span,uint64_t{256});int k=0;while(span>width){span>>=1;++k;}while(span<width){span<<=1;--k;}
  return {n<=12?12u:20u,unsigned(q.size()),p,k};
}
struct Selection {std::string identity="EMPTY_FALLBACK_S36";std::map<Key,Path> entries;};
inline const Selection* active_selection=nullptr;
struct Trace {Path path;unsigned prefix=0;uint64_t vl=0,batch=0,span=0;};
template<class For,unsigned Default=Table> class Simulator {
 public:
  using fp_type=float;using StateSpace=qsim::StateSpaceBasic<For,float>;using State=typename StateSpace::State;
  explicit Simulator(unsigned threads):loop_(threads),s36_(threads){}
  Path Choose(unsigned n,const std::vector<unsigned>&q)const {
    if(q.empty()||q.size()>3)return {};
    unsigned p=Prefix(q);auto width=pt_r1_vlmax();
    if constexpr(Default==S36)return {};
    if constexpr(Default==Half){
      if(r1::MakePlan(n,q,width,r1::Policy::OriginalDomain).supported)return {};
      auto a=Plan(n,q,width,p);return p>=2&&a.span>=std::max(uint64_t{1},width/2)?Path{Segment,p}:Path{};
    }
    if constexpr(Default==Table){if(active_selection){auto it=active_selection->entries.find(Features(n,q,width));if(it!=active_selection->entries.end())return it->second;}return {};}
    return {Default,p};
  }
  void ApplyPath(Path path,const std::vector<unsigned>&q,const float*m,State&s)const {
    if(path.access==S36){s36_.ApplyGate(q,m,s);return;}
    const auto a=Plan(s.num_qubits(),q,pt_r1_vlmax(),path.p);R1Kernel kernel=nullptr;
    if(path.access==Segment||path.access==Stride)kernel=R1GetKernel(a.h,a.p,path.access==Stride);
    else if(path.access==Auto)kernel=R10Auto(a.h,a.p);
    else if(path.access==Cast)kernel=R10Cast(a.h,a.p,a.unit);
    if(!kernel)throw std::logic_error("unadmitted access path");
    const unsigned packed=std::min(a.p,2u),streams=1u<<(a.h-packed);uint64_t offsets[8]={};
    for(unsigned t=0;t<streams;++t)offsets[t]=2*r1::Offset(t<<packed,q);
    loop_.Run(a.callbacks,[&](unsigned,unsigned,uint64_t block){
      if(block&(a.owner_stride-1))return;
      auto base=s.get()+2*r1::Base(block*a.unit,q);float* ptr[8];
      for(unsigned t=0;t<streams;++t)ptr[t]=base+offsets[t];
      kernel(ptr,a.batch,m);
    });
  }
  Trace Describe(unsigned n,const std::vector<unsigned>&q)const {
    Path path=Choose(n,q);Trace t{path};
    if(q.empty()||q.size()>3)return t;
    if(path.access!=S36){auto a=Plan(n,q,pt_r1_vlmax(),path.p);t.prefix=a.p;t.vl=a.unit;t.batch=a.batch;t.span=a.span;}
    else {
      auto c=r5future::Choose(n,q,pt_r1_vlmax());auto policy=c==r5future::Choice::Frozen?r1::Policy::OriginalDomain:r1::Policy::PrefixSplit;
      auto a=r1::MakePlan(n,q,pt_r1_vlmax(),policy);if(a.supported){t.prefix=a.p;t.vl=a.unit;t.batch=a.batch;t.span=a.span;}
    }return t;
  }
  void ApplyGate(const std::vector<unsigned>&q,const float*m,State&s)const {ApplyPath(Choose(s.num_qubits(),q),q,m,s);}
  void ApplyControlledGate(const std::vector<unsigned>&q,const std::vector<unsigned>&c,uint64_t mask,const float*m,State&s)const {
    if(c.empty())ApplyGate(q,m,s);else s36_.ApplyControlledGate(q,c,mask,m,s);
  }
  std::complex<double> ExpectationValue(const std::vector<unsigned>&q,const float*m,const State&s)const{return s36_.ExpectationValue(q,m,s);}
  static unsigned SIMDRegisterSize(){return pt_r1_vlmax();}
 private:For loop_;r5future::Selective<For> s36_;
};
}
