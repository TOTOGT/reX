"""First depth a(c) with Att a c (Attain.lean): every t in V_c={1<=t<3^c, 3∤t} equals T^a r for some 0<=r<2^a with exactly c odd steps.
Exact DP: state (x=T^k a0, b) for a0<2^k; r=a0+2^k e, T^(k+1)(r)=T(x+3^b e). States with b>c pruned (b never decreases). No mod arithmetic."""
import numpy as np, sys
def first_depth(c, kmax):
    P=[3**i for i in range(c+2)]
    # states as sorted int64 keys x*(c+1)+b
    keys=np.array([0],dtype=np.int64)
    Vc=P[c]*2//3
    for k in range(0,kmax+1):
        x=keys//(c+1); b=keys%(c+1)
        sel=(b==c)&(x>=1)&(x<P[c])&(x%3!=0)
        cnt=len(np.unique(x[sel]))
        if cnt==Vc: return k
        nk=[]
        for e in (0,1):
            y=x+np.array([P[i] for i in range(c+1)],dtype=np.int64)[b]*e
            odd=(y&1)==1
            nx=np.where(odd,(3*y+1)//2,y//2); nb=b+odd
            ok=nb<=c
            nk.append(nx[ok]*(c+1)+nb[ok])
        keys=np.unique(np.concatenate(nk))
    return None
for c in range(1,int(sys.argv[1])+1):
    a=first_depth(c,4*c+2)
    print(f"c={c} a(c)={a} 4c-2={4*c-2} a-c={None if a is None else a-c}",flush=True)
