// Own replay of exact key sets R_{k,m}={(b mod 2^(m-2), T^k r mod 2^m): 0<=r<2^k}.
// Write r = low + 2^j h. x_j = A + 3^b h (A integer, b = #odd steps). h = e + 2h'.
// even: A' = (A+3^b e)/2 ; odd: A' = (3(A+3^b e)+1)/2, b'=b+1. parity of x = (A+e)&1. After k steps h=0, T^k r = A.
// A only needed mod 2^w, w = m + (k-j) (each remaining step halves). Layers merged by (A mod 2^w, b). usage: k m
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef uint64_t u64;
int main(int c,char**v){int k=atoi(v[1]),m=atoi(v[2]);
 std::vector<u64> cur{0},nxt; u64 p3[80];p3[0]=1;for(int i=1;i<80;i++)p3[i]=p3[i-1]*3; // mod 2^64 fine
 for(int j=0;j<k;j++){int w=m+(k-j); u64 mask=(w>=64)?~0ULL:((1ULL<<w)-1); int wn=w-1; u64 maskn=(1ULL<<wn)-1;
  nxt.clear(); nxt.reserve(cur.size()*2);
  for(u64 s:cur){u64 b=s&127, A=s>>7; for(int e=0;e<2;e++){u64 Y=(A+(e?p3[b]:0))&mask; // = A+3^b e mod 2^w
     // parity of x = (A+e)&1 ; Y parity = (A+e)&1 too since 3^b odd
     if(!(Y&1)){u64 A2=(Y>>1)&maskn; nxt.push_back((A2<<7)|b);} else {u64 A2=((3*Y+1)&mask)>>1; A2&=maskn; nxt.push_back((A2<<7)|(b+1));}}}
  std::sort(nxt.begin(),nxt.end()); nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end()); cur.swap(nxt);
  if(j%4==0||j>k-3) fprintf(stderr,"j=%d layer=%zu\n",j,cur.size());}
 u64 ord=(m>=3)?(1ULL<<(m-2)):m; std::vector<char> seen(ord*(1ULL<<m),0); u64 M=1ULL<<m;
 for(u64 s:cur){u64 b=s&127,A=s>>7; seen[(b&(ord-1))*M+(A&(M-1))]=1;}
 u64 cnt=0;for(char x:seen)cnt+=x; printf("k=%d m=%d keys=%llu/%llu\n",k,m,(unsigned long long)cnt,(unsigned long long)seen.size());}
