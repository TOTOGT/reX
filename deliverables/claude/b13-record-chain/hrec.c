// B13/B14: exact H(x)=sup_L(2 o_L - L) for all 1<=x<2^N via the identity
// H(x)=max(max_{0<=j<=s} S_j, S_s + H(T^s x)) where s=sigma(x)=first passage below x (so T^s x < x). H(1)=1, H(2)=0 (1,2-cycle).
// Per bit-length n: max H, number of maximizers, smallest maximizer; chain check: every maximizer x of the bit-length max
// that is =1 mod 4 has y=(3x+1)/4 with H(y)=H(x) (identity), others listed by residue.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc,char**argv){
  int N=argc>1?atoi(argv[1]):26; uint64_t M=1ULL<<N;
  uint8_t *H=malloc(M+1); if(!H){puts("alloc fail");return 1;}
  H[1]=1; H[2]=0;
  int maxh[64]={0}; uint64_t cnt[64]={0}, first[64]={0}; uint64_t c4[64][4]={{0}};
  int overall=1;
  for(uint64_t x=3;x<M;x++){
    uint64_t v=x; int s=0,pm=0;
    do{ if(v&1){v=(3*v+1)>>1; s++;} else {v>>=1; s--;} if(s>pm)pm=s; }while(v>=x);
    int h=s+H[v]; if(pm>h)h=pm; if(h<0)h=0; // pm>=... max(prefix max, S+H(v))
    if(h>255){printf("overflow H at %llu\n",(unsigned long long)x);return 2;}
    H[x]=h;
  }
  for(uint64_t x=1;x<M;x++){
    int n=64-__builtin_clzll(x); int h=H[x];
    if(h>maxh[n]){maxh[n]=h;cnt[n]=1;first[n]=x;for(int r=0;r<4;r++)c4[n][r]=0;c4[n][x&3]=1;}
    else if(h==maxh[n]){cnt[n]++;c4[n][x&3]++;}
  }
  int run=0;
  for(int n=1;n<=N;n++){ if(maxh[n]>run)run=maxh[n];
    printf("n=%2d maxH=%3d (g=%.1f) maximizers=%llu first=%llu  by x mod 4 [0,1,2,3]=[%llu,%llu,%llu,%llu] cumulativeMax=%d\n",n,maxh[n],maxh[n]/2.0,(unsigned long long)cnt[n],(unsigned long long)first[n],(unsigned long long)c4[n][0],(unsigned long long)c4[n][1],(unsigned long long)c4[n][2],(unsigned long long)c4[n][3],run);}
  // chain check for maximizers with x=1 mod 4 in last 8 bit-lengths: H((3x+1)/4)==H(x)? and x=3 mod 4 detail
  long viol=0,chk=0;
  for(uint64_t x=5;x<M;x+=4){ int n=64-__builtin_clzll(x); if(H[x]==maxh[n]&&H[x]>=2){ chk++; if(H[(3*x+1)/4]!=H[x])viol++; } }
  printf("1 mod 4 maximizers checked %ld, violations of H(x)=H((3x+1)/4): %ld\n",chk,viol);
  return 0;}
