// Exact enumeration of parity words w (length n<=NMAX, b ones, q=2^n-3^b>0) such that the
// cycle equation q*x = d (from 2^n T^n(x) = 3^b x + d) has an integer solution x>=1.
// By the verified-by-finite-test criterion x then follows w and returns to itself.
// Prints each distinct x found with the (n,b) and count of words; every x is replayed with T.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef __int128 i128;
static u64 P3[64],P2[64];
int main(int argc,char**argv){
  int NMAX=argc>1?atoi(argv[1]):24;
  P3[0]=P2[0]=1; for(int i=1;i<64;i++){P3[i]=P3[i-1]*3;P2[i]=P2[i-1]*2;}
  for(int n=1;n<=NMAX;n++) for(int b=0;b<=n;b++){
    if(P3[b]>=P2[n]) continue;                 // need q>0 for positive cycle (q<0 gives x<0 unless d<0)
    u64 q=P2[n]-P3[b]; u64 found=0; u64 xs_seen[8]; int nx=0;
    // enumerate subsets of size b of positions 0..n-1 as odd steps (bitmask), Gosper's hack
    u64 mask = b? ((1ULL<<b)-1):0, lim=1ULL<<n; u64 words=0;
    while(1){
      words++;
      i128 d=0; for(int i=0;i<n;i++) if(mask>>i&1) d=3*d+(i128)P2[i];
      // careful: d recursion: odd at step i (n_before=i): d=3d+2^i; even: d unchanged
      if(d>0 && d%q==0){ u64 x=(u64)(d/q);
        // replay
        u64 y=x; int ok=1; for(int i=0;i<n;i++){ if((y&1)!=((mask>>i)&1)){ok=0;break;} y=(y&1)?(3*y+1)/2:y/2; }
        if(!ok||y!=x){printf("REPLAY FAIL n=%d b=%d mask=%llx x=%llu\n",n,b,mask,x);return 1;}
        found++; int k; for(k=0;k<nx;k++) if(xs_seen[k]==x) break; if(k==nx&&nx<8) xs_seen[nx++]=x; }
      if(b==0) break;
      u64 c=mask&-mask, r=mask+c; mask=(((r^mask)>>2)/c)|r; if(mask>=lim) break;
    }
    if(found){ printf("n=%d b=%d q=%llu words=%llu cycle-words-with-positive-integer-solution=%llu distinct x:",n,b,q,words,found);
      for(int k=0;k<nx;k++) printf(" %llu",xs_seen[k]); printf("\n"); }
  }
  printf("done n<=%d\n",NMAX); return 0; }
