# Independent brute force of the P' threshold K(m). P'(k,m) = #{(b mod 2^(m-3), t mod 2^(m-1)) : both t and t+2^(m-1) occur (as T^k r mod 2^m)
# among r<2^k whose odd count is = b mod 2^(m-3)}; full total 2^(m-3)*2^(m-1). Sub-threshold sizes differ slightly from pprime-mechanism note (see note).
import numpy as np
def run(k,m):
    r=np.arange(2**k,dtype=np.uint64); x=r.copy(); b=np.zeros_like(x)
    for _ in range(k):
        o=(x&np.uint64(1)).astype(bool); b+=o.astype(np.uint64)
        x=np.where(o,(3*x+np.uint64(1))>>np.uint64(1),x>>np.uint64(1))
    M=2**m; h=M//2
    key=np.unique((b%np.uint64(2**(m-3)))*np.uint64(M)+(x%np.uint64(M)))
    s=set(key.tolist()); n=0
    for a in range(2**(m-3)):
        for t in range(h):
            if a*M+t in s and a*M+t+h in s: n+=1
    return n, 2**(m-3)*h
for m,lo,hi in ((4,5,11),(5,8,14),(6,13,18),(7,20,26)):
    for k in range(lo,hi):
        n,tot=run(k,m); print("m=%d k=%d P'=%d/%d"%(m,k,n,tot),flush=True)
        if n==tot: break
