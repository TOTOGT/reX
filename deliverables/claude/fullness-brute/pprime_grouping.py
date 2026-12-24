# Which grouping convention gives 248 (m=6,k=14) and 1006 (m=7,k=22)? Compare: (A) pair within same b mod 2^(m-3); (B) pair within same ACTUAL b.
import numpy as np
def run(k,m):
    r=np.arange(2**k,dtype=np.uint64); x=r.copy(); b=np.zeros_like(x)
    for _ in range(k):
        o=(x&np.uint64(1)).astype(bool); b+=o.astype(np.uint64)
        x=np.where(o,(3*x+np.uint64(1))>>np.uint64(1),x>>np.uint64(1))
    M=2**m;h=M//2;L=2**(m-3)
    key=np.unique(b*np.uint64(M)+(x%np.uint64(M))); s=set(key.tolist())
    A=set();B=set()
    for kk in key.tolist():
        bb,t=divmod(kk,M)
        if t<h and (bb*M+t+h) in s: B.add((bb%L,t))
    keyA=set((bb%L)*M+t for bb,t in (divmod(kk,M) for kk in key.tolist()))
    for a in range(L):
        for t in range(h):
            if a*M+t in keyA and a*M+t+h in keyA: A.add((a,t))
    return len(A),len(B),L*h
for m,k in ((6,14),(7,22)): print(m,k,run(k,m))
print("first full k under (A),(B):")
for m,lo in ((4,6),(5,9),(6,13),(7,21)):
    fa=fb=None
    for k in range(lo,lo+6):
        a,b,t=run(k,m)
        if a==t and fa is None: fa=k
        if b==t and fb is None: fb=k
        if fa and fb: break
    print("m=%d A=%s B=%s"%(m,fa,fb),flush=True)
