// Independent witness search. For odd-position set P (|P|=b) in [0,k): D=sum_i 3^(b-1-i) 2^(j_i); r=(-D)*3^{-b} mod 2^k.
// Then verify by iterating T k times from r: odd count must be b, record (b mod 2^(m-2), T^k r mod 2^m).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static int k,m; static u64 M,B; static char*seen; static char sampled[4096]; static u64 cnt,bad;
static u64 s0=88172645463325252ULL;
static inline u64 rnd(){s0^=s0<<13;s0^=s0>>7;s0^=s0<<17;return s0;}
static u128 inv3pow(int b){u128 x=1;for(int i=0;i<b;i++)x*=3; u128 y=1; for(int i=0;i<8;i++) y*=2-x*y; return y;} // Newton mod 2^128
static void test(int*pos,int b){u128 D=0;for(int i=0;i<b;i++)D=3*D+((u128)1<<pos[i]); // positions increasing: D=sum 3^(b-1-i)2^{j_i}
 u128 mask=(((u128)1)<<k)-1; u128 r=((u128)0-D)*inv3pow(b)&mask;
 u128 x=r;int bb=0;for(int j=0;j<k;j++){if(x&1){x=(3*x+1)>>1;bb++;}else x>>=1;}
 if(bb!=b){bad++;return;} u64 key=(u64)(b&(B-1))*M+(u64)(x&(M-1)); if(!seen[key]){seen[key]=1;cnt++;}}
static int pos[128];
static void enumr(int start,int idx,int b){if(idx==b){test(pos,b);return;}for(int j=start;j<=k-(b-idx);j++){pos[idx]=j;enumr(j+1,idx+1,b);}}
int main(int c,char**v){k=atoi(v[1]);m=atoi(v[2]);u64 N=strtoull(v[3],0,10),S=strtoull(v[4],0,10);M=1ULL<<m;B=1ULL<<(m-2);seen=calloc(M*B,1);
 for(int b=0;b<=k;b++){ // binomial
  double bin=1;for(int i=0;i<b;i++)bin=bin*(k-i)/(i+1);
  if(bin<=N){enumr(0,0,b);} else {sampled[b&(B-1)]=1; for(u64 t=0;t<S;t++){ // random b-subset
    int perm[128];for(int i=0;i<k;i++)perm[i]=i;for(int i=0;i<b;i++){int j=i+rnd()%(k-i);int t2=perm[i];perm[i]=perm[j];perm[j]=t2;}
    int p[128];memcpy(p,perm,b*sizeof(int));for(int i=1;i<b;i++){int x=p[i],j=i-1;while(j>=0&&p[j]>x){p[j+1]=p[j];j--;}p[j+1]=x;}test(p,b);}}}
 printf("k=%d m=%d keys=%llu/%llu mismatches=%llu\n",k,m,(unsigned long long)cnt,(unsigned long long)(M*B),(unsigned long long)bad);
 if(cnt<M*B){int shown=0;for(u64 s=0;s<B&&shown<4;s++)for(u64 y=0;y<M&&shown<4;y++)if(!seen[s*M+y]){printf(" missing (%llu,%llu) %s\n",(unsigned long long)s,(unsigned long long)y,sampled[s]?"class-sampled(uncertified)":"CERTIFIED-ABSENT (class exhaustively enumerated)");shown++;}}}
