#!/usr/bin/env python3
"""Independent exact cutMat/paper-fidelity replay; no Lean is invoked."""
from fractions import Fraction
from itertools import product

def T(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2

def itin(n,x):
    out=[]
    for _ in range(n):
        out.append(x%2)
        x=T(x)
    return tuple(out)

def Titer(n,x):
    for _ in range(n): x=T(x)
    return x

def words(n): return list(product((0,1),repeat=n))

def mat(k,m):
    R=[(r,p) for r in range(2**k) for p in words(k)]
    C=[(h,q) for h in range(2**m) for q in words(m)]
    A=[[int(itin(k+m,r+2**k*h)==p+q) for h,q in C] for r,p in R]
    return R,C,A

def rank(M):
    A=[[Fraction(x) for x in row] for row in M]
    if not A: return 0
    nr,nc=len(A),len(A[0]); i=0
    for j in range(nc):
        pivot=next((r for r in range(i,nr) if A[r][j]),None)
        if pivot is None: continue
        A[i],A[pivot]=A[pivot],A[i]
        scale=A[i][j]
        A[i]=[v/scale for v in A[i]]
        for r in range(i+1,nr):
            if A[r][j]:
                f=A[r][j]
                A[r]=[x-f*y for x,y in zip(A[r],A[i])]
        i+=1
        if i==nr: break
    return i

def folded(k,m):
    C=[(h,y) for h in range(2**m) for y in range(2**m)]
    keys=[];F=[]
    for r in range(2**k):
        t=Titer(k,r)
        b=sum(itin(k,r))
        keys.append((b,t))
        F.append([int((t+3**b*h)%(2**m)==y) for h,y in C])
    return keys,F

def verify(k,m):
    R,C,A=mat(k,m)
    inv={itin(m,y):y for y in range(2**m)}
    assert len(inv)==2**m
    keys,F=folded(k,m)
    for (r,p),row in zip(R,A):
        for j,(h,q) in enumerate(C):
            expected=(int((Titer(k,r)+3**sum(itin(k,r))*h)%(2**m)==inv[q])
                      if p==itin(k,r) else 0)
            assert row[j]==expected,(k,m,r,p,h,q)
    ra=rank(A);rf=rank(F)
    assert ra==rf,(k,m,ra,rf)
    return (k,m,ra,rf,len(set(keys)),sum(any(row) for row in A))

if __name__=="__main__":
    for k in range(6): print("k,m,cut_rank,folded_rank,keys,active=",verify(k,2))
    R,C,A=mat(1,2)
    print("rows:",R)
    print("columns:",C)
    for row in A: print("".join(map(str,row)))
    print("itinerary->residue:",{"".join(map(str,itin(2,y))):y for y in range(4)})
