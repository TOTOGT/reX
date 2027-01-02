from fractions import Fraction as F
from collections import Counter
from math import comb
def law(a):
    M=3**a; h=pow(2,-1,M) if M>1 else 0
    mat=[[F(2*(i==j)) for j in range(M)]+[F(0)] for i in range(M)]
    for j in range(M):
        mat[h*j%M][j]-=1
        mat[h*(3*j+1)%M][j]-=1
    mat[-1]=[F(1)]* (M+1)
    for j in range(M):
        i=next(i for i in range(j,M) if mat[i][j])
        mat[j],mat[i]=mat[i],mat[j]
        v=mat[j][j];mat[j]=[x/v for x in mat[j]]
        for i in range(M):
            if i!=j and mat[i][j]:
                v=mat[i][j];mat[i]=[x-v*y for x,y in zip(mat[i],mat[j])]
    p=[r[-1] for r in mat]
    assert min(p)>=0 and sum(p)==1
    check=[F(0)]*M
    for j,v in enumerate(p):
        check[h*j%M]+=v/2;check[h*(3*j+1)%M]+=v/2
    assert check==p
    return p
def trajectory(x,n):
    b=0
    for _ in range(n):
        if x%2:b+=1;x=(3*x+1)//2
        else:x//=2
    return x,b
laws=[law(a) for a in range(5)]
for a,p in enumerate(laws):
    for b in range(a+1):
        D=3**(a-b)
        marginal=[sum(p[z::D]) for z in range(D)]
        assert marginal==laws[a-b]
    print("law",a,"support",sum(x>0 for x in p),"/",len(p),"max",max(p),"scaled",2**a*max(p),"max_at_minus_one",p[-1]==max(p))
total=strict=tight=0;best=None;strict_example=None
for a,p in enumerate(laws):
    M=3**a
    for n in range(8):
        W=2**n
        tail=F(sum(comb(n,j) for j in range(min(n+1,a))),W)
        for N in range(-12,13):
            observed=Counter();sharp=F(0)
            for x in range(N,N+W):
                y,b=trajectory(x,n);observed[y%M]+=1
                if b<a:sharp+=1-laws[a-b][x%(3**(a-b))]
            sharp/=W
            tv=sum(abs(F(observed[z],W)-p[z]) for z in range(M))/2
            assert tv<=sharp<=tail,(a,n,N,tv,sharp,tail)
            total+=1;strict+=sharp<tail;tight+=tv==sharp
            if tail and (best is None or (tail-sharp)/tail>best[0]):
                best=((tail-sharp)/tail,a,n,N,tv,sharp,tail)
            if tv==sharp<tail and a>0 and n>0 and strict_example is None:
                strict_example=(a,n,N,tv,sharp,tail)
print("windows",total,"strict improvement",strict,"tight",tight)
print("largest relative improvement",best)
print("tight and strict example",strict_example)
