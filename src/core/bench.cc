// R10: shared address, full-state checks, immutable externally selected paths.
#include <algorithm>
#include <cctype>
#include <chrono>
#include <cmath>
#include <complex>
#include <cstring>
#include <fstream>
#include <functional>
#include <iomanip>
#include <iostream>
#include <limits>
#include <map>
#include <memory>
#include <stdexcept>
#include <string>
#include <vector>
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gates_qsim.h"
#include "io_file.h"
#ifdef R10_K230
#include "seqfor.h"
using For=qsim::SequentialFor;
#else
#include "parfor.h"
using For=qsim::ParallelFor;
#endif
#include "run_qsim.h"
#include "candidates.h"
#include "simulator_rvv.h"
#include "r10_binding.h"
using Basic=qsim::SimulatorBasic<For,float>;using S36=r5future::Selective<For>;
using Public=qsim::SimulatorRVV<For,float>;using Candidate=r10::Simulator<For>;
using Half=r10::Simulator<For,r10::Half>;
using SS=Basic::StateSpace;using State=SS::State;
using Gate=qsim::GateQSim<float>;using Circuit=qsim::Circuit<Gate>;
using Fuser=qsim::MultiQubitGateFuser<qsim::IO,Gate>;
void Need(bool x,const char*s){if(!x)throw std::runtime_error(s);}
unsigned Number(const std::string&s){Need(!s.empty()&&s.find_first_not_of("0123456789")==std::string::npos,"integer");auto x=std::stoull(s);Need(x<10000000,"range");return x;}
std::vector<std::string> Split(const std::string&s){std::vector<std::string>a;size_t p=0;while(true){auto e=s.find(',',p);a.push_back(s.substr(p,e-p));if(e==std::string::npos)return a;p=e+1;}}
std::vector<unsigned> Numbers(const std::string&s){std::vector<unsigned>a;for(auto&x:Split(s))a.push_back(Number(x));return a;}
std::string J(const std::string&s){std::string r="\"";for(unsigned char c:s){Need(c>=32,"JSON control");if(c=='\\'||c=='\"')r+='\\';r+=c;}return r+'\"';}
struct Options {bool measure=false;std::string kind="gate",file,input="dense",run="local",boot="local",stage="admission",modes="all",table,strong,table11,strong11;unsigned n=8,threads=1,blocks=3,pilot=0,williams=0,order_audit=0;std::vector<unsigned>targets={0,1},fusions;};
Options Parse(int argc,char**argv){
  Need(argc>=2,"command");Options o;o.measure=std::string(argv[1])=="--measure";Need(o.measure||std::string(argv[1])=="--verify-only","command");
#ifndef R10_PHYSICAL_CAPABLE
  Need(!o.measure,"correctness binary cannot measure");
#endif
  std::map<std::string,std::string>a;for(int i=2;i<argc;i+=2){Need(i+1<argc,"value");Need(a.emplace(argv[i],argv[i+1]).second,"duplicate option");}
  std::vector<std::string>keys={"--kind","--circuit","--input","--run-id","--boot-id","--stage","--n","--threads","--blocks","--targets","--fusions","--modes","--table","--strong-table","--ack","--pilot","--r11-table","--r11-strong","--williams","--local-order-audit"};
  for(auto&x:a)Need(std::find(keys.begin(),keys.end(),x.first)!=keys.end(),"unknown option");
  auto str=[&](const char*k,std::string&v){if(a.count(k))v=a[k];};auto num=[&](const char*k,unsigned&v){if(a.count(k))v=Number(a[k]);};
  str("--kind",o.kind);str("--circuit",o.file);str("--input",o.input);str("--run-id",o.run);str("--boot-id",o.boot);str("--stage",o.stage);str("--modes",o.modes);str("--r11-table",o.table11);str("--r11-strong",o.strong11);str("--table",o.table);str("--strong-table",o.strong);
  num("--williams",o.williams);num("--local-order-audit",o.order_audit);Need(o.williams<=1&&o.order_audit<=1&&!(o.williams&&o.pilot),"order flags");num("--pilot",o.pilot);Need(o.pilot<=1,"pilot");num("--n",o.n);num("--threads",o.threads);num("--blocks",o.blocks);if(a.count("--targets"))o.targets=Numbers(a["--targets"]);if(a.count("--fusions"))o.fusions=Numbers(a["--fusions"]);
  Need(o.n>=2&&o.n<=20&&(o.threads==1||o.threads==8),"size/threads");Need(o.kind=="gate"||o.kind=="circuit","kind");Need(o.input=="dense"||o.input=="zero","input");Need(o.blocks>=1&&o.blocks<=3,"blocks");
#ifdef R10_K230
  Need(o.threads==1,"K230 sequential");
#endif
  if(o.kind=="gate")Need(o.input=="dense"&&o.targets.size()<=3,"gate admission");else{Need(!o.file.empty(),"circuit required");o.targets.clear();}
  if(o.measure){Need(a["--ack"]=="R11_AUTHORIZED"&&o.run!="local"&&o.boot!="local","physical provenance");Need(o.n==12||o.n==16||o.n==20,"physical states");Need(o.stage!="confirmation"||o.blocks==3,"confirmation blocks");}
  Need(!o.pilot||o.stage!="confirmation","pilot is not confirmation");Need(!(o.williams&&o.pilot),"conflicting orders");Need(!o.order_audit||(!o.measure&&o.williams),"order audit is local only");return o;
}
r10::Selection ReadTable(const std::string&file){
  r10::Selection t;if(file.empty())return t;std::ifstream f(file);std::string build;Need(bool(f>>build>>t.identity),"table header");Need(build==R10_BUILD_ID,"table/build mismatch");
  unsigned n,h,p,access,selected;int k;while(f>>n>>h>>p>>k>>access>>selected){Need((n==12||n==20)&&h>=1&&h<=3&&p<=h&&selected<=p&&access>=1&&access<=4,"table cell");Need(t.entries.emplace(r10::Key{n,h,p,k},r10::Path{access,selected}).second,"duplicate feature");}
  Need(f.eof(),"table parse");return t;
}
r11::Selection ReadR11(const std::string&file){r11::Selection t;if(file.empty())return t;std::ifstream f(file);std::string schema,build;Need(bool(f>>schema>>build>>t.identity),"R11 table header");Need(schema=="R11SELECTv1"&&build==R10_BUILD_ID,"R11 table binding");unsigned n,h,p,mode,prefix;int k;while(f>>n>>h>>p>>k>>mode>>prefix){Need((n==12||n==20)&&h>=1&&h<=3&&p<=h&&prefix<=p&&(mode<=5||(mode>=8&&mode<=12)||(mode>=15&&mode<=19)),"R11 table cell");Need(t.entries.emplace(r10::Key{n,h,p,k},r11::Choice{mode,prefix}).second,"R11 duplicate");}Need(f.eof(),"R11 table parse");return t;}
std::vector<float> Input(const Options&o){std::vector<float>v(uint64_t{2}<<o.n);if(o.input=="zero"){v[0]=1;return v;}uint64_t r=0x19f136a9eULL;double norm=0;for(auto&x:v){r^=r<<13;r^=r>>7;r^=r<<17;x=(int(r%20001)-10000)/10000.0f;norm+=double(x)*x;}float scale=1/std::sqrt(norm);for(auto&x:v)x*=scale;return v;}
template<class Sim>struct Factory {using Simulator=Sim;using StateSpace=typename Sim::StateSpace;unsigned threads;StateSpace CreateStateSpace()const{return StateSpace(threads);}Simulator CreateSimulator()const{return Simulator(threads);}};
struct Mode {std::string name;unsigned fusion=0;r10::Path path;std::function<void()>execute,prepare,restore;};
template<class Sim>Mode CircuitMode(std::string name,unsigned fusion,const Options&o,const Circuit&c,float*work,bool blocked,const r10::Selection*table){
  using Space=typename Sim::StateSpace;using Runner=qsim::QSimRunner<qsim::IO,Fuser,Factory<Sim>>;
  auto s=std::make_shared<typename Space::State>(Space::Create(work,o.n));auto ss=std::make_shared<Space>(o.threads);
  typename Runner::Parameter p;p.max_fused_size=fusion;p.seed=1;p.verbosity=0;Factory<Sim> factory{o.threads};
  return {name,fusion,{},[s,factory,&c,p,ss]{Need(Runner::Run(p,factory,c,*s),"runner");ss->DeviceSync();},[s,ss,blocked,table]{r10::active_selection=table;if(blocked)ss->NormalToInternalOrder(*s);ss->DeviceSync();},[s,ss,blocked]{if(blocked)ss->InternalToNormalOrder(*s);ss->DeviceSync();}};
}
__attribute__((noinline)) uint64_t Execute(const Mode&m,unsigned repetitions,bool measure){
#ifdef R10_PHYSICAL_CAPABLE
  std::chrono::steady_clock::time_point start;if(measure)start=std::chrono::steady_clock::now();
#endif
  for(unsigned r=0;r<repetitions;++r)m.execute();
#ifdef R10_PHYSICAL_CAPABLE
  if(measure)return std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::steady_clock::now()-start).count();
