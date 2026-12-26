// first k with below-only value set of class b equal to V_b={1<=v<3^b, 3!|v}; exhaustive over C(k,b) itineraries
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64;
int b,k; u64 P3[40]; u64 N3; unsigned char *seen; u64 cnt; u64 inv3b,mask;
static void rec(int idx,int start,u64 D){
  if(idx==b){ u64 r=((0-D)*inv3b)&mask; u64 v=(u64)((((unsigned __int128)N3*r)+D)>>k); if(!seen[v]){seen[v]=1;cnt++;} return;}
  for(int j=start;j<=k-(b-idx);j++) rec(idx+1,j+1,D+P3[b-1-idx]*(1ULL<<j));
}
int main(int c,char**v){ b=atoi(v[1]); int k0=atoi(v[2]),k1=atoi(v[3]);
  P3[0]=1; for(int i=1;i<40;i++)P3[i]=P3[i-1]*3; N3=P3[b];
  u64 full=0; for(u64 x=1;x<N3;x++) if(x%3) full++;
  seen=malloc(N3);
  for(k=k0;k<=k1;k++){ mask=(1ULL<<k)-1; u64 x=1; for(int i=0;i<7;i++) x*=2-N3*x; inv3b=x&mask;
    for(u64 i=0;i<N3;i++)seen[i]=0; cnt=0; rec(0,0,0);
    int bad=0; for(u64 i=0;i<N3;i++) if(seen[i]&&(i%3==0||i==0)) bad++;
    printf("b=%d k=%d reached %llu/%llu outside_V_b=%d\n",b,k,cnt,full,bad); fflush(stdout);
    if(cnt==full&&!bad){printf("b=%d first full k=%d\n",b,k);break;}
  } }
