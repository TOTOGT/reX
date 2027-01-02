// Independent replay variant: 90 fractional bits (instead of 64), single target residue, no 1GB seen-array.
// Input: k m pm target | C | A[0..k-1], each as 2 x u64 (lo,hi) of floor(X/2^(k-90)).
// For each zero triple a<b<c: lo=C+A[a]+3A[b]+9A[c]; q=ceil(lo/2^90); accept iff q==ceil((lo+14)/2^90); t=pm*q mod 2^m.
// Prints HIT a b c when t==target, AMB a b c for ambiguous ones (resolved exactly in Python), and counts.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 U;
static U rd(FILE*f){uint64_t lo,hi; if(fread(&lo,8,1,f)!=1||fread(&hi,8,1,f)!=1)exit(2); return ((U)hi<<64)|lo;}
#define F 90
static inline U cs(U x){return (x+(((U)1<<F)-1))>>F;}
int main(int c_,char**v){
  FILE*f=fopen(v[1],"rb"); uint32_t k,m,pm,tg; if(fread(&k,4,1,f)!=1||fread(&m,4,1,f)!=1||fread(&pm,4,1,f)!=1||fread(&tg,4,1,f)!=1)return 2;
  U C=rd(f); U*A=malloc(sizeof(U)*k); for(uint32_t j=0;j<k;j++)A[j]=rd(f);
  uint64_t mask=(1ull<<m)-1, amb=0,hits=0,tot=0;
  for(uint32_t a=0;a<k;a++){U l1=C+A[a];
   for(uint32_t b=a+1;b<k;b++){U l2=l1+3*A[b];
    for(uint32_t c=b+1;c<k;c++){U lo=l2+9*A[c]; U q=cs(lo); tot++;
      if(q!=cs(lo+14)){amb++;printf("AMB %u %u %u\n",a,b,c);continue;}
      if((((uint64_t)pm*(uint64_t)q)&mask)==tg){hits++;printf("HIT %u %u %u\n",a,b,c);}}}}
  printf("k=%u m=%u target=%u triples=%llu hits=%llu ambiguous=%llu\n",k,m,tg,(unsigned long long)tot,(unsigned long long)hits,(unsigned long long)amb);
  return 0;}
