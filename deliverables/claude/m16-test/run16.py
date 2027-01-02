# m=16 certificate at k=16396: witnesses for the 14 exceptional slope classes. Own code.
# Verifier: block iteration of T. A run of L odd steps from x is legal iff 2^L | x+1 and gives 3^L (x+1)/2^L - 1
# (Lean: AllOddSuffix.Tn_allodd / par_allodd); even steps halve. Odd steps are counted; a random 1% of witnesses is also re-checked
# step by step.
import sys,random
m=16;M=1<<m;k=16396;d=1<<(m-2)
P3=[3**i for i in range(k+3)]
def low_set(s): return {0} if s==0 else {v%M for v in range(1,3**s) if v%3}
def endpoint(zs,b,K,inv):
    zs=sorted(zs); D=0; c=0; hi=k-1
    for z in reversed(zs):
        lo=z+1; L=hi-lo+1
        if L>0: D+=P3[c]*((P3[L]-(1<<L))<<lo); c+=L
        hi=z-1
    L=hi+1
    if L>0: D+=P3[c]*(P3[L]-(1<<L)); c+=L
    assert c==b
    r=(-D*inv)&(K-1); return (P3[b]*r+D)>>k,r
def verify_blocks(r,b,t):
    if not (0<=r<(1<<k)): return False
    x=r;steps=0;odd=0
    while steps<k:
        if x==0: steps=k;break
        if x&1:
            y=x+1; L=(y&-y).bit_length()-1; L=min(L,k-steps)
            x=P3[L]*((x+1)>>L)-1; odd+=L; steps+=L
        else:
            e=(x&-x).bit_length()-1; e=min(e,k-steps); x>>=e; steps+=e
    return odd==b and x==t
def verify_direct(r,b,t):
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1;x=(3*x+1)//2
        else: x//=2
    return c==b and x==t
def run(s,seed):
    if s<11: b=s+d; need=set(range(M))-low_set(s)
    else: b=s; need=set(range(M))
    z=k-b; K=1<<k; inv=pow(P3[b],-1,K); rng=random.Random(seed); got=0; att=0; init=len(need); chk=0
    while need and att<4000000:
        att+=1; zs=rng.sample(range(k),z)
        t,r=endpoint(zs,b,K,inv)
        if t%M in need:
            assert verify_blocks(r,b,t)
            if rng.random()<0.01: assert verify_direct(r,b,t); chk+=1
            need.discard(t%M); got+=1
    print(f"s={s} b={b} zeros={z} targeted={init} found={got} remaining={len(need)} attempts={att} direct_rechecks={chk}",flush=True)
    return not need
if __name__=="__main__":
    print("ok",all([run(s,16000+s) for s in map(int,sys.argv[1:])]))
