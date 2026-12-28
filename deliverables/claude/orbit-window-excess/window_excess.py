#!/usr/bin/env python3
"""Exact: for the shortcut map T (x/2 even, (3x+1)/2 odd) on positive integers, windows x_0..x_{L-1} starting at x.
For every bit length n<=22 and every x with that bit length, track o_L(x) = # odd steps among the first L steps for L<=LMAX.
Report E(n) = max_x max_L (o_L(x) - L/2) and the argmax, plus E(n)/n.  Pure integer arithmetic (numpy int64, values < 2^62 checked).
Purpose (B5/B8 counterexample-first): test whether excess over L/2 is bounded by c*n for a small constant c on the start window.
No inference about all orbits is claimed; this is a finite table."""
import numpy as np, sys
NMIN=int(sys.argv[2]) if len(sys.argv)>2 else 2
NMAX=int(sys.argv[1]) if len(sys.argv)>1 else 22
LMAX=1500  # >= max shortcut time-to-1 for x<2^25 (936 for x<2^22); after reaching 1 the excess is constant
out=[]
for n in range(NMIN,NMAX+1):
    x=np.arange(1<<(n-1),1<<n,dtype=np.int64)
    cur=x.copy(); odd=np.zeros_like(x); best=np.full_like(x,-10**9); bestL=np.zeros_like(x)
    alive=np.ones_like(x,dtype=bool)
    for L in range(1,LMAX+1):
        o=(cur&1)==1
        odd+=o
        ex2=2*odd-L          # twice the excess
        upd=ex2>best
        best=np.where(upd,ex2,best); bestL=np.where(upd,L,bestL)
        cur=np.where(o,(3*cur+1)//2,cur//2)
        assert cur.max()<(1<<62)
    i=int(np.argmax(best))
    out.append((n,int(x[i]),int(bestL[i]),best[i]/2.0,best[i]/2.0/n))
    print("n=%2d  argmax x=%8d  L=%3d  max excess=%6.1f  excess/n=%.3f"%(n,x[i],bestL[i],best[i]/2.0,best[i]/2.0/n),flush=True)
