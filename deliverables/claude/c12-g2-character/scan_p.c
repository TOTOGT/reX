#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u; typedef unsigned __int128 U;
static u mm(u a,u b,u p){return (U)a*b%p;}
static u pw(u b,u e,u p){u r=1;b%=p;while(e){if(e&1)r=mm(r,b,p);b=mm(b,b,p);e>>=1;}return r;}
int main(int c,char**v){int a=atoi(v[1]);u j0=atoll(v[2]),j1=atoll(v[3]);u P=1;for(int i=1;i<a;i++)P*=3;u N=2*P;
 for(u j=j0;j<j1;j++){u p=1+j*P; if(p%3==0||p%2==0)continue; u x=pw(2,N/3,p); if((mm(x,x,p)+x+1)%p==0)printf("%llu\n",p);} }
