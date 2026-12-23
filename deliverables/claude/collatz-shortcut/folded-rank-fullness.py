# smallest k with R_{k,m} = <3> x Z_M (full family), and rank/bound ratio; exact enumeration
import sys
def run(K,mmax):
    first={}
    for k in range(1,K+1):
        # enumerate r in [0,2^k): vectorised via numpy
        import numpy as np
        r=np.arange(2**k,dtype=np.int64); x=r.copy(); b=np.zeros_like(r)
        for _ in range(k):
            odd=x&1; b+=odd; x=np.where(odd==1,(3*x+1)//2,x//2)
        for m in range(2,mmax+1):
            M=2**m
            S={pow(3,i,M) for i in range(M)}
            s=np.array([pow(3,i,M) for i in range(k+1)])[b]
            keys=set(zip(s.tolist(),(x%M).tolist())) if k<=16 else None
            if keys is None:
                keys=set(np.unique(s*M+(x%M)).tolist()); keys={(a//M,a%M) for a in keys}
            full = len(keys)==len(S)*M
            if full and m not in first: first[m]=k; print("m",m,"first full k",k,flush=True)
    print(first)
run(int(sys.argv[1]),int(sys.argv[2]))
