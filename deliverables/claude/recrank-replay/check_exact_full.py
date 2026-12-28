# Numeric replay for CutFolded.rank_cutMat_eq_of_full (Lean): when P' is full, rank = #classes + (4^j+20)/6.
# Own code: keys of the real itineraries, P' from the definition, #classes, and the float rank of the actual cut matrix.
import numpy as np, itertools
def T(x): return (3*x+1)//2 if x&1 else x//2
def endpoints(k):
    out=[]
    for r in range(2**k):
        x=r;o=0
        for _ in range(k):
            if x&1:o+=1
            x=T(x)
        out.append((x,o))
    return out
def cut_rank(ep,m):
    Q=2**m; M=np.zeros((len(ep),Q*Q))
    for i,(x,o) in enumerate(ep):
        a=pow(3,o,Q)
        for h in range(Q): M[i,h*Q+((x+a*h)%Q)]=1
    return np.linalg.matrix_rank(M)
rows=[]
for m,ks in ((4,range(6,11)),(5,range(9,14)),(6,range(12,14))):
    j=m-1;h=2**j;Q=2**m
    for k in ks:
        ep=endpoints(k); K={(pow(3,o,Q),x%Q) for x,o in ep}
        cls={(a,t%h) for a,t in K}
        Pp={(a%h,t%h) for a,t in K if (a,(t+h)%Q) in K}
        full={(pow(3,b,h),t) for b in range(h) for t in range(h)}
        isfull = full<=Pp
        r=cut_rank(ep,m); pred=len(cls)+(4**j+20)//6
        print(m,k,"classes",len(cls),"Pfull",isfull,"rank",r,"c+formula",pred, "OK" if (not isfull or r==pred) and r<=pred else "VIOLATION")
