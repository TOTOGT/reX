// Independent brute-force check (B20): for every start r in [0,2^k), iterate the shortcut map
// T(x)=x/2 (even), (3x+1)/2 (odd) exactly k times (no affine formula, no inverse), count even steps z;
// if z==Z record T^k(r) mod 2^m. Prints number of residues mod 2^m NOT hit. Usage: brute3 m k Z
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int c,char**v){int m=atoi(v[1]),k=atoi(v[2]),Z=atoi(v[3]);
 uint64_t M=1ULL<<m, N=1ULL<<k; unsigned char*hit=calloc(M,1);
 #pragma omp parallel for schedule(static)
 for(uint64_t r=0;r<N;r++){uint64_t x=r;int z=0;
  for(int i=0;i<k;i++){ if(x&1) x=(3*x+1)>>1; else {x>>=1;z++; if(z>Z)break;} }
  if(z==Z) hit[x&(M-1)]=1;}
 uint64_t miss=0;for(uint64_t t=0;t<M;t++)miss+=!hit[t];
 printf("m=%d k=%d z=%d missing=%llu\n",m,k,Z,(unsigned long long)miss);}
