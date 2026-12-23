// own witness search Full(k,9): for each key (b mod 128, t) output positions of ones. closed form, 3x64-bit limbs.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef struct {u64 a[3];} L;
static L add(L x,L y){L z;u128 c=0;for(int i=0;i<3;i++){c+=(u128)x.a[i]+y.a[i];z.a[i]=(u64)c;c>>=64;}return z;}
static L shl(L x,int s){L z={{0,0,0}};int w=s/64,b=s%64;for(int i=2;i>=w;i--){u64 v=x.a[i-w]<<b;if(b&&i-w-1>=0)v|=x.a[i-w-1]>>(64-b);z.a[i]=v;}return z;}
static L mul(L p,L q){L r={{0,0,0}};for(int i=0;i<3;i++)for(int j=0;i+j<3;j++){u128 pr=(u128)p.a[i]*q.a[j];L t={{0,0,0}};t.a[i+j]=(u64)pr;if(i+j+1<3)t.a[i+j+1]=(u64)(pr>>64);r=add(r,t);}return r;}
static u64 s[2]={88172645463325252ULL,1234567ULL};
static u64 rnd(){u64 a=s[0],b=s[1];s[0]=b;a^=a<<23;s[1]=a^b^(a>>17)^(b>>26);return s[1]+b;}
int K,M=9,NS;static L sh[140][200];static L cj[140];
static unsigned win(L x){int li=K/64,bo=K%64;u128 w=((u128)x.a[li])>>bo;if(li+1<3)w|=((u128)x.a[li+1])<<(64-bo);return (unsigned)(w&511);}
static int pos[200];static char have[128*512];static int hb[128*512];static unsigned char wp[128*512][12];static int wn[128*512];
static int nhave=0;
static void record(int b,L sum){unsigned w=win(sum);unsigned p3=1;for(int i=0;i<b%128;i++);// compute 3^b mod 512
 unsigned q=1;for(int i=0;i<b;i++)q=(q*3)&511;unsigned t=(0u-q*w)&511;int id=(b%128)*512+t;
 if(!have[id]){have[id]=1;nhave++;FILE*f=stdout;fprintf(f,"%d %u %d",b,t,b);for(int i=1;i<=b;i++)fprintf(f," %d",pos[i]);fprintf(f,"\n");}}
int main(int c,char**v){K=atoi(v[1]);long long samples=atoll(v[2]);int exh=atoi(v[3]);int W=K+M;
 L inv3={{0xAAAAAAAAAAAAAAABULL,0xAAAAAAAAAAAAAAAAULL,0xAAAAAAAAAAAAAAAAULL}};L p=inv3;
 for(int j=1;j<=K;j++){L n={{~p.a[0],~p.a[1],~p.a[2]}};L one={{1,0,0}};cj[j]=add(n,one);p=mul(p,inv3);}
 for(int j=1;j<=K;j++)for(int n=0;n<K;n++)sh[j][n]=shl(cj[j],n);
 for(int b=0;b<=K;b++){
  if(b<=exh){ // exhaustive nested
   if(b==0){L z={{0,0,0}};record(0,z);continue;}
   L part[200];memset(part,0,sizeof part);int idx[200];int j=1;idx[1]=0;
   while(j>=1){ if(idx[j]>K-(b-j+1)){j--;if(j>=1)idx[j]++;continue;}
     part[j]=add(part[j-1],sh[j][idx[j]]);pos[j]=idx[j];
     if(j==b){record(b,part[j]);idx[j]++;} else {j++;idx[j]=idx[j-1]+1;}}
  } else {
   int arr[200];for(long long it=0;it<samples;it++){for(int i=0;i<K;i++)arr[i]=i;
     for(int i=0;i<b;i++){int r=i+rnd()%(K-i);int t=arr[i];arr[i]=arr[r];arr[r]=t;}
     // sort the first b
     for(int i=1;i<b;i++){int x=arr[i],jj=i-1;while(jj>=0&&arr[jj]>x){arr[jj+1]=arr[jj];jj--;}arr[jj+1]=x;}
     L sum={{0,0,0}};for(int i=0;i<b;i++){sum=add(sum,sh[i+1][arr[i]]);pos[i+1]=arr[i];}
     record(b,sum);}
  }}
 fprintf(stderr,"k=%d keys with witnesses: %d of %d\n",K,nhave,128*512);}
