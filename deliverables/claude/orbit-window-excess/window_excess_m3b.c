/* Variant of window_excess_m3.c: additionally skips x = 2 mod 3 (x has the odd predecessor p=(2x-1)/3<x with g(p)=g(x)+1/2, so x is never a maximiser). */
/* Reduced exact search. Shortcut map T (x/2 even, (3x+1)/2 odd); g(x)=max over L>=0 of (odd count among x_0..x_{L-1} - L/2).
   Reduction: g(2y)<=g(y); for x=1 mod 4, g(x)=max(1/2,g((3x+1)/4)) with (3x+1)/4<x. Hence max of g over [1,N) equals
   max(1/2, max of g over x=3 mod 4, x<N) (x=1: orbit 1,2,1.. gives 1/2). Usage: window_excess_m3 LO HI  (x=3 mod 4 in [LO,HI)).
   uint64 fast path, __int128 fallback when value exceeds 2^62. Orbit stopped when it reaches 1 (+2 extra steps). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static void slow(u128 y,uint64_t x,long*lb,uint64_t*lx,int*lL,int L,int odd){int extra=2;
 /* continue from state y (already past L steps with odd odds) */
 while(1){ if(y==1){ if(extra--==0)break; }
  int o=y&1;odd+=o;L++;long e2=2L*odd-L;if(e2>*lb){*lb=e2;*lx=x;*lL=L;}
  if(o){y=(3*y+1)>>1; if(y>((u128)1<<120)){fprintf(stderr,"ovf\n");exit(1);}} else y>>=1; }}
int main(int c,char**v){uint64_t lo=strtoull(v[1],0,10),hi=strtoull(v[2],0,10);
 lo=(lo&~3ULL)+3; long best2=-1000000;uint64_t bx=0;int bL=0;
 #pragma omp parallel
 {long lb=-1000000;uint64_t lx=0;int lL=0;
  #pragma omp for schedule(static,4096)
  for(uint64_t x=lo;x<hi;x+=4){ if(x%3==2) continue; uint64_t y=x;int L=0,odd=0,extra=2,fell=0;
   if(x==1) continue;
   while(1){
    if(y==1){ if(extra--==0)break; }
    int o=y&1;odd+=o;L++;long e2=2L*odd-L;if(e2>lb){lb=e2;lx=x;lL=L;}
    if(o){ if(y>(1ULL<<61)){ slow((3*(u128)y+1)>>1,x,&lb,&lx,&lL,L,odd); fell=1; break;} y=(3*y+1)>>1;} else y>>=1; }
   (void)fell;}
  #pragma omp critical
  {if(lb>best2||(lb==best2&&lx<bx)){best2=lb;bx=lx;bL=lL;}}
 }
 printf("range [%llu,%llu) x=3mod4: argmax x=%llu L=%d max excess=%.1f\n",(unsigned long long)lo,(unsigned long long)hi,(unsigned long long)bx,bL,best2/2.0);}
