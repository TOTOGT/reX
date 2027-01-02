// Fast witness verifier without GMP (equivalent to pprime_wit_verify.py).  For every line "b t pos_1..pos_b": x = (-sum_j 3^{-j} 2^{pos_j} mod 2^(K+MM)) mod 2^K,
// then simulate T^K x with plain multi-limb arithmetic (odd: (3x+1)/2, even: x/2), require odd steps exactly at pos and endpoint mod 2^MM == t.
// A wrong x can only make the check fail; the trusted part is the simulation loop.  usage: ./v K MM file   (K+MM <= 17*64)
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cstdint>
#include <vector>
typedef uint64_t u64; typedef unsigned __int128 u128;
const int L=17, LX=30;
struct Big{u64 a[L];};
static void maskW(Big&x,int W){for(int i=0;i<L;i++){int lo=i*64;if(lo>=W)x.a[i]=0;else if(lo+64>W)x.a[i]&=((1ULL<<(W-lo))-1);}}
static Big add(Big x,const Big&y){u128 c=0;for(int i=0;i<L;i++){c+=(u128)x.a[i]+y.a[i];x.a[i]=(u64)c;c>>=64;}return x;}
static Big shl(const Big&x,int n){Big r;memset(&r,0,sizeof r);int q=n/64,s=n%64;for(int i=L-1;i>=0;i--){u64 v=0;if(i-q>=0){v=x.a[i-q]<<s;if(s&&i-q-1>=0)v|=x.a[i-q-1]>>(64-s);}r.a[i]=v;}return r;}
static Big mulW(const Big&x,const Big&y,int W){Big r;memset(&r,0,sizeof r);for(int i=0;i<L;i++){u128 c=0;for(int j=0;i+j<L;j++){c+=(u128)x.a[i]*y.a[j]+r.a[i+j];r.a[i+j]=(u64)c;c>>=64;}}maskW(r,W);return r;}
int main(int argc,char**argv){
  int K=atoi(argv[1]),MM=atoi(argv[2]),W=K+MM; if(W>L*64){puts("W too big");return 1;}
  Big one;memset(&one,0,sizeof one);one.a[0]=1; Big three=one;three.a[0]=3; Big two=one;two.a[0]=2;
  Big inv=one; for(int it=0;it<12;it++){Big t=mulW(three,inv,W); for(int i=0;i<L;i++)t.a[i]=~t.a[i]; t=add(t,one); maskW(t,W); t=add(t,two); maskW(t,W); inv=mulW(inv,t,W);}
  Big chk=mulW(three,inv,W); if(chk.a[0]!=1){puts("inverse failed");return 1;}
  for(int i=1;i<L;i++) if(chk.a[i]){puts("inverse failed");return 1;}
  std::vector<Big> IP(K+2); IP[0]=one; for(int j=1;j<=K+1;j++)IP[j]=mulW(IP[j-1],inv,W);
  FILE*f=fopen(argv[3],"r"); if(!f){puts("open fail");return 1;}
  static char buf[1<<16]; unsigned long n=0; std::vector<int> pos;
  while(fgets(buf,sizeof buf,f)){
    char*p=buf,*e; int b=strtol(p,&e,10);p=e; unsigned long t=strtoul(p,&e,10);p=e; pos.clear();
    for(;;){long v=strtol(p,&e,10); if(e==p)break; pos.push_back((int)v); p=e;}
    if((int)pos.size()!=b){printf("FAIL len b=%d t=%lu\n",b,t);return 2;}
    for(int j=1;j<b;j++) if(pos[j]<=pos[j-1]){printf("FAIL order b=%d t=%lu\n",b,t);return 2;}
    Big u;memset(&u,0,sizeof u); for(int j=1;j<=b;j++){Big s=shl(IP[j],pos[j-1]);maskW(s,W);u=add(u,s);} maskW(u,W);
    for(int i=0;i<L;i++)u.a[i]=~u.a[i]; u=add(u,one); maskW(u,W);
    u64 x[LX]; memset(x,0,sizeof x); for(int i=0;i<L;i++)x[i]=u.a[i];
    for(int i=0;i<LX*64;i++){ if(i>=K){ x[i/64]&=~(1ULL<<(i%64)); } }
    int q=0; bool ok=true;
    for(int i=0;i<K;i++){
      if(x[0]&1){ if(q>=b||pos[q]!=i){ok=false;break;} q++; u128 c=1; for(int w=0;w<LX;w++){c+=(u128)x[w]*3;x[w]=(u64)c;c>>=64;} if(c){puts("overflow");return 4;} }
      for(int w=0;w<LX-1;w++)x[w]=(x[w]>>1)|(x[w+1]<<63); x[LX-1]>>=1;
    }
    if(!ok||q!=b||(x[0]&((1ULL<<MM)-1))!=t){printf("FAIL orbit b=%d t=%lu\n",b,t);return 3;}
    n++;
  }
  printf("verified %lu witnesses K=%d MM=%d\n",n,K,MM); return 0;
}
