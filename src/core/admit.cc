#include <iostream>
#include <cmath>
#include <cstring>
#include "seqfor.h"
#include "candidates.h"
using For=qsim::SequentialFor;using Basic=qsim::SimulatorBasic<For,float>;
int main(){unsigned cases=0,folds=0;double worst=0;Basic basic(1);Basic::StateSpace ss(1);r11::Simulator<For,8>idx(1);r11::Simulator<For,9>fold(1);r11::Simulator<For,10>cast(1);r11::Simulator<For,11>cast2(1);r11::Simulator<For,12>casth(1);r11::Simulator<For,13>shortidx(1);r11::Simulator<For,14>unbatch(1);r11::Simulator<For,15>clang(1);r11::Simulator<For,16>clang2(1);r11::Simulator<For,17>clangh(1);r11::Simulator<For,18>cast4(1);r11::Simulator<For,19>clang4(1);
for(unsigned n=3;n<=10;++n)for(unsigned mask=1;mask<(1u<<n);++mask){if(__builtin_popcount(mask)>3)continue;
 std::vector<unsigned>q;for(unsigned b=0;b<n;++b)if(mask&(1u<<b))q.push_back(b);unsigned d=1u<<q.size();std::vector<float>m(2*d*d),initial(2u<<n);
 for(unsigned i=0;i<initial.size();++i)initial[i]=std::sin(i*.317)/std::sqrt(float(initial.size()));
 for(unsigned r=0;r<d;++r)for(unsigned c=0;c<d;++c){double t=6.283185307179586*r*c/d+.137*r;m[2*(r*d+c)]=std::cos(t)/std::sqrt(d);m[2*(r*d+c)+1]=std::sin(t)/std::sqrt(d);}
 auto ref=ss.Create(n);std::copy(initial.begin(),initial.end(),ref.get());basic.ApplyGate(q,m.data(),ref);
 for(unsigned method=0;method<12;++method){std::vector<float>buf(initial.size()+128,12345.25f);std::copy(initial.begin(),initial.end(),buf.begin()+64);auto state=ss.Create(buf.data()+64,n);if(method==0)idx.ApplyGate(q,m.data(),state);else if(method==1)fold.ApplyGate(q,m.data(),state);else if(method==2)cast.ApplyGate(q,m.data(),state);else if(method==3)cast2.ApplyGate(q,m.data(),state);else if(method==4)casth.ApplyGate(q,m.data(),state);else if(method==5)shortidx.ApplyGate(q,m.data(),state);else if(method==6)unbatch.ApplyGate(q,m.data(),state);else if(method==7)clang.ApplyGate(q,m.data(),state);else if(method==8)clang2.ApplyGate(q,m.data(),state);else if(method==9)clangh.ApplyGate(q,m.data(),state);else if(method==10)cast4.ApplyGate(q,m.data(),state);else clang4.ApplyGate(q,m.data(),state);
  for(unsigned i=0;i<initial.size();++i){double e=std::abs(double(state.get()[i])-ref.get()[i]);if(!std::isfinite(e)||e>3e-5){std::cerr<<"FAIL "<<n<<' '<<mask<<' '<<method<<' '<<i<<' '<<e<<'\n';return 2;}worst=std::max(worst,e);}
  for(unsigned i=0;i<64;++i)if(buf[i]!=12345.25f||buf[initial.size()+64+i]!=12345.25f)return 3;
 }
 ++cases;if(r11::FoldSupported(q))++folds;
}
std::cout<<"{\"status\":\"QEMU_FULL_STATE_GUARD_PASS\",\"methods\":12,\"fullcast_width_domain\":[2,4,8,16,32],\"cases\":"<<cases<<",\"fold_supported\":"<<folds<<",\"width\":"<<pt_r1_vlmax()<<",\"worst_abs\":"<<worst<<",\"physical_performance\":false}\n";
}
