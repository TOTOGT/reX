#!/usr/bin/env python3
"""Fast exact z=3 image mod 2^m. c = sum over maximal odd runs [a,b] of 3^u 2^a (3^L-2^L), L=b-a+1, u = number of odd positions after b
(derivation: sum_{i=a}^b 2^i 3^(u+b-i) = 3^u 2^a (3^L-2^L)). r=(-c 3^-b) mod 2^k, endpoint=(3^b r + c)>>k.  Self-check vs three_zero.endpoint (all triples k<=14).
Usage: three_fast.py m lo hi"""
import sys, itertools
from three_zero import endpoint
def image_missing(k,m):
    M=1<<m; b=k-3; N=1<<k; i3=pow(3,-b,N); p3=[3**i for i in range(k+2)]; p2=[1<<i for i in range(k+2)]
    R=[p3[L]-p2[L] for L in range(k+2)]; B=p3[b]; mask=M-1
    seen=bytearray(M); cnt=0
    for z1 in range(k):
        # run 0..z1-1 : a=0, L=z1, u=b-z1
        c1=p3[b-z1]*R[z1] if z1>0 else 0
        for z2 in range(z1+1,k):
            L=z2-z1-1; c2=c1
            n_after_z2=k-1-z2  # odd positions after z2 = all positions > z2 minus zero z3 (if z3>z2 always)
            # odd count after run1 (positions z1+1..z2-1) = L + (k-1-z2) - 1 ... computed per z3 below
            for z3 in range(z2+1,k):
                L1=z1; L2=z2-z1-1; L3=z3-z2-1; L4=k-1-z3
                c=0
                u=L4
                if L4>0: c+=p2[z3+1]*R[L4]
                u=L4
                if L3>0: c+=p3[u]*p2[z2+1]*R[L3]
                u+=L3
                if L2>0: c+=p3[u]*p2[z1+1]*R[L2]
                u+=L2
                if L1>0: c+=p3[u]*R[L1]
                r=(-c*i3)&(N-1)
                x=((B*r+c)>>k)&mask
                if not seen[x]: seen[x]=1; cnt+=1
    return M-cnt
def selfcheck():
    for k in range(4,15):
        for m in (5,8):
            M=1<<m; s={endpoint(k,zs)[0]%M for zs in itertools.combinations(range(k),3)}
            assert M-len(s)==image_missing(k,m),(k,m)
if __name__=="__main__":
    selfcheck(); print("selfcheck ok",flush=True)
    m,lo,hi=map(int,sys.argv[1:4])
    for k in range(lo,hi): print("m=%d k=%d missing3=%d"%(m,k,image_missing(k,m)),flush=True)
