// Is the folded key set K(k,m)={(b mod 2^(m-2), T^k r mod 2^m): r<2^k} contained in K(k+1,m)? Exhaustive, m<=7, k<=KMAX.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
int main(int c,char**v){int m=atoi(v[1]),KMAX=atoi(v[2]);u64 M=1ULL<<m,O=m>=3?(1ULL<<(m-2)):m;
 unsigned char *prev=NULL,*cur=malloc(O*M);int pk=0;
 for(int k=1;k<=KMAX;k++){memset(cur,0,O*M);
  for(u64 r=0;r<(1ULL<<k);r++){u64 x=r;int b=0;for(int i=0;i<k;i++){if(x&1){x=(3*x+1)>>1;b++;}else x>>=1;}
   cur[(b%O)*M+(x%M)]=1;}
  int n=0,viol=0;for(u64 i=0;i<O*M;i++){n+=cur[i];if(prev&&prev[i]&&!cur[i])viol++;}
  printf("m=%d k=%d keys=%d/%llu  lost_from_prev=%d\n",m,k,n,O*M,viol);
  if(!prev)prev=malloc(O*M);memcpy(prev,cur,O*M);}
}
