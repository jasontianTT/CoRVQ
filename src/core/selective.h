#pragma once
// Derived after the R5 pilot. Local candidate; no measured policy claim.
#include "simulator_segq_r3.h"
#include "simulator_segq_opt3.h"
namespace r5future {
enum class Choice { Frozen, Prefix, Split };
inline Choice Choose(unsigned n,const std::vector<unsigned>& qs,uint64_t width) {
  if(qs.empty()||qs.size()>3)return Choice::Frozen;
  if(r1::MakePlan(n,qs,width,r1::Policy::OriginalDomain).supported)return Choice::Frozen;
  auto a=r1::MakePlan(n,qs,width,r1::Policy::PrefixSplit);
  if(a.supported&&a.p>=2&&a.span>=width)
    return a.p==3?Choice::Split:Choice::Prefix;
  return Choice::Frozen;
}
template<class For> class Selective {
 public:
  using fp_type=float;using StateSpace=qsim::StateSpaceBasic<For,float>;using State=typename StateSpace::State;
  explicit Selective(unsigned threads):frozen_(threads),prefix_(threads,0,r1::Policy::PrefixPacked),split_(threads,0,r1::Policy::PrefixSplit){}
  void ApplyGate(const std::vector<unsigned>& qs,const float* m,State& s)const {
    switch(Choose(s.num_qubits(),qs,pt_r1_vlmax())) {
      case Choice::Prefix:prefix_.ApplyGate(qs,m,s);break;
      case Choice::Split:split_.ApplyGate(qs,m,s);break;
      default:frozen_.ApplyGate(qs,m,s);
    }
  }
  void ApplyControlledGate(const std::vector<unsigned>& qs,const std::vector<unsigned>& cs,uint64_t mask,const float* m,State& s)const {
    if(cs.empty())ApplyGate(qs,m,s);else frozen_.ApplyControlledGate(qs,cs,mask,m,s);
  }
  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs,const float* m,const State& s)const {
    return frozen_.ExpectationValue(qs,m,s);
  }
  static unsigned SIMDRegisterSize(){return static_cast<unsigned>(pt_r1_vlmax());}
 private:
  qsim::SimulatorSegQOpt3<For,float> frozen_;
  qsim::SimulatorSegQR3<For,float> prefix_,split_;
};
}
