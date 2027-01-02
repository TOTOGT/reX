import sys,random
from m13lib import *
m=13;M=1<<m;k=2058;d=1<<(m-2)
def low_set(s): return {0} if s==0 else {v for v in range(1,3**s) if v%3}
def run(s,seed):
    if s<9: b=s+d; need=set(range(M))-{v%M for v in low_set(s)}
    else: b=s; need=set(range(M))
    z=k-b; rng=random.Random(seed); got=0; att=0; init=len(need)
    while need and att<1500000:
        att+=1; zs=rng.sample(range(k),z)
        t,r,bb=endpoint(k,zs); assert bb==b
        if t%M in need:
            assert verify(r,k,b,t); need.discard(t%M); got+=1
    print(f"s={s} b={b} zeros={z} targeted={init} found={got} remaining={len(need)} attempts={att}",flush=True)
    return not need
print("ok",all([run(s,13000+s) for s in map(int,sys.argv[1:])]))
