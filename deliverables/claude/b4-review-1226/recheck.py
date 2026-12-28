# Independent recomputation of the numbers in ChatGPT's 25 Dec queue review (R1/R3 data). Own code; does not import theirs.
from fractions import Fraction as F
import sympy
def g2(x):
    """2g(x)=max over L>=0 of (2*odd_L - L) along shortcut map T; walk via standard Collatz and expand halvings."""
    s=0; best=0; L=0; y=x
    while True:
        if y==1:
            # tail 1->2->1...: scores +1 then -1 : only the first +1 can exceed prior best
            best=max(best,s+1); return best,L
        if y&1: s+=1; y=(3*y+1)//2
        else: s-=1; y//=2
        L+=1; best=max(best,s)
W=[13371194527,31694683323,35656518739,75128138247,133561134663,142626074959,150256276495,277625049031,296467764763]
for x in W:
    h,L=g2(x); print(x,x.bit_length(),"g=",F(h,2),"steps to 1=",L)
# exact stationary law on Z/3^a via sympy rational nullspace, a=1..3, with the chain y->y/2, (3y+1)/2
for a in (1,2,3):
    M=3**a; i2=(M+1)//2
    P=sympy.zeros(M,M)
    for y in range(M):
        P[y,(y*i2)%M]+=sympy.Rational(1,2); P[y,((3*y+1)*i2)%M]+=sympy.Rational(1,2)
    ns=(P.T-sympy.eye(M)).nullspace(); assert len(ns)==1
    v=ns[0]; v=v/sum(v)
    print("a=%d"%a,"pi=",list(v) if a<3 else "support",sum(1 for t in v if t!=0),"max",max(v),"at",[i for i in range(M) if v[i]==max(v)],"sum",sum(v))
    if a==1:
        cyc=[0,F(1,2),F(1,2)]; print("TV(cycle law,pi_1)=",sum(abs(F(c)-sympy.Rational(t.p,t.q)) for c,t in zip(cyc,v))/2)
