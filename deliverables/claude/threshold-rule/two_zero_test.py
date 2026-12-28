# Does class b=c-1 cover Z_M at k=d+c+1 (odd counts b and d+b; the latter has exactly two zeros)?
# Own derivation: endpoint v=(3^B r + D)/2^k, D=sum over odd steps j of 3^(odd steps after j) 2^j, r=-D*3^-B mod 2^k.
# Uncovered>0 here proves k*(m) > d+c+1 (class c-1 alone cannot be complete); uncovered=0 proves nothing about full coverage.
import sys
def run(m):
    M=2**m; d=2**(m-2); c=1
    while 3**c<2*M: c+=1
    b=c-1; k=d+c+1; bp=d+b
    assert k-bp==2
    low={v%M for v in range(1,3**b) if v%3}
    P=3**bp; K=1<<k; inv=pow(P,-1,K)
    p3=[1]*(k+1); p2=[1]*(k+1)
    for i in range(1,k+1): p3[i]=p3[i-1]*3; p2[i]=p2[i-1]*2
    # prefix W[j]=sum_{i<j} 3^(k-1-i)*2^i ; zero at z removes term and rescales later/earlier terms by 1/3 per zero after.
    # Work with integers: multiply by 9 to avoid fractions: D9 = sum_i 3^(e_i)*2^i*9 where e_i=(k-1-i)-zeros_after(i) ; e_i>=0 always
    W=[0]*(k+1)
    for i in range(k): W[i+1]=W[i]+p3[k-1-i]*p2[i]   # all-ones weights
    img=set(); mask=K-1
    # S(a,b)=sum_{a<=i<b} 3^(k-1-i)2^i = W[b]-W[a]
    for z1 in range(k):
        for z2 in range(z1+1,k):
            # i<z1: weight/9 ; z1<i<z2: /3 ; i>z2: /1
            D=(W[z1]-W[0])//9 if False else None
            A=W[z1]; Bm=W[z2]-W[z1+1]; C=W[k]-W[z2+1]
            # exact division: terms i<z1 have 3^(k-1-i) with k-1-i>=k-z1>=2 since z1<=k-2 when z2>z1
            assert A%9==0 and Bm%3==0
            D=A//9+Bm//3+C
            r=(-D*inv)&mask
            img.add(((P*r+D)>>k)%M)
    miss=M-len(low|img)
    return m,c,b,k,len(low),len(img),miss
for m in map(int,sys.argv[1:]):
    print("m=%d c=%d b=%d k=d+c+1=%d |V_b mod M|=%d two-zero image=%d uncovered=%d"%run(m),flush=True)
