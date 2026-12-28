// Targeted wide search for one residue of one exceptional class: all z zero positions uniform in [0,k) (no half restriction).
// Same table, same interval certificate (g=64) as m24.cpp. Usage: m24t B target seed budget
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using U=__uint128_t;
template<class T> T read(std::ifstream &f){T v;f.read((char*)&v,sizeof v);if(!f)throw 1;return v;}
U read128(std::ifstream& f){auto lo=read<uint64_t>(f),hi=read<uint64_t>(f);return (U(hi)<<64)|lo;}
uint64_t rng(uint64_t& x){uint64_t z=(x+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
U ceil_shift(U x,unsigned g){return (x+((U(1)<<g)-1))>>g;}
int main(int argc,char**argv){
 uint32_t B0=atoi(argv[1]),target=atoi(argv[2]);uint64_t state=strtoull(argv[3],0,10),budget=strtoull(argv[4],0,10);
 std::ifstream f("m24_table.bin",std::ios::binary);
 uint32_t m=read<uint32_t>(f),k=read<uint32_t>(f),c=read<uint32_t>(f),a=read<uint32_t>(f),end=read<uint32_t>(f),nj=read<uint32_t>(f);uint32_t M=1u<<m;
 uint32_t pm=0;U C=0;bool got=false;
 for(unsigned i=0;i<nj;i++){uint32_t s=read<uint32_t>(f),B=read<uint32_t>(f),p=read<uint32_t>(f);U cc=read128(f);if(B==B0){pm=p;C=cc;got=true;}}
 std::vector<U>A;for(unsigned i=0;i<k;i++)A.push_back(read128(f));
 if(!got){std::cout<<"class not found\n";return 1;}
 unsigned z=k-B0;std::array<uint64_t,32> p3{};p3[0]=1;U error=1;for(unsigned h=0;h<z;h++){if(h)p3[h]=3*p3[h-1];error+=p3[h];}
 std::array<uint32_t,32> pos{};uint64_t amb=0;
 for(uint64_t tr=0;tr<budget;tr++){
  for(unsigned h=0;h<z;h++){uint32_t j;do{j=rng(state)%k;}while(std::find(pos.begin(),pos.begin()+h,j)!=pos.begin()+h);pos[h]=j;}
  std::sort(pos.begin(),pos.begin()+z);
  U lo=C;for(unsigned h=0;h<z;h++)lo+=U(p3[h])*A[pos[h]];
  U q=ceil_shift(lo,64);if(q!=ceil_shift(lo+error,64)){amb++;continue;}
  uint32_t t=uint32_t(U(pm)*q)%M;
  if(t==target){std::cout<<"FOUND b="<<B0<<" t="<<t<<" tries="<<tr<<" pos";for(unsigned h=0;h<z;h++)std::cout<<" "<<pos[h];std::cout<<std::endl;return 0;}
 }
 std::cout<<"NOT FOUND b="<<B0<<" target="<<target<<" budget="<<budget<<" ambiguous="<<amb<<std::endl;
}