#endif
  return 0;
}
int main(int argc,char**argv){try{
  Options o=Parse(argc,argv);auto table=ReadTable(o.table),strong=ReadTable(o.strong);auto table11=ReadR11(o.table11),strong11=ReadR11(o.strong11);Circuit circuit;
  if(o.kind=="circuit"){Need(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(std::numeric_limits<unsigned>::max(),o.file,circuit),"parse circuit");Need(circuit.num_qubits==o.n&&!circuit.gates.empty(),"circuit size");for(auto&g:circuit.gates)Need(g.kind!=qsim::gate::kMeasurement,"measurement");}
  SS ss(o.threads);const size_t count=uint64_t{2}<<o.n;std::vector<float>storage(count+128,12345.25f);float*data=storage.data()+64;
  auto work=SS::Create(data,o.n),reference=ss.Create(o.n);Need(!ss.IsNull(reference),"allocation");auto input=Input(o);std::copy(input.begin(),input.end(),reference.get());
  const unsigned d=1u<<o.targets.size(),repetitions=o.kind=="gate"&&o.n<=12?16:1;std::vector<float>matrix(2*d*d);
  for(unsigned r=0;r<d;++r)for(unsigned c=0;c<d;++c){double phase=2*std::acos(-1.0)*r*c/d+.137*r;matrix[2*(r*d+c)]=std::cos(phase)/std::sqrt(d);matrix[2*(r*d+c)+1]=std::sin(phase)/std::sqrt(d);}
  Basic basic(1);for(unsigned rep=0;rep<repetitions;++rep){if(o.kind=="gate")basic.ApplyGate(o.targets,matrix.data(),reference);else for(auto&g:circuit.gates)qsim::ApplyGate(basic,g,reference);}
  std::vector<Mode>modes;r11::Simulator<For,18> cast4(o.threads);r11::Simulator<For,19> clang4(o.threads);r11::Simulator<For,15> clangcast(o.threads);r11::Simulator<For,16> clangcast2(o.threads);r11::Simulator<For,17> clangcasth(o.threads);r11::Simulator<For,20> selected(o.threads);r11::Simulator<For,13> idxshort(o.threads);r11::Simulator<For,14> idxunbatch(o.threads);r11::Simulator<For,11> fullcast2(o.threads);r11::Simulator<For,12> fullcasth(o.threads);r11::Simulator<For,10> fullcast(o.threads);r11::Simulator<For,8> indexed(o.threads);r11::Simulator<For,9> folded(o.threads);Candidate sim(o.threads);S36 s36(o.threads);Half half(o.threads);
  if(o.kind=="gate"){
    modes.push_back({"s36",0,{},[&]{s36.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back(modes[0]);modes.back().name="s36_sham";
    modes.push_back({"half",0,{},[&]{half.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    const char*names[]={"","seg","stride","auto","cast"};
    for(unsigned p=0;p<=r10::Prefix(o.targets);++p)for(unsigned access=1;access<=4;++access){r10::Path path{access,p};modes.push_back({std::string(names[access])+std::to_string(p),0,path,[&,path]{sim.ApplyPath(path,o.targets,matrix.data(),work);},[]{},[]{}});}
    modes.push_back({"full_cast4",0,{},[&]{cast4.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"clang_cast4",0,{},[&]{clang4.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"clang_cast",0,{},[&]{clangcast.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"clang_cast2",0,{},[&]{clangcast2.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"clang_cast_half",0,{},[&]{clangcasth.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"fair",0,{},[&]{selected.ApplyGate(o.targets,matrix.data(),work);},[&]{Need(!o.strong11.empty(),"fair table required");r11::active_selection=&strong11;},[]{}});
    modes.push_back({"novel",0,{},[&]{selected.ApplyGate(o.targets,matrix.data(),work);},[&]{Need(!o.table11.empty(),"novel table required");r11::active_selection=&table11;},[]{}});
    modes.push_back({"indexed_short",0,{},[&]{idxshort.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"indexed_unbatched",0,{},[&]{idxunbatch.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"full_cast2",0,{},[&]{fullcast2.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"full_cast_half",0,{},[&]{fullcasth.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"full_cast",0,{},[&]{fullcast.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"indexed",0,{},[&]{indexed.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    modes.push_back({"folded",0,{},[&]{folded.ApplyGate(o.targets,matrix.data(),work);},[]{},[]{}});
    const char* owners[]={"","owner_seg","owner_stride","owner_auto","owner_cast"};
    for(unsigned access=1;access<=4;++access)modes.push_back({owners[access],0,{},[&,access]{r11::Owner(For(o.threads),o.n,o.targets,data,matrix.data(),access,r10::Prefix(o.targets));},[]{},[]{}});
    for(unsigned p=0;p<=r10::Prefix(o.targets);++p)for(unsigned access=1;access<=4;++access){auto name=std::string(owners[access])+std::to_string(p);modes.push_back({name,0,{access,p},[&,access,p]{r11::Owner(For(o.threads),o.n,o.targets,data,matrix.data(),access,p);},[]{},[]{}});}
    if(o.modes!="all"){auto list=Split(o.modes);std::vector<Mode>chosen;for(auto&name:list){auto it=std::find_if(modes.begin(),modes.end(),[&](const Mode&m){return m.name==name;});Need(it!=modes.end(),"unknown gate mode");chosen.push_back(*it);}modes=std::move(chosen);}
  }else{
    auto names=Split(o.modes);Need(o.fusions.size()==names.size(),"fusion count");
    for(unsigned i=0;i<names.size();++i){auto name=names[i];unsigned f=o.fusions[i];Need(f>=1&&f<=4,"fusion range");
      if(name=="novel"||name=="fair"){Need(!o.table11.empty()&&!o.strong11.empty(),"R11 tables required");auto chosen=name=="novel"?&table11:&strong11;auto mode=CircuitMode<r11::Simulator<For,20>>(name,f,o,circuit,data,false,nullptr);auto prep=mode.prepare;mode.prepare=[prep,chosen]{prep();r11::active_selection=chosen;};modes.push_back(std::move(mode));}
      else if(name=="full_cast4")modes.push_back(CircuitMode<r11::Simulator<For,18>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="clang_cast4")modes.push_back(CircuitMode<r11::Simulator<For,19>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="clang_cast")modes.push_back(CircuitMode<r11::Simulator<For,15>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="clang_cast2")modes.push_back(CircuitMode<r11::Simulator<For,16>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="clang_cast_half")modes.push_back(CircuitMode<r11::Simulator<For,17>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="full_cast2")modes.push_back(CircuitMode<r11::Simulator<For,11>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="full_cast_half")modes.push_back(CircuitMode<r11::Simulator<For,12>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="full_cast")modes.push_back(CircuitMode<r11::Simulator<For,10>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="indexed")modes.push_back(CircuitMode<r11::Simulator<For,8>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="folded")modes.push_back(CircuitMode<r11::Simulator<For,9>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="owner_seg")modes.push_back(CircuitMode<r11::Simulator<For,1>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="owner_stride")modes.push_back(CircuitMode<r11::Simulator<For,2>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="owner_auto")modes.push_back(CircuitMode<r11::Simulator<For,3>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="owner_cast")modes.push_back(CircuitMode<r11::Simulator<For,4>>(name,f,o,circuit,data,false,nullptr));
      else if(name=="basic")modes.push_back(CircuitMode<Basic>(name,f,o,circuit,data,false,nullptr));
      else if(name=="public")modes.push_back(CircuitMode<Public>(name,f,o,circuit,data,true,nullptr));
      else if(name=="s36"||name=="s36_sham")modes.push_back(CircuitMode<S36>(name,f,o,circuit,data,false,nullptr));
      else if(name=="half")modes.push_back(CircuitMode<Half>(name,f,o,circuit,data,false,nullptr));
      else if(name=="candidate"||name=="candidate_sham")modes.push_back(CircuitMode<Candidate>(name,f,o,circuit,data,false,&table));
      else if(name=="strong")modes.push_back(CircuitMode<Candidate>(name,f,o,circuit,data,false,&strong));
      else throw std::invalid_argument("unknown circuit mode");
    }
  }
  const unsigned M=modes.size();Need(M>=1,"no modes");Need(!o.williams||M==6,"Williams design needs six modes");const unsigned samples=(o.measure||o.order_audit)?o.blocks*(o.williams?M:2*(o.pilot?1:M)):1;
  // Research-only routing census uses the unchanged fuser outside all timed regions.
  if(o.kind=="circuit")for(auto&m:modes){
    if(m.name!="candidate"&&m.name!="strong"&&m.name!="half"&&m.name!="s36")continue;
    Fuser::Parameter param;param.max_fused_size=m.fusion;auto gates=Fuser::FuseGates(param,o.n,circuit.gates,false);
    r10::active_selection=m.name=="candidate"?&table:m.name=="strong"?&strong:nullptr;r10::Simulator<For,r10::S36> base_trace(o.threads);unsigned index=0;
    for(auto&g:gates){auto t=m.name=="half"?half.Describe(o.n,g.qubits):m.name=="s36"?base_trace.Describe(o.n,g.qubits):sim.Describe(o.n,g.qubits);if(!g.parent->controlled_by.empty())t={};
      std::cout<<"{\"schema\":\"segq-r10-route-v1\",\"mode\":"<<J(m.name)<<",\"fusion\":"<<m.fusion<<",\"index\":"<<index++<<",\"targets\":[";
      for(unsigned i=0;i<g.qubits.size();++i)std::cout<<(i?",":"")<<g.qubits[i];
      std::cout<<"],\"access\":"<<t.path.access<<",\"prefix\":"<<t.prefix<<",\"planned_group_width\":"<<t.vl<<",\"batch\":"<<t.batch<<",\"table_id\":"<<J(m.name=="novel"?table11.identity:m.name=="fair"?strong11.identity:m.name=="strong"?strong.identity:table.identity)<<"}\n";
    }
  }
  if(o.kind=="circuit")for(auto&m:modes)if(m.name=="novel"||m.name=="fair"){
    auto selected=m.name=="novel"?&table11:&strong11;r11::active_selection=selected;r11::Simulator<For,20> tracer(o.threads);Fuser::Parameter param;param.max_fused_size=m.fusion;auto gates=Fuser::FuseGates(param,o.n,circuit.gates,false);unsigned idx=0;
    for(auto&g:gates){auto c=tracer.Choose(o.n,g.qubits);if(!g.parent->controlled_by.empty())c={};auto t=r11::Describe(o.n,g.qubits,c);
      std::cout<<"{\"schema\":\"r11-selected-route-v1\",\"mode\":"<<J(m.name)<<",\"index\":"<<idx++<<",\"fusion\":"<<m.fusion<<",\"access\":"<<t.path.access<<",\"prefix\":"<<t.prefix<<",\"logical_group_width\":"<<t.vl<<",\"batch\":"<<t.batch<<",\"table_id\":"<<J(selected->identity)<<",\"targets\":[";
      for(unsigned i=0;i<g.qubits.size();++i)std::cout<<(i?",":"")<<g.qubits[i];std::cout<<"]}\n";
    }
  }
  std::vector<float>sham(count);bool have_sham=false;unsigned sham_fusion=0;
  for(unsigned sample=0;sample<samples;++sample){have_sham=false;for(unsigned position=0;position<M;++position){
    unsigned shift=o.pilot?0:sample%M,reverse=o.pilot?sample%2:(sample/M)%2,mi=(shift+(reverse?M-1-position:position))%M;if(o.williams){const unsigned base[]={0,1,5,2,4,3};mi=(base[position]+sample%M+sample/M)%M;}auto&m=modes[mi];
    std::copy(input.begin(),input.end(),data);m.prepare();Execute(m,1,false);
    std::copy(input.begin(),input.end(),data);m.prepare();auto elapsed=Execute(m,repetitions,o.measure);m.restore();
    double error=0,scaled=0,norm=0;bool correct=true;
    for(size_t i=0;i<count;i+=2){std::complex<double>x(data[i],data[i+1]),y(reference.get()[i],reference.get()[i+1]);double e=std::abs(x-y);if(!std::isfinite(e)||!std::isfinite(std::norm(x))){correct=false;continue;}error=std::max(error,e);scaled=std::max(scaled,e/std::max({1.0,std::abs(x),std::abs(y)}));norm+=std::norm(x);}
    for(size_t i=0;i<64;++i)correct=correct&&storage[i]==12345.25f&&storage[count+64+i]==12345.25f;
    correct=correct&&scaled<=3e-5&&std::abs(norm-1)<.002&&(!o.measure||elapsed>0);
    // Same-path bitwise comparison is applicable only to the explicitly paired S36 modes.
    if(m.name=="s36"||m.name=="s36_sham"){if(have_sham){Need(m.fusion==sham_fusion,"sham fusion mismatch");correct=correct&&std::memcmp(data,sham.data(),count*sizeof(float))==0;}else{std::copy(data,data+count,sham.begin());have_sham=true;sham_fusion=m.fusion;}}
    r10::Trace trace;auto key=r10::Key{};
    if(o.kind=="gate"){key=r10::Features(o.n,o.targets,pt_r1_vlmax());trace.path=m.path;if(m.name=="half")trace=half.Describe(o.n,o.targets);else if(m.path.access){auto a=r10::Plan(o.n,o.targets,pt_r1_vlmax(),m.path.p);trace={m.path,a.p,a.unit,a.batch,a.span};}else {r10::Simulator<For,r10::S36> base_trace(o.threads);trace=base_trace.Describe(o.n,o.targets);}}
    if(o.kind=="gate"){
      r11::Choice c{};bool known=true;unsigned prefix=r10::Prefix(o.targets);
      if(m.name=="fair"||m.name=="novel")c=selected.Choose(o.n,o.targets);else if(m.name=="full_cast4")c={18,prefix};else if(m.name=="clang_cast4")c={19,prefix};else if(m.name=="clang_cast")c={15,prefix};else if(m.name=="clang_cast2")c={16,prefix};else if(m.name=="clang_cast_half")c={17,prefix};else if(m.name=="indexed_short")c={13,prefix};else if(m.name=="indexed_unbatched")c={14,prefix};else if(m.name=="indexed")c={8,prefix};else if(m.name=="folded")c={9,prefix};else if(m.name=="full_cast")c={10,prefix};else if(m.name=="full_cast2")c={11,prefix};else if(m.name=="full_cast_half")c={12,prefix};
      else if(m.name.rfind("owner_",0)==0){unsigned access=m.name.rfind("owner_seg",0)==0?1:m.name.rfind("owner_stride",0)==0?2:m.name.rfind("owner_auto",0)==0?3:4;unsigned p=std::isdigit(m.name.back())?m.name.back()-'0':prefix;c={access,p};}else known=false;
      if(known)trace=r11::Describe(o.n,o.targets,c);
    }
    std::cout<<std::setprecision(17)<<"{\"schema\":\"segq-r11-v1\",\"scope\":"<<J(o.measure?"PHYSICAL_R11_RESEARCH":"LOCAL_CORRECTNESS_ONLY")<<",\"build_id\":"<<J(R10_BUILD_ID)<<",\"stage\":"<<J(o.stage)<<",\"boot_id\":"<<J(o.boot)<<",\"run_id\":"<<J(o.run)<<",\"kind\":"<<J(o.kind)<<",\"circuit\":"<<J(o.file)<<",\"input\":"<<J(o.input)<<",\"n\":"<<o.n<<",\"threads\":"<<o.threads<<",\"width\":"<<pt_r1_vlmax()<<",\"mode\":"<<J(m.name)<<",\"fusion\":"<<m.fusion<<",\"sample\":"<<sample<<",\"block\":"<<sample/(o.williams?M:2*(o.pilot?1:M))<<",\"position\":"<<position<<",\"mode_count\":"<<M<<",\"repetitions\":"<<repetitions<<",\"working_address\":"<<reinterpret_cast<uintptr_t>(data)<<",\"table_id\":"<<J(m.name=="novel"?table11.identity:m.name=="fair"?strong11.identity:m.name=="strong"?strong.identity:table.identity)<<",\"targets\":[";
    for(unsigned i=0;i<o.targets.size();++i)std::cout<<(i?",":"")<<o.targets[i];
    std::cout<<"],\"feature\":["<<std::get<0>(key)<<','<<std::get<1>(key)<<','<<std::get<2>(key)<<','<<std::get<3>(key)<<"],\"access\":"<<trace.path.access<<",\"prefix\":"<<trace.prefix<<",\"planned_group_width\":"<<trace.vl<<",\"batch\":"<<trace.batch<<",\"span\":"<<trace.span<<",\"elapsed_ns\":"<<(o.measure?std::to_string(elapsed):"null")<<",\"max_complex_error\":"<<error<<",\"max_scaled_error\":"<<scaled<<",\"norm2\":"<<norm<<",\"correct\":"<<(correct?"true":"false")<<"}\n"<<std::flush;
    Need(correct,"full-state/norm/sham/guard failure");
  }}return 0;
}catch(const std::exception&e){std::cerr<<"REFUSED_OR_FAILED: "<<e.what()<<'\n';return 2;}}
