// C12 G2: c = I_A(1) mod p via the same chain as g2_mod_p.py levels_mod_p, memory-lean C.
// usage: g2_chain A p
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 p;
static u64 mm(u64 a,u64 b){return (u128)a*b%p;}
static u64 pw(u64 b,u64 e){u64 r=1;b%=p;while(e){if(e&1)r=mm(r,b);b=mm(b,b);e>>=1;}return r;}
static u64 inv(u64 a){return pw(a,p-2);}
int main(int argc,char**argv){
  int A=atoi(argv[1]); p=strtoull(argv[2],0,10);
  u64 *prev=calloc(3,8); prev[1]=1; prev[2]=2%p; // level 1 modulus 3
  u64 Pm=3, last_c=0; u64 inv2=inv(2);
  for(int a=2;a<=A;a++){
    u64 P=Pm*3, N=2*Pm;
    u64 Dm=(pw(2,N/3)+p-1)%p;
    if(Dm==0){fprintf(stderr,"Dm=0 at a=%d\n",a);return 2;}
    u64 iDm=inv(Dm);
    u64 C=(a<A)?mm((pw(2,N)+p-1)%p,iDm):0;
    if(a==A && argc>3){ // c-only top level (no cur array): memory-lean
      u64 z0=1,s0=0,pw0=pw(2,N-1);
      for(u64 i=0;i<N;i++){ if(z0%3==2) s0=(s0+mm(pw0,prev[((2*z0-1)/3)%Pm]))%p; pw0=mm(pw0,inv2); z0=2*z0%P;}
      printf("a=%d c=I_a(1)=%llu (c-only mode: zeros/charlaw not checked)\n",a,(unsigned long long)mm(s0,iDm)); return 0; }
    u64 *cur=calloc(P,8);
    u64 z=1,s=0,pwr=pw(2,N-1);
    for(u64 i=0;i<N;i++){
      if(z%3==2) s=(s+mm(pwr,prev[((2*z-1)/3)%Pm]))%p;
      pwr=mm(pwr,inv2); z=2*z%P;
    }
    cur[1]=mm(s,iDm); z=1;
    for(u64 i=0;i+1<N;i++){
      u64 sub=(z%3==2)?mm(C,prev[((2*z-1)/3)%Pm]):0;
      u64 nz=2*z%P; cur[nz]=(2*cur[z]%p+p-sub)%p; z=nz;
    }
    // character law + zero count at this level
    u64 zeros=0,bad=0; z=1;
    for(u64 i=0;i<N;i++){ if(cur[z]==0)zeros++; if(cur[2*z%P]!=2*cur[z]%p)bad++; z=2*z%P;}
    printf("a=%d c=I_a(1)=%llu zeros=%llu/%llu charlaw_violations=%llu\n",a,(unsigned long long)cur[1],(unsigned long long)zeros,(unsigned long long)N,(unsigned long long)bad);
    fflush(stdout);
    free(prev); prev=cur; Pm=P;
  }
  return 0;
}
