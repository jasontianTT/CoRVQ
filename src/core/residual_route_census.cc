// Local-only census: unchanged qsim fuser; no state or performance measurement.
#include <iostream>
#include <limits>
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gates_qsim.h"
#include "io_file.h"
int main(int argc,char**argv){
 if(argc!=3)return 2;
 using Gate=qsim::GateQSim<float>;
 using Fuser=qsim::MultiQubitGateFuser<qsim::IO,Gate>;
 qsim::Circuit<Gate> c;
 if(!qsim::CircuitQsimParser<qsim::IOFile>::FromFile(std::numeric_limits<unsigned>::max(),argv[1],c))return 3;
 Fuser::Parameter p;p.max_fused_size=std::stoul(argv[2]);if(p.max_fused_size<1||p.max_fused_size>4)return 4;
 auto gates=Fuser::FuseGates(p,c.num_qubits,c.gates,false);unsigned index=0;
 for(const auto&g:gates){
  std::cout<<"{\"n\":"<<c.num_qubits<<",\"fusion\":"<<p.max_fused_size<<",\"index\":"<<index++<<",\"controlled\":"<<(!g.parent->controlled_by.empty()?"true":"false")<<",\"targets\":[";
  for(unsigned i=0;i<g.qubits.size();++i)std::cout<<(i?",":"")<<g.qubits[i];std::cout<<"]}\n";
 }
 return 0;
}
