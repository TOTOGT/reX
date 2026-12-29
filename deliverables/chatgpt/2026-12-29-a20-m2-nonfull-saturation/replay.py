#!/usr/bin/env python3
"""A20 m=2 exact saturation without fullness; no Lean execution."""
from fractions import Fraction
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def key(k,r):
    b=0
    for _ in range(k):
        b+=r%2
        r=T(r)
    return (pow(3,b,4),r%4)
def row(a,t):
    return [int((t+a*h)%4==y) for h in range(4) for y in range(4)]
def rank(M):
    A=[[Fraction(x) for x in rr] for rr in M]
    if not A:return 0
    n=len(A);i=0
    for c in range(len(A[0])):
        p=next((j for j in range(i,n) if A[j][c]),None)
        if p is None:continue
        A[i],A[p]=A[p],A[i]
        d=A[i][c];A[i]=[v/d for v in A[i]]
        for j in range(i+1,n):
            if A[j][c]:
                f=A[j][c];A[j]=[x-f*y for x,y in zip(A[j],A[i])]
        i+=1
        if i==n:break
    return i
def det(M):
    A=[[Fraction(x) for x in rr] for rr in M]
    d=Fraction(1);n=len(A)
    for i in range(n):
        p=next((j for j in range(i,n) if A[j][i]),None)
        if p is None:return Fraction(0)
        if p!=i:A[i],A[p]=A[p],A[i];d=-d
        q=A[i][i];d*=q
        for j in range(i+1,n):
            t=A[j][i]/q
            for c in range(i,n):A[j][c]-=t*A[i][c]
    return d
if __name__=="__main__":
    full={(a,t) for a in (1,3) for t in range(4)}
    for k in range(7):
        seen={key(k,r) for r in range(2**k)}
        print("k",k,"rank",rank([row(*z) for z in sorted(seen)]),
              "seen",len(seen),"missing",sorted(full-seen))
    seen={key(5,r) for r in range(32)}
    assert full-seen=={(3,3)}
    assert all(row(3,3)[i]==row(1,1)[i]+row(1,3)[i]-row(3,1)[i]
               for i in range(16))
    independent=[(1,0),(1,1),(1,2),(1,3),(3,0),(3,1)]
    columns=[0,1,2,3,4,5]
    minor=[[row(*z)[j] for j in columns] for z in independent]
    assert det(minor)==1
    assert rank([row(*z) for z in seen])==6
    assert rank([row(*z) for z in full])==6
    print("relation: 16/16; minor determinant: +1; non-full saturation: PASS")
