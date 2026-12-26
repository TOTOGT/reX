# Independent replay of the m=12 certificate (own code; D by plain top-down loop, witnesses verified by direct iteration of T).
import random,sys,time
m=12;M=1<<m;k=1034
def Dfromzeros(k,zs):
    zset=set(zs);c=0;D=0
    for n in range(k-1,-1,-1):
        if n in zset: continue
        D+=pow3[c]<<n; c+=1
    return D,c
pow3=[3**i for i in range(k+5)]
def endpoint(k,zs):
    D,b=Dfromzeros(k,zs);K=1<<k
    r=(-D*pow(pow3[b],-1,K))%K
    num=pow3[b]*r+D; assert num%K==0
    return num>>k,r,b
def verify(r,k,b,t):
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1;x=(3*x+1)//2
        else: x//=2
    return c==b and x==t and 0<=r<(1<<k)
def low_set(s):  # exact E[22,s] = V_s (b<=9 by recursion; use V_s per Fact A + attainment checked separately)
    return {0} if s==0 else {v for v in range(1,3**s) if v%3}
def run(s,seed):
    if s<9: b=s+1024; need=set(range(M))-{v%M for v in low_set(s)}
    else: b=s; need=set(range(M))
    z=k-b; rng=random.Random(seed); got=0; att=0; init=len(need)
    while need and att<400000:
        att+=1; zs=sorted(rng.sample(range(k),z))
        t,r,bb=endpoint(k,zs); assert bb==b
        tm=t%M
        if tm in need:
            assert verify(r,k,b,t); need.discard(tm); got+=1
    print(f"s={s} b={b} zeros={z} targeted={init} found={got} remaining={len(need)} attempts={att}",flush=True)
    return not need
if __name__=="__main__":
    classes=[int(a) for a in sys.argv[1:]]
    ok=all([run(s,987654+s) for s in classes]); print("ok",ok)
