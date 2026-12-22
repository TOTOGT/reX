from fractions import Fraction as F
from collections import Counter
from math import comb

def orbit(x,k):
    b=0
    for _ in range(k):
        c=x%2
        b+=c
        x=((1+2*c)*x+c)//2
    return b,x

def rank(rows):
    basis={}
    for row in rows:
        while row:
            i=min(row)
            if i not in basis:
                basis[i]={j:v/row[i] for j,v in row.items()}
                break
            t=row[i]
            for j,v in basis[i].items():
                row[j]=row.get(j,0)-t*v
                if not row[j]:
                    del row[j]
    return len(basis)

for k in range(6):
    M=1<<(3**k-1).bit_length()
    pairs=[orbit(x,k) for x in range(2**k)]
    # Column permutation q -> canonical m-bit representative.
    d=rank({(h,orbit(x+(h<<k),k)[1]%M):F(1) for h in range(M)}
           for x in range(2**k))
    assert d==len(set(pairs)) and d*2**k>=3**k
    print('k, M, endpoints, rank',k,M,len(set(t for b,t in pairs)),d)

laws=[[F(1)]]
for a in range(1,5):
    M=3**a
    u=pow(2,-1,M)
    p=[F(0)]*M
    # Condition on the most recent B, followed by j A steps.
    L=2*3**(a-1)
    for x,w in enumerate(laws[-1]):
        z=(3*x+1)*u%M
        for j in range(L):
            p[z]+=w*F(2**(L-1-j),2**L-1)
            z=z*u%M
    q=[F(0)]*M
    for x,w in enumerate(p):
        q[x*u%M]+=w/2
        q[(3*x+1)*u%M]+=w/2
    assert q==p and sum(p)==1
    laws.append(p)
    count=strict=0
    for n in range(9):
        D=2**n
        tail=F(sum(comb(n,b) for b in range(a)),D)
        for N in range(-M//2,-M//2+M):
            hist=Counter()
            err=F(0)
            for x in range(N,N+D):
                b,t=orbit(x,n)
                hist[t%M]+=1
                if b<a:
                    err+=1-laws[a-b][x%3**(a-b)]
            tv=sum(abs(F(hist[z],D)-p[z]) for z in range(M))/2
            assert tv<=err/D<=tail
            strict+=err/D<tail
            count+=1
    print('a, windows, strict improvements',a,count,strict)
