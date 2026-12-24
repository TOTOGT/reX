# Sanity check of RecRank.recrank_pow2 (Lean) on random key sets with ARBITRARY a (not only odd), Q=2h, h=2^j.
import random, numpy as np
def rk(n,S):
    if not S: return 0
    M=np.zeros((len(S),n*n))
    for i,(a,t) in enumerate(S):
        for x in range(n): M[i,x*n+(a*x+t)%n]=1
    return np.linalg.matrix_rank(M)
bad=0;N=0
random.seed(7)
for j in (0,1,2,3):
    h=2**j;Q=2*h
    for _ in range(60):
        dens=random.choice([.1,.3,.6,1.0])
        S=[(a,t) for a in range(Q) for t in range(Q) if random.random()<dens]
        Ss=set(S)
        cls={(a,t%h) for a,t in S}
        Pp={(a%h,t%h) for a,t in S if (a,(t+h)%Q) in Ss}
        N+=1
        if rk(Q,S)!=len(cls)+rk(h,sorted(Pp)): bad+=1
print("cases",N,"mismatches",bad)
