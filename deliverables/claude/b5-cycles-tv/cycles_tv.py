# B5: total variation between the empirical residue law of known periodic orbits of T (x/2, (3x+1)/2) and the stationary law pi_a of the
# tower chain on Z/3^a (each of the two moves prob 1/2). pi_a from exact-rational-free double power iteration (residual<1e-14), a=1..8.
# Periodic orbits of T in Z: positive {1,2}; negative fixed point -1; negative cycles {-5,-7,-10}, and {-17,...} (found by search below).
import numpy as np
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def cycles(lo,hi):
    seen=set();out=[]
    for x0 in range(lo,hi):
        if x0==0: continue
        x=x0
        for _ in range(2000): x=T(x)
        c=[x];y=T(x)
        while y!=x: c.append(y); y=T(y)
        key=frozenset(c)
        if key not in seen: seen.add(key); out.append(c)
    return out
def pi(a):
    M=3**a; i2=pow(2,-1,M); p=np.ones(M)/M
    ys=np.arange(M); A=(ys*i2)%M; B=((3*ys+1)*i2)%M
    for _ in range(100000):
        q=np.zeros(M); np.add.at(q,A,p/2); np.add.at(q,B,p/2)
        if np.abs(q-p).sum()<1e-15: p=q;break
        p=q
    return p
cs=cycles(-3000,3000)
print("cycles of T found from starts in [-3000,3000]:",[sorted(c) for c in cs])
for a in range(1,9):
    M=3**a; p=pi(a)
    row=[]
    for c in cs:
        law=np.zeros(M)
        for x in c: law[x%M]+=1/len(c)
        row.append(0.5*np.abs(law-p).sum())
    print("a=%d TV(cycle law, pi_a) for cycles %s: %s"%(a,[len(c) for c in cs],["%.6f"%r for r in row]))
