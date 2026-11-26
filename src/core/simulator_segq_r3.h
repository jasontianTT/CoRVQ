#pragma once
#include <type_traits>
#include "route.h"
#include "unit_gather.h"
#include "simulator_basic.h"
#include "statespace_basic.h"
namespace qsim {
template<class For,typename FP=float>class SimulatorSegQR3 {
 public:
  static_assert(std::is_same<FP,float>::value,"R3 supports FP32");
  using StateSpace=StateSpaceBasic<For,FP>;using State=typename StateSpace::State;using fp_type=FP;
  explicit SimulatorSegQR3(unsigned threads,unsigned access=0,
      r1::Policy policy=r1::Policy::PrefixPacked,uint64_t batch_cap=256)
    :loop_(threads),fallback_(threads),access_(access),policy_(policy),batch_cap_(batch_cap) {
    if(access>2)throw std::invalid_argument("access must be 0, 1 or 2");
  }
  void ApplyGate(const std::vector<unsigned>& qs,const FP* matrix,State& state)const {
    if(qs.empty()){fallback_.ApplyGate(qs,matrix,state);++fallback_calls_;return;}
    const auto a=r1::MakePlan(state.num_qubits(),qs,pt_r1_vlmax(),policy_,batch_cap_);
    if(!a.supported){fallback_.ApplyGate(qs,matrix,state);++fallback_calls_;return;}
    auto kernel=R3GetKernel(a.h,a.p,access_);
    if(!kernel)throw std::logic_error("missing kernel");
    uint64_t offsets[8]={};const unsigned packed=std::min(a.p,2u),streams=1u<<(a.h-packed);
    for(unsigned s=0;s<streams;++s)offsets[s]=2*r1::Offset(s<<packed,qs);
    loop_.Run(a.callbacks,[&](unsigned,unsigned,uint64_t block){
      if(block&(a.owner_stride-1))return;
      float* ptrs[8];float* base=state.get()+2*r1::Base(block*a.unit,qs);
      for(unsigned s=0;s<streams;++s)ptrs[s]=base+offsets[s];
      kernel(ptrs,a.batch,matrix);
    });
    ++vector_calls_;if(access_==2&&a.p<=1)++unit_gather_calls_;
  }
  void ApplyControlledGate(const std::vector<unsigned>& qs,const std::vector<unsigned>& cs,
      uint64_t mask,const FP* matrix,State& state)const {
    if(cs.empty())ApplyGate(qs,matrix,state);
    else {fallback_.ApplyControlledGate(qs,cs,mask,matrix,state);++fallback_calls_;}
  }
  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs,const FP* matrix,const State& state)const {
    return fallback_.ExpectationValue(qs,matrix,state);
  }
  static unsigned SIMDRegisterSize(){return static_cast<unsigned>(pt_r1_vlmax());}
  uint64_t vector_gate_calls()const{return vector_calls_;}
  uint64_t scalar_fallback_calls()const{return fallback_calls_;}
  uint64_t unit_gather_gate_calls()const{return unit_gather_calls_;}
 private:
  For loop_;SimulatorBasic<For,FP> fallback_;unsigned access_;r1::Policy policy_;uint64_t batch_cap_;
  mutable uint64_t vector_calls_=0,fallback_calls_=0,unit_gather_calls_=0;
};
}
