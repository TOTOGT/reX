// Exact rank (lower bound via mod p, equality with upper bound if it matches) of the folded rows present in the key set R_{k,m}.
// Rows (b mod ord, t) for each key; rank over Q of A equals rank of the Gram matrix A A^T; we compute the rank of the integer
// Gram matrix modulo p=2^31-1 (<= rank over Q).  Gram[(b,t),(b',t')] = #{h in Z/2^m : (3^b-3^b')h = t'-t mod 2^m}.
// usage: rankcov k m
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef uint64_t u64; typedef uint32_t u32;
static const u64 P=2147483647ULL;
u64 pw(u64 a,u64 e){u64 r=1;a%=P;while(e){if(e&1)r=r*a%P;a=a*a%P;e>>=1;}return r;}
int main(int c,char**v){int k=atoi(v[1]),m=atoi(v[2]);
 std::vector<u64> cur{0},nxt; u64 p3[80];p3[0]=1;for(int i=1;i<80;i++)p3[i]=p3[i-1]*3;
 for(int j=0;j<k;j++){int w=m+(k-j); u64 mask=(1ULL<<w)-1; int wn=w-1; u64 maskn=(1ULL<<wn)-1;
  nxt.clear(); nxt.reserve(cur.size()*2);
  for(u64 s:cur){u64 b=s&127,A=s>>7; for(int e=0;e<2;e++){u64 Y=(A+(e?p3[b]:0))&mask;
     if(!(Y&1)){nxt.push_back((((Y>>1)&maskn)<<7)|b);} else {u64 A2=(((3*Y+1)&mask)>>1)&maskn; nxt.push_back((A2<<7)|(b+1));}}}
  std::sort(nxt.begin(),nxt.end()); nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end()); cur.swap(nxt);}
 u64 M=1ULL<<m, ord=1ULL<<(m-2);
 std::vector<char> seen(ord*M,0);
 for(u64 s:cur){u64 b=s&127,A=s>>7; seen[(b&(ord-1))*M+(A&(M-1))]=1;}
 std::vector<std::pair<u64,u64>> keys; for(u64 b=0;b<ord;b++)for(u64 t=0;t<M;t++) if(seen[b*M+t]) keys.push_back({b,t});
 {u64 H=M/2,miss=0; std::vector<char> cov(ord*H,0); for(auto&kv:keys) cov[kv.first*H+(kv.second%H)]=1; for(char x:cov) miss+=!x; printf("top-level (s,t mod H) pairs missing: %llu of %llu\n",(unsigned long long)miss,(unsigned long long)(ord*H));}
 size_t n=keys.size(); printf("k=%d m=%d keys=%zu/%llu\n",k,m,n,(unsigned long long)(ord*M)); fflush(stdout);
 std::vector<u64> s3(ord); for(u64 b=0;b<ord;b++){u64 x=1;for(u64 i=0;i<b;i++)x=x*3%M; s3[b]=x;}
 return 0;
 std::vector<u32> G(n*n);
 for(size_t i=0;i<n;i++)for(size_t j=0;j<n;j++){
   u64 cc=(s3[keys[i].first]+M-s3[keys[j].first])%M, d=(keys[j].second+M-keys[i].second)%M, val;
   if(cc==0) val=(d==0)?M:0; else {u64 g=cc&(~cc+1); val=(d%g==0)?g:0;} G[i*n+j]=(u32)(val%P);}
 size_t rank=0;
 for(size_t col=0;col<n&&rank<n;col++){
   size_t piv=rank; while(piv<n&&G[piv*n+col]==0)piv++; if(piv==n)continue;
   if(piv!=rank) for(size_t x=0;x<n;x++) std::swap(G[piv*n+x],G[rank*n+x]);
   u64 inv=pw(G[rank*n+col],P-2);
   for(size_t r=rank+1;r<n;r++){ u64 f=G[r*n+col]; if(!f)continue; f=f*inv%P; u32*R=&G[r*n+0]; u32*Q=&G[rank*n+0];
     for(size_t x=col;x<n;x++){ R[x]=(u32)((R[x]+P-(f*Q[x])%P)%P);} }
   rank++; }
 printf("k=%d m=%d keys=%zu rank_mod_p>=%zu  (target (4^m+20)/6=%llu)\n",k,m,n,rank,(unsigned long long)((((1ULL<<(2*m))+20)/6)));
}
