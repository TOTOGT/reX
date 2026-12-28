// B14: first-passage memo for H(x)=sup_{L>=0}(2*odd_L(x)-L)  (=2g, g=excess of odd steps over L/2), shortcut map T.
// Identity used (hand proof: S_j prefix scores, H(x)=max(max_{j<=k}S_j, S_k+H(T^k x)) for every k):
//   walk x until first y=T^k x < a (a = start of the current block, all H(y), y<a, already known),
//   H(x)=max(best, S_k+H(y)), best=max_{0<=j<=k} S_j.
// Base: H(1)=1,H(2)=0 (sup over the 1,2 cycle), table below a0 filled by naive walks to 1.
// Usage: memo_h LOGN   -> all x<2^LOGN. Prints per-bit-length max H and argmax, op count; self-check vs naive for x<2^CHK.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static uint8_t *H; static long long ops_total=0;
static int naive(u64 x){ // direct sup along orbit to 1, then the 1->2 step
  int S=0,best=0; u128 y=x;
  while(1){ if(y&1){S++;y=(3*y+1)>>1;}else{S--;y>>=1;} if(S>best)best=S; if(y==1){ if(S+1>best)best=S+1; return best;} }
}
int main(int c,char**v){int LN=atoi(v[1]); int CHK=c>2?atoi(v[2]):22;
 u64 N=1ULL<<LN; H=malloc(N); if(!H){puts("malloc fail");return 1;}
 u64 a0=1ULL<<12; for(u64 x=1;x<a0;x++)H[x]=naive(x);
 u64 B=1ULL<<22; long long maxpeakbits=0;
 for(u64 a=a0;a<N;a+=B){ u64 e=a+B<N?a+B:N; long long ops=0;
  #pragma omp parallel for schedule(static) reduction(+:ops)
  for(u64 x=a;x<e;x++){ u128 y=x; int S=0,best=0;
    while(y>=a){ if(y&1){S++;y=(3*y+1)>>1;}else{S--;y>>=1;} if(S>best)best=S; ops++;
      if(y>((u128)1<<120)){fprintf(stderr,"overflow guard\n");exit(2);} }
    int h=S+H[(u64)y]; if(best>h)h=best; if(h>255){fprintf(stderr,"uint8 overflow\n");exit(3);} H[x]=h; }
  ops_total+=ops; }
 printf("computed H for 1<=x<2^%d, total walk steps %lld (%.2f per x)\n",LN,ops_total,(double)ops_total/N);
 // per bit length max
 for(int n=2;n<=LN;n++){ u64 lo=1ULL<<(n-1),hi=1ULL<<n; int m=-1;u64 am=0; for(u64 x=lo;x<hi;x++) if(H[x]>m){m=H[x];am=x;}
   printf("n=%d maxH=%d (g=%.1f) argmax=%llu\n",n,m,m/2.0,(unsigned long long)am);}
 // cumulative record maxima
 // self-check vs naive
 u64 lim=1ULL<<CHK; if(lim>N)lim=N; long long bad=0; for(u64 x=1;x<lim;x++) if(naive(x)!=H[x])bad++;
 printf("self-check vs naive walk-to-1 for x<2^%d: mismatches=%lld\n",CHK,bad);
 // identity check on whole table
 long long bad2=0; for(u64 x=2;x<N;x++){ u128 t=(x&1)?(3*(u128)x+1)>>1:x>>1; if(t<N){int s=(x&1)?1:-1; int r=s+H[(u64)t]; if(r<0)r=0; if(r!=H[x])bad2++;}}
 printf("identity H(x)=max(0,s+H(Tx)) over all x<2^%d with Tx<2^%d: violations=%lld\n",LN,LN,bad2);

 // extension: x in [2^LN,2^LN2), x=3 mod 4 only (cumulative maxima: even x => H(x)<=H(x/2); x=1 mod 4 => H(x)=max(1,H((3x+1)/4)), both smaller than x).
 if(c>3){int LN2=atoi(v[3]); int cum=0; for(u64 x=1;x<N;x++) if(H[x]>cum)cum=H[x];
  for(int n=LN+1;n<=LN2;n++){ u64 lo=1ULL<<(n-1),hi=1ULL<<n; int m=-1;u64 am=0;
   #pragma omp parallel
   { int lm=-1;u64 la=0;
     #pragma omp for schedule(dynamic,1<<20)
     for(u64 x=lo+3;x<hi;x+=4){ u128 y=x;int S=0,best=0;
       while(y>=N){ if(y&1){S++;y=(3*y+1)>>1;}else{S--;y>>=1;} if(S>best)best=S; if(y>((u128)1<<120)){fprintf(stderr,"overflow guard\n");exit(2);} }
       int h=S+H[(u64)y]; if(best>h)h=best; if(h>lm){lm=h;la=x;} }
     #pragma omp critical
     { if(lm>m||(lm==m&&la<am)){m=lm;am=la;} } }
   if(m>cum)cum=m;
   printf("EXT n=%d (x=3 mod 4 only) maxH=%d (g=%.1f) argmax=%llu cumulative max over x<2^%d: H=%d g=%.1f\n",n,m,m/2.0,(unsigned long long)am,n,cum,cum/2.0);fflush(stdout);}}
 return 0;}
