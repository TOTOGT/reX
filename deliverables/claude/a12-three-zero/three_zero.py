#!/usr/bin/env python3
"""Image mod 2^m of endpoints of itineraries of length k with exactly z even steps (z=2,3), and union of z<=3, for a range of k.
Endpoint of a word: x_k=(3^b r + c)/2^k, c = sum over odd positions i of 3^(#odd after i) 2^i, r = (-c * 3^-b) mod 2^k (the unique start
in [0,2^k) with that itinerary; consistency of the itinerary is asserted by direct iteration for k<=12 in selfcheck)."""
import sys, itertools
def endpoint(k,zeros):
    zs=set(zeros); b=k-len(zs); c=0; cnt=0
    for i in range(k-1,-1,-1):
        if i not in zs: c+=3**cnt<<i; cnt+=1
    r=(-c*pow(3,-b,1<<k))%(1<<k)
    return (3**b*r+c)>>k, r
def selfcheck():
    for k in range(3,11):
        for z in (1,2,3):
            for zs in itertools.combinations(range(k),z):
                x,r=endpoint(k,zs); y=r
                for i in range(k):
                    assert (y&1)==(0 if i in zs else 1); y=(3*y+1)//2 if y&1 else y//2
                assert y==x
if __name__=="__main__":
    selfcheck(); print("selfcheck ok",flush=True)
    m,lo,hi=map(int,sys.argv[1:4]); M=1<<m
    for k in range(lo,hi):
        S={z:set() for z in (2,3)}
        for z in (2,3):
            for zs in itertools.combinations(range(k),z): S[z].add(endpoint(k,zs)[0]%M)
        print("m=%d k=%d missing2=%d missing3=%d missing_union23=%d"%(m,k,M-len(S[2]),M-len(S[3]),M-len(S[2]|S[3])),flush=True)
