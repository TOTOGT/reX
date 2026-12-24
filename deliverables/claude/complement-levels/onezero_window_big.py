# One-zero endpoint residues E1 for depth n=d+c via the exact window formula (validated vs direct endpoints m=4..13),
# incremental g_{j+1}=g_j/3 mod 2^K with K=n+m. Reports coverage of Mis (residues mod M missed by V) and the target w0.
import sys, time, numpy as np, gmpy2
from gmpy2 import mpz
def level(m):
    t0=time.time()
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    n=d+c; K=n+m; P=3**(c-1)
    v=np.arange(1,P,dtype=np.int64); v=v[v%3!=0]
    hit=np.zeros(M,dtype=bool); hit[v%M]=True
    mis=np.nonzero(~hit)[0]; L=len(mis)
    c3=pow(3,n-1,M)
    seen=np.zeros(M,dtype=bool)
    g=mpz(1); two_k_mod3=1 if K%2==0 else 2
    Mm=M-1
    for j in range(n):
        N=n-j
        h=int((g>>N)&Mm)
        seen[((h+1)*c3-1)%M]=True
        gm=int(g%3)
        r=(-gm*pow(two_k_mod3,-1,3))%3
        g=(g+(mpz(r)<<K))//3
    unc=mis[~seen[mis]]
    w0=3*((M-1)//3)
    w1=3*(-(-(P-M)//3)) if P>M else None
    np.save('/tmp/claude-0/seen_m%d.npy'%m,seen)
    return dict(m=m,c=c,n=n,L=int(L),counting=bool(L>n),E1=int(seen.sum()),uncovered=int(len(unc)),
                w0=w0,w0_in_E1=bool(seen[w0]),w1=w1,w1_in_E1=(bool(seen[w1]) if w1 is not None and w1<M else None),first_unc=int(unc[0]) if len(unc) else None,sec=round(time.time()-t0,1))
if __name__=="__main__":
    for m in map(int,sys.argv[1:]):
        print(level(m),flush=True)
