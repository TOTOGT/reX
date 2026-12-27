// Independent re-implementation (claude, 27 Dec 2026) of the z=3 image scan mod 2^m at length k.
// Different from ../a12-z3-m21-prediction/scan.c: fixed-point with F=90 fractional bits (scan.c uses 64),
// table written by recheck.py from its own code, ambiguous triples reported and resolved exactly in Python.
// Input: k m pm F, then C and A[0..k-1] as 2 x u64 (lo,hi) each.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 U;
static U rd(FILE*f){uint64_t lo,hi; if(fread(&lo,8,1,f)!=1||fread(&hi,8,1,f)!=1)exit(2); return ((U)hi<<64)|lo;}
int main(int c,char**v){
  FILE*f=fopen(v[1],"rb"); uint32_t k,m,pm,F; if(fread(&k,4,1,f)!=1||fread(&m,4,1,f)!=1||fread(&pm,4,1,f)!=1||fread(&F,4,1,f)!=1)return 2;
  U C=rd(f); U*A=malloc(sizeof(U)*k); for(uint32_t j=0;j<k;j++)A[j]=rd(f);
  U one=(U)1<<F, msk=one-1; uint32_t M=1u<<m; uint8_t*seen=calloc(M,1); uint64_t amb=0,cnt=0;
  #define CEIL(x) (((x)>>F)+(((x)&msk)!=0))
  for(uint32_t a=0;a<k;a++)for(uint32_t b=a+1;b<k;b++){U l2=C+A[a]+3*A[b];
    for(uint32_t d=b+1;d<k;d++){U lo=l2+9*A[d]; U q=CEIL(lo);
      if(q!=CEIL(lo+14)){amb++;printf("AMB %u %u %u\n",a,b,d);continue;}
      uint32_t t=(uint32_t)((U)pm*q)&(M-1); if(!seen[t]){seen[t]=1;cnt++;}}}
  for(uint32_t t=0,s=0;t<M&&s<50;t++) if(!seen[t]){printf("MISS %u\n",t);s++;}
  printf("m=%u k=%u F=%u missing=%llu ambiguous=%llu\n",m,k,F,(unsigned long long)(M-cnt),(unsigned long long)amb);return 0;}
