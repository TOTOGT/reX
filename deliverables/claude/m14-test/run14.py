# m=14 certificate at k=4107: witnesses for the 13 exceptional slope classes. Own code; each witness verified by direct iteration of T.
import sys,random
m=14;M=1<<m;k=4107;d=1<<(m-2)
P3=[3**i for i in range(k+3)]
def low_set(s): return {0} if s==0 else {v%M for v in range(1,3**s) if v%3}
def prep(b):
    K=1<<k; return K,pow(P3[b],-1,K)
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
def verify(r,b,t):
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1;x=(3*x+1)//2
        else: x//=2
    return c==b and x==t and 0<=r<(1<<k)
def run(s,seed):
    if s<10: b=s+d; need=set(range(M))-low_set(s)
    else: b=s; need=set(range(M))
    z=k-b; K,inv=prep(b); rng=random.Random(seed); got=0; att=0; init=len(need)
    while need and att<3000000:
        att+=1; zs=rng.sample(range(k),z)
        t,r=endpoint(zs,b,K,inv)
        if t%M in need:
            assert verify(r,b,t); need.discard(t%M); got+=1
    print(f"s={s} b={b} zeros={z} targeted={init} found={got} remaining={len(need)} attempts={att}",flush=True)
    return not need
if __name__=="__main__":
    print("ok",all([run(s,14000+s) for s in map(int,sys.argv[1:])]))
