# Exact integer replay of the independence step in folded-rank-universal-bound-note.md:
# for R = <3> x Z_M (M=2^m), the functionals F_0, F_{L,sigma,tau} (+-1/0 integer vectors on R)
# are nonzero and pairwise orthogonal under the standard bilinear form; count == (4^m+20)/6.
# Pure integer arithmetic (characteristic 0), independent of the mod-p ranks used earlier.
import itertools
def run(m):
    M=2**m; S=sorted({pow(3,b,M) for b in range(M)}); R=[(s,t) for s in S for t in range(M)]
    idx={r:i for i,r in enumerate(R)}
    F={}
    F[('0',)]={i:1 for i in range(len(R))}
    for L in range(1,m+1):
        for (s,t) in R:
            key=(L,s%2**L,t%2**(L-1)); eps=-1 if (t>>(L-1))&1 else 1
            F.setdefault(key,{})[idx[(s,t)]]=eps
    keys=list(F)
    assert all(len(F[k])>0 for k in keys)
    bad=0
    for a,b in itertools.combinations(keys,2):
        fa,fb=F[a],F[b]
        if len(fa)>len(fb): fa,fb=fb,fa
        if sum(v*fb[i] for i,v in fa.items() if i in fb)!=0: bad+=1
    return len(keys),bad
for m in range(2,9):
    n,bad=run(m); f=(4**m+20)//6
    print("m",m,"functionals",n,"formula",f,"nonorthogonal pairs",bad,"OK" if (n==f and bad==0) else "FAIL")
