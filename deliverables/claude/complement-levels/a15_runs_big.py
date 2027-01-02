# A15 run statistic for larger m using the incremental window formula (onezero_window_big.level) and numpy.
import sys, numpy as np
import onezero_window_big as ob
def runs(m):
    r=ob.level(m)
    seen=np.load('/tmp/claude-0/seen_m%d.npy'%m)
    M=1<<m; c=r['c']; P=3**(c-1)
    v=np.arange(1,P,dtype=np.int64); v=v[v%3!=0]
    hit=np.zeros(M,dtype=bool); hit[v%M]=True
    mis=np.nonzero(~hit)[0]
    u=~seen[mis]
    pairs=int((u[1:]&u[:-1]).sum())
    best=cur=0
    for x in u.tolist():
        cur=cur+1 if x else 0
        if cur>best: best=cur
    return dict(m=m,L=int(len(mis)),n=r['n'],complement=r['L']<=r['n'],uncovered=int(u.sum()),longest_unc_run=best,adjacent_unc_pairs=pairs,max_mis_uncovered=bool(u[-1]),sec=r['sec'])
if __name__=="__main__":
    for m in map(int,sys.argv[1:]): print(runs(m),flush=True)
