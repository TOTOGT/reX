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

 u64 h=M/2, ord1=ord/2; std::vector<char> Pp(ord1*h,0);
 for(u64 b=0;b<ord;b++)for(u64 t=0;t<h;t++) if(seen[b*M+t]&&seen[b*M+t+h]) Pp[(b&(ord1-1))*h+t]=1;
 u64 cnt=0; for(char x:Pp) cnt+=x;
 printf("m=%d k=%d |P'|=%llu of %llu\n",m,k,(unsigned long long)cnt,(unsigned long long)(ord1*h));
}
