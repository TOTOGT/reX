// Like pprime-m9-tail.cpp but with 128-bit states (A < 2^100, b in bits 100..) so that MM + k can exceed 64.  Exact restricted DP:
// keeps itineraries with b <= BL odd steps or at most EL even steps; reports per-label (b mod 2^(MM-3)) pair counts of (t, t+2^(MM-1)).
// A label is EXACT only if all its real fibres b = label + i*2^(MM-3) with b <= k lie inside the restriction (b<=BL or k-b<=EL);
// the program prints the exactness flag.  usage: ./a K BL EL MM
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <map>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc,char**argv){
  int k=atoi(argv[1]),BL=atoi(argv[2]),EL=atoi(argv[3]),MM=atoi(argv[4]);
  std::vector<u128> cur,nxt; cur.push_back(0);
  std::vector<u128> p3(300); p3[0]=1; for(int i=1;i<300;i++) p3[i]=p3[i-1]*3; // wraps mod 2^128
  size_t peak=1; const int SH=100; const u128 AM=(((u128)1)<<SH)-1;
  for(int j=0;j<k;j++){
    int w=MM+k-j; u128 mask=(w>=128)?~(u128)0:((((u128)1)<<w)-1); u128 mask1=(w-1>=128)?~(u128)0:((((u128)1)<<(w-1))-1);
    nxt.clear(); nxt.reserve(cur.size()*2);
    for(u128 st:cur){
      u128 A=st&AM; int b=(int)(st>>SH); u128 B=p3[b]&mask;
      for(int h0=0;h0<2;h0++){
        u128 s=(A+(h0?B:0))&mask; u128 A2; int b2=b;
        if((int)(s&1)){A2=((3*s+1)&mask)>>1;b2++;} else A2=s>>1;
        if(!(b2<=BL || (j+1-b2)<=EL)) continue;
        A2&=mask1; if(A2>>SH){fprintf(stderr,"A overflow\n");return 1;}
        nxt.push_back(A2|((u128)b2<<SH));
      }
    }
    std::sort(nxt.begin(),nxt.end()); nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end());
    cur.swap(nxt); if(cur.size()>peak)peak=cur.size();
  }
  const u64 M=1ULL<<MM,h=M/2; const int LAB=1<<(MM-3); std::map<int,std::vector<char>> seen;
  for(u128 st:cur){u128 A=st&AM;int b=(int)(st>>SH); auto&v=seen[b]; if(v.empty())v.assign(M,0); v[(u64)(A&(M-1))]=1;}
  std::map<int,std::vector<char>> lab; std::map<int,bool> exact;
  printf("k=%d BL=%d EL=%d MM=%d peak=%zu\n",k,BL,EL,MM,peak);
  for(int b=0;b<=k;b++){ int l=b%LAB; bool in=(b<=BL||k-b<=EL); if(!exact.count(l))exact[l]=true; if(!in)exact[l]=false; }
  for(auto&kv:seen){int b=kv.first; auto&v=kv.second; auto&L=lab[b%LAB]; if(L.empty())L.assign(h,0);
    for(u64 t=0;t<h;t++) if(v[t]&&v[t+h]) L[t]=1;}
  for(auto&kv:lab){int c=0;for(char x:kv.second)c+=x;if(exact[kv.first])printf(" label %d EXACT: %d/%d\n",kv.first,c,(int)h);}
}
