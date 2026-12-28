// Exhaustive z=3 image mod 2^m at length k via the interval-certificate table (Lean: a18-lean-bridge/EndpointC).
// Input file: k m pm(uint32) | C(2 x u64: lo,hi) | A[0..k-1] (2 x u64 each). Entries are floor(A_j/2^(k-64)) (or exact shift left if k<64).
// For every zero triple z1<z2<z3 : lo = C + A[z1] + 3 A[z2] + 9 A[z3]; q = ceil(lo/2^64); accept iff q == ceil((lo+E)/2^64), E=1+1+3+9=14;
// t = pm*q mod 2^m  (= T^k r mod 2^m for the unique r<2^k with that itinerary).  Counts distinct t; prints missing and ambiguous counts.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 U;
static U rd(FILE*f){uint64_t lo,hi; if(fread(&lo,8,1,f)!=1||fread(&hi,8,1,f)!=1)exit(2); return ((U)hi<<64)|lo;}
static inline U cs(U x){return (x+(((U)1<<64)-1))>>64;}
int main(int argc,char**argv){
  FILE*f=fopen(argv[1],"rb"); uint32_t k,m,pm; if(fread(&k,4,1,f)!=1||fread(&m,4,1,f)!=1||fread(&pm,4,1,f)!=1)return 2;
  U C=rd(f); U*A=malloc(sizeof(U)*k); for(uint32_t j=0;j<k;j++)A[j]=rd(f);
  uint32_t M=1u<<m, mask=M-1; uint8_t*seen=calloc(M,1); uint64_t amb=0,cnt=0;
  for(uint32_t a=0;a<k;a++){U l1=C+A[a];
    for(uint32_t b=a+1;b<k;b++){U l2=l1+3*A[b];
      for(uint32_t c=b+1;c<k;c++){U lo=l2+9*A[c]; U q=cs(lo); if(q!=cs(lo+14)){amb++; if(amb<=1000)printf("AMB %u %u %u\n",a,b,c); continue;}
        uint32_t t=(uint32_t)((U)pm*q)&mask; if(!seen[t]){seen[t]=1;cnt++;}}}}
  { unsigned shown=0; for(uint32_t t=0;t<M&&shown<200;t++) if(!seen[t]){printf("MISS %u\n",t);shown++;} }
  printf("m=%u k=%u missing3=%llu ambiguous=%llu\n",m,k,(unsigned long long)(M-cnt),(unsigned long long)amb);
  return 0;}
