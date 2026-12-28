#!/usr/bin/env python3
"""A12 extension: for m and each k in [lo,hi), is the exactly-two-zero endpoint image mod 2^m all of Z/2^m?
Endpoint formula and its derivation: a12-two-zero-image-1226/image.py (verified there vs direct iteration, k=3..12; re-verified below for k<=9).
Usage: lastgap.py m lo hi"""
import sys
def D(k,z1,z2):
    return (3**(k-2-z1)*(3**z1-2**z1) + 2**(z1+1)*3**(k-1-z2)*(3**(z2-z1-1)-2**(z2-z1-1)) + 2**(z2+1)*(3**(k-z2-1)-2**(k-z2-1)))
def endpoint(k,z1,z2):
    b=k-2; return (D(k,z1,z2)*pow(2,-k,3**b))%3**b
def image_missing(k,m):
    M=1<<m; b=k-2; N=3**b; inv=pow(2,-k,N)
    p3=[3**i for i in range(k+1)]; p2=[1<<i for i in range(k+1)]
    T=[p3[i]-p2[i] for i in range(k+1)]
    seen=bytearray(M); cnt=0
    for z1 in range(k):
        A=p3[k-2-z1]*T[z1]
        for z2 in range(z1+1,k):
            Dv=A+p2[z1+1]*p3[k-1-z2]*T[z2-z1-1]+p2[z2+1]*T[k-z2-1]
            r=((Dv*inv)%N)&(M-1)
            if not seen[r]: seen[r]=1; cnt+=1
    return M-cnt
if __name__=="__main__":
    m,lo,hi=map(int,sys.argv[1:4])
    # self-check of the fast loop against the plain formula, small k
    for k in range(4,10):
        M=1<<m; s=set(endpoint(k,a,b)%M for a in range(k) for b in range(a+1,k)); assert M-len(s)==image_missing(k,m),k
    print("self-check ok",flush=True)
    for k in range(lo,hi):
        print("m=%d k=%d missing=%d"%(m,k,image_missing(k,m)),flush=True)
