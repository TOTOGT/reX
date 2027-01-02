# Exact one-zero endpoint residues at depth n=d+c, gmpy2, streaming. Prints per level:
# L (missed residues of V mod M), whether L>n (counting level), |E1|, #uncovered of Mis, whether w0 in E1.
import sys, gmpy2
from gmpy2 import mpz
def level(m):
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    n=d+c; o=n-1; P=3**(c-1)
    # Mis: residues not hit by V={1<=v<P,3∤v}
    hit=bytearray(M)
    for v in range(1,P):
        if v%3: hit[v%M]=1
    mis=[r for r in range(M) if not hit[r]]
    mask=(mpz(1)<<n)-1
    inv3o=gmpy2.powmod(3,-o,mpz(1)<<n) if False else gmpy2.invert(mpz(3)**o,mpz(1)<<n)
    Atot=mpz(3)**n-(mpz(1)<<n)
    a=mpz(3)**(n-1); A=mpz(0)   # A = sum_{i<j} a_i
    P3o=mpz(3)**o
    E={}
    for j in range(n):
        cj=A//3 + (Atot-A-a)
        s=(-cj*inv3o)&mask
        x=(P3o*s+cj)>>n
        E.setdefault(int(x&(M-1)),[]).append(j)
        A+=a; a=(a*2)//3 if j<n-1 else 0
    w0=3*((M-1)//3)
    unc=sum(1 for r in mis if r not in E)
    return dict(m=m,c=c,n=n,L=len(mis),counting=len(mis)>n,E1=len(E),uncovered=unc,w0=w0,w0_in_E1=w0 in E,first_unc=next((r for r in mis if r not in E),None))
if __name__=="__main__":
    for m in range(int(sys.argv[1]),int(sys.argv[2])+1):
        print(level(m),flush=True)
