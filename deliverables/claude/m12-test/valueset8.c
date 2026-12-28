#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc,char**argv){int k=atoi(argv[1]),B=atoi(argv[2]);static unsigned char seen[1<<20];
 for(uint64_t r=0;r<(1ULL<<k);r++){uint64_t x=r;int o=0;for(int i=0;i<k;i++){if(x&1){x=(3*x+1)>>1;o++;}else x>>=1;}
  if(o==B&&x<(1<<20))seen[x]=1;}
 long n=0,bad=0,max=0,pw=1;for(int i=0;i<B;i++)pw*=3;
 for(long v=0;v<(1<<20);v++)if(seen[v]){n++;max=v;if(v%3==0||v>=pw)bad++;}
 long miss=0;for(long v=1;v<pw;v++)if(v%3&&!seen[v])miss++;
 printf("k=%d b=%d count=%ld max=%ld outside_claimed_set=%ld claimed_set_missing=%ld (claimed size %ld)\n",k,B,n,max,bad,miss,2*(pw/3));}
