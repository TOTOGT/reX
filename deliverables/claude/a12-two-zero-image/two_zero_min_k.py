# smallest k such that the two-zero endpoint image mod 2^m is full (and stays full for all tested k up to k*+20)
from two_zero_image import endpoint, kstar
from collections import Counter
import sys
for m in range(5,10):
    M=2**m; ks=kstar(m); res={}
    for k in range(max(6,ks//3),ks+21):
        res[k]=len({endpoint(k,z1,z2)%M for z1 in range(k) for z2 in range(z1+1,k)})==M
    k0=min(k for k in res if all(res[j] for j in res if j>=k))
    fullks=[k for k in res if res[k]]
    print(f"m={m}: k*={ks}; two-zero image full for all tested k>={k0} (tested {min(res)}..{max(res)}); first full k {min(fullks) if fullks else None}; full at k<k0: {[k for k in fullks if k<k0]}",flush=True)
