# A13 diagnostic: key sets K(k,m) = {(odd count of first k steps mod 2^(m-2), T^k r mod 2^m): 0<=r<2^k}.
# Q1: is K(k,m) a subset of K(k+1,m)? (monotonicity of reached keys)  Q2: once Full, does it stay Full?
# Q3: both-lift test: for m->m+1, a key (b,t) at level m lifts to (b mod 2^(m-2)+..., t, t+2^m) at level m+1; report
#     which lifts are missing when level-m key set is full but level-(m+1) is not.
import numpy as np, sys
def keys(k,m):
    r=np.arange(2**k,dtype=np.uint64); x=r.copy(); b=np.zeros_like(x)
    for _ in range(k):
        o=(x&np.uint64(1)).astype(bool); b+=o.astype(np.uint64)
        x=np.where(o,(3*x+np.uint64(1))>>np.uint64(1),x>>np.uint64(1))
    return np.unique((b%np.uint64(2**(m-2)))*np.uint64(2**m)+(x%np.uint64(2**m)))
for m in (3,4,5,6,7,8):
    tot=2**(m-2)*2**m; K={}
    kmax=min(m+16,24) if m<6 else 24
    for k in range(1,kmax+1): K[k]=keys(k,m)
    mono=[(k,len(np.setdiff1d(K[k],K[k+1]))) for k in range(1,kmax) if len(np.setdiff1d(K[k],K[k+1]))]
    full=[k for k in K if len(K[k])==tot]
    first=full[0] if full else None
    sizes=[len(K[k]) for k in K]
    stay=all(k in full for k in range(first,kmax+1)) if first else None
    print(f"m={m}: keys total {tot}; first full k={first}; stays full to k={kmax}: {stay}; k with K(k)\\not subset K(k+1) (k, #lost): {mono[:6]}{'...' if len(mono)>6 else ''} (count {len(mono)}); |K(k)| at k=kmax: {sizes[-1]}")
