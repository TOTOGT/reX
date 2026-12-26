from fractions import Fraction as F
from math import comb
import sys
def stat(a):
    M=3**a; h=pow(2,-1,M)
    # P(y->h y)=P(y->h(3y+1))=1/2 ; solve pi P = pi
    rows=[[F(0)]*M for _ in range(M)]  # equations: for each z: sum_y pi_y P(y,z) - pi_z =0
    for y in range(M):
        for z in ((h*y)%M,(h*(3*y+1))%M):
            rows[z][y]+=F(1,2)
    for z in range(M): rows[z][z]-=1
    rows[0]=[F(1)]*M+[]  # replace one eq with normalization
    rhs=[F(0)]*M; rhs[0]=F(1)
    # gauss
    A=[r+[rhs[i]] for i,r in enumerate(rows)]
    for c in range(M):
        p=next(i for i in range(c,M) if A[i][c]!=0)
        A[c],A[p]=A[p],A[c]
        inv=1/A[c][c]; A[c]=[v*inv for v in A[c]]
        for i in range(M):
            if i!=c and A[i][c]!=0:
                f=A[i][c]; A[i]=[u-f*v for u,v in zip(A[i],A[c])]
    return [A[i][M] for i in range(M)]
def run(a,n,Ns):
    M=3**a; pi=stat(a)
    assert all(p>=0 for p in pi)
    marg={}
    for k in range(a+1):
        m=3**(a-k); v=[F(0)]*m
        for y in range(M): v[y%m]+=pi[y]
        marg[k]=v
    res=[]
    for N in Ns:
        s=F(0)
        for x in range(N,N+2**n):
            b=0;t=x
            for _ in range(n):
                if t&1: t=(3*t+1)//2;b+=1
                else: t//=2
            if b>=a: continue
            m=3**(a-b); s+=1-marg[b][x%m]
        res.append(s/2**n)
    tail=F(sum(comb(n,j) for j in range(a)),2**n)
    return pi,res,tail
if __name__=="__main__":
    for a in range(1,5):
        for n in range(0,11):
            pi,res,tail=run(a,n,[0,1,5,17,100])
            print(a,n,"sharp",[round(float(r),4) for r in res],"tail",round(float(tail),4),"ratio_max",round(float(max(res)/tail),4) if tail else None, "viol" if max(res)>tail else "")
