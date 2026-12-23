# Sharpened counting bound: keys of class b (below-only) lie in allowed set A (superset of the true reach);
# lifted class keys b'=b+j*2^(m-2) computed EXACTLY by enumerating complement sets (needs k-b' small).
# Rigorous: |A union Lifted| < 2^m  =>  Full(k,m) fails.
import sys, itertools
from math import comb
def T_iter(r,k):
    odd=0
    for _ in range(k):
        if r&1: r=(3*r+1)//2; odd+=1
        else: r//=2
    return r,odd
def allowed(b,m):
    Q=1<<m; V=3**b+int(1.5**b)+1
    return {v%Q for v in range(1,V+1) if v%3}
def lifted_keys(k,bp,m):
    Q=1<<m; M=1<<k; out=set(); n=k-bp
    inv=pow(pow(3,bp,M),-1,M)
    for zeros in itertools.combinations(range(k),n):
        zs=set(zeros); D=0; i=0
        for p in range(k):
            if p not in zs:
                D+=3**(bp-1-i)*(1<<p); i+=1
        r=(-D*inv)%M
        v,odd=T_iter(r,k); assert odd==bp
        out.add(v%Q)
    return out
m,b,k=map(int,sys.argv[1:4]); step=1<<(m-2); Q=1<<m
A=allowed(b,m); L=set(); cnt=0
for j in range(1,(k-b)//step+1):
    bp=b+j*step
    if k-bp>3: print("skip lifted class",bp,"(too many itineraries)"); continue
    ks=lifted_keys(k,bp,m); cnt+=comb(k,bp); L|=ks
print("m=%d b=%d k=%d |A|=%d lifted itineraries=%d distinct lifted y=%d outside A=%d  union<=%d  2^m=%d  %s"%(m,b,k,len(A),cnt,len(L),len(L-A),len(A|L),Q,"NOT Full (rigorous given SharpLower+Mod3)" if len(A|L)<Q else "inconclusive"))
