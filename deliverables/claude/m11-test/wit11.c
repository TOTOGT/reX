// own witness search Full(k,10): keys (b mod 2^(m-2), t mod 2^m). 5x64-bit limbs (320 bits >= k+m).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#define NL 9
typedef unsigned __int128 u128; typedef uint64_t u64; typedef struct {u64 a[NL];} L;
static L add(L x,L y){L z;u128 c=0;for(int i=0;i<NL;i++){c+=(u128)x.a[i]+y.a[i];z.a[i]=(u64)c;c>>=64;}return z;}
static L shl(L x,int s){L z;memset(&z,0,sizeof z);int w=s/64,b=s%64;for(int i=NL-1;i>=w;i--){u64 v=x.a[i-w]<<b;if(b&&i-w-1>=0)v|=x.a[i-w-1]>>(64-b);z.a[i]=v;}return z;}
static L mul(L p,L q){L r;memset(&r,0,sizeof r);for(int i=0;i<NL;i++)for(int j=0;i+j<NL;j++){u128 pr=(u128)p.a[i]*q.a[j];L t;memset(&t,0,sizeof t);t.a[i+j]=(u64)pr;if(i+j+1<NL)t.a[i+j+1]=(u64)(pr>>64);r=add(r,t);}return r;}
static u64 s[2]={88172645463325252ULL,1234567ULL};
static u64 rnd(){u64 a=s[0],b=s[1];s[0]=b;a^=a<<23;s[1]=a^b^(a>>17)^(b>>26);return s[1]+b;}
int K,M=11;unsigned QM;static L (*sh)[600];static L cj[600];
static unsigned win(L x){int li=K/64,bo=K%64;u128 w=((u128)x.a[li])>>bo;if(li+1<NL)w|=((u128)x.a[li+1])<<(64-bo);return (unsigned)(w&QM);}
static int pos[600];static char *have;static int nhave=0;static int ORD;
static void record(int b,L sum){unsigned w=win(sum);unsigned q=1;for(int i=0;i<b;i++)q=(q*3)&QM;unsigned t=(0u-q*w)&QM;long id=(long)(b%ORD)*(QM+1)+t;
 if(!have[id]){have[id]=1;nhave++;printf("%d %u",b,t);for(int i=1;i<=b;i++)printf(" %d",pos[i]);printf("\n");}}
int main(int c,char**v){K=atoi(v[1]);long long sm_small=atoll(v[2]),sm_mid=atoll(v[3]),sm_hi=atoll(v[4]);int exh_lo=atoi(v[5]);s[0]^=atoll(v[6]);QM=(1u<<M)-1;ORD=1<<(M-2);
 have=calloc((long)ORD*(QM+1),1);sh=malloc(sizeof(L)*600*600);
 L inv3;memset(&inv3,0xAA,sizeof inv3);inv3.a[0]=0xAAAAAAAAAAAAAAABULL;L p=inv3;
 for(int j=1;j<=K;j++){L n;for(int i=0;i<NL;i++)n.a[i]=~p.a[i];L one;memset(&one,0,sizeof one);one.a[0]=1;cj[j]=add(n,one);p=mul(p,inv3);}
 for(int j=1;j<=K;j++)for(int n=0;n<K;n++)sh[j][n]=shl(cj[j],n);
 for(int b=0;b<=K;b++){
  int low=(b%ORD)<=8; long long samples=(b<=8||b>=ORD)?sm_small:((b>ORD-1)?sm_small:sm_mid);
  if(b>=K-5)samples=0; // handled exhaustively below via zeros
  if(b==0){L z;memset(&z,0,sizeof z);record(0,z);continue;}
  int arr[600];
  if(b<=exh_lo && 0){}
  if(K-b<=3){ // exhaustive over zero positions
    int z=K-b;int zs[4];
    // enumerate subsets of zero positions of size z
    int cnt=1;for(int i=0;i<z;i++)zs[i]=i;
    while(1){char isz[600];memset(isz,0,sizeof isz);for(int i=0;i<z;i++)isz[zs[i]]=1;
      L sum;memset(&sum,0,sizeof sum);int j=0;for(int n=0;n<K;n++)if(!isz[n]){j++;sum=add(sum,sh[j][n]);pos[j]=n;}
      record(b,sum);
      int i=z-1;while(i>=0&&zs[i]==K-z+i)i--; if(i<0)break; zs[i]++;for(int t=i+1;t<z;t++)zs[t]=zs[t-1]+1;}
    continue;}
  if(K-b<=14)samples=sm_hi; else if(b>=ORD)samples=sm_hi;
  for(long long it=0;it<samples;it++){for(int i=0;i<K;i++)arr[i]=i;
     for(int i=0;i<b;i++){int r=i+rnd()%(K-i);int t=arr[i];arr[i]=arr[r];arr[r]=t;}
     for(int i=1;i<b;i++){int x=arr[i],jj=i-1;while(jj>=0&&arr[jj]>x){arr[jj+1]=arr[jj];jj--;}arr[jj+1]=x;}
     L sum;memset(&sum,0,sizeof sum);for(int i=0;i<b;i++){sum=add(sum,sh[i+1][arr[i]]);pos[i+1]=arr[i];}
     record(b,sum);}
 }
 fprintf(stderr,"k=%d keys with witnesses: %d of %ld\n",K,nhave,(long)ORD*(QM+1));}
