#!/usr/bin/env python3
"""Exact rational finite rank replay of realized vs full folded keys."""
from fractions import Fraction
def step(x):
    return ((3*x+1)//2,1) if x&1 else (x//2,0)
def key(k,r,m):
    b=0
    for _ in range(k):
        r,z=step(r);b+=z
    M=1<<m
    return pow(3,b,M),r%M
def row(a,t,M):
    result=[0]*(M*M)
    for h in range(M):result[h*M+(t+a*h)%M]=1
    return result
def rank(M):
    if not M:return 0
    A=[[Fraction(x) for x in r] for r in M]
    n=len(A);cols=len(A[0]);p=0
    for j in range(cols):
        i=next((i for i in range(p,n) if A[i][j]),None)
        if i is None:continue
        A[p],A[i]=A[i],A[p]
        v=A[p][j]
        for t in range(j,cols):A[p][t]/=v
        for i in range(p+1,n):
            v=A[i][j]
            if v:
                for t in range(j,cols):A[i][t]-=v*A[p][t]
        p+=1
        if p==n:break
    return p
if __name__=='__main__':
    for m,k in [(2,5),(3,7),(4,8)]:
        M=1<<m
        full={(a,t) for a in {pow(3,b,M) for b in range(M)} for t in range(M)}
        seen={key(k,r,m) for r in range(1<<k)}
        assert seen<=full and seen!=full
        a=rank([row(*z,M) for z in sorted(seen)])
        b=rank([row(*z,M) for z in sorted(full)])
        assert a==b
        print('m',m,'k',k,'realized',len(seen),'full',len(full),'rank',a,'missing',sorted(full-seen))
