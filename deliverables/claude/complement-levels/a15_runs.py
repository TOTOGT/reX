# A15: structure of Mis \ E1 along the arithmetic progression Mis = {3k : P-M <= 3k < M} (+ {0} when P<=M handled by set).
# E1 from the validated window formula (window_formula.E1_window). Reports, for each level m, whether it is a complement level (L<=n),
# the uncovered count, the longest run of consecutive Mis elements all uncovered, number of uncovered adjacent pairs, and
# the largest/smallest uncovered element. Exact integers; no sampling.
import sys, math
from window_formula import E1_window
def level(m):
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    n=d+c; P=3**(c-1)
    hit=bytearray(M)
    for v in range(1,P):
        if v%3: hit[v%M]=1
    mis=[r for r in range(M) if not hit[r]]
    E=E1_window(m,n)
    unc=[w for w in mis if w not in E]
    uncs=set(unc)
    # runs along Mis order
    best=cur=0; pairs=0; prev=False
    for w in mis:
        u=w in uncs
        cur=cur+1 if u else 0
        best=max(best,cur)
        if u and prev: pairs+=1
        prev=u
    return dict(m=m,L=len(mis),n=n,complement=len(mis)<=n,E1=len(E),uncovered=len(unc),longest_unc_run=best,adjacent_unc_pairs=pairs,
                min_unc=unc[0] if unc else None,max_unc=unc[-1] if unc else None,max_mis=mis[-1] if mis else None)
if __name__=="__main__":
    for m in range(int(sys.argv[1]),int(sys.argv[2])+1):
        print(level(m),flush=True)
