# Independent brute force of Full(k,m): every (b mod 2^(m-2), t mod 2^m) equals
# (odd count of first k steps of r, T^k r mod 2^m) for some 0<=r<2^k.  T(x)=x/2 (even), (3x+1)/2 (odd).
import numpy as np, sys
def full_counts(k, m):
    r = np.arange(2**k, dtype=np.uint64)
    x = r.copy(); b = np.zeros_like(x)
    for _ in range(k):
        odd = (x & np.uint64(1)).astype(bool)
        b += odd.astype(np.uint64)
        x = np.where(odd, (3*x+np.uint64(1))>>np.uint64(1), x>>np.uint64(1))
    key = (b % np.uint64(2**(m-2)))*np.uint64(2**m) + (x % np.uint64(2**m))
    return len(np.unique(key)), 2**(2*m-2)
for m in range(2,7):
    first=None
    for k in range(1,23):
        c,tot = full_counts(k,m)
        if c==tot:
            first=k;break
    print("m=%d first full k=%d (keys %d/%d)"%(m,first,c,tot), flush=True)
