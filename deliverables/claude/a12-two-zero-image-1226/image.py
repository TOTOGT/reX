# A12: exact image of exactly-two-zero itineraries, endpoint mod 2^m, at k = k*(m)=d+c+1 and neighbours. Own code.
# Formula from c1b-two-zero (hand geometric sums), verified here against direct iteration for small k before use.
import math, collections, random
def D(k,z1,z2):
    return (3**(k-2-z1)*(3**z1-2**z1) + 2**(z1+1)*3**(k-1-z2)*(3**(z2-z1-1)-2**(z2-z1-1)) + 2**(z2+1)*(3**(k-z2-1)-2**(k-z2-1)))
def endpoint(k,z1,z2):
    b=k-2; return (D(k,z1,z2)*pow(2,-k,3**b))%3**b
def direct(k,z1,z2):
    # build r with zeros exactly at z1,z2 by weight sum then iterate T (odd: (3x+1)/2, even: x/2)
    b=k-2; zeros={z1,z2}
    # weights: odd step at i has weight 3^(#odd after i) 2^i
    r=0; cnt=0
    for i in range(k-1,-1,-1):
        if i not in zeros: r+=3**cnt*2**i; cnt+=1
    # r solves: itinerary of r = odd at non-zeros? use 2^k T^k r = 3^b r + D with r=-D 3^-b mod 2^k
    Dv=D(k,z1,z2); r=(-Dv*pow(3,-b,2**k))%2**k
    x=r
    for i in range(k):
        assert (x&1)==(0 if i in zeros else 1), "itinerary mismatch"
        x=(3*x+1)//2 if x&1 else x//2
    return x
for k in range(3,13):
    for z1 in range(k):
        for z2 in range(z1+1,k):
            assert direct(k,z1,z2)==endpoint(k,z1,z2),(k,z1,z2)
print("formula verified vs direct iteration, k=3..12, all pairs")
def kstar(m):
    M=2**m; d=M//4; c=0
    while 3**c<2*M: c+=1
    return d+c+1
for m in range(6,11):
    M=2**m; k0=kstar(m)
    for k in (k0-1,k0,k0+2):
        cnt=collections.Counter()
        for z1 in range(k):
            for z2 in range(z1+1,k): cnt[endpoint(k,z1,z2)%M]+=1
        P=k*(k-1)//2; cov=len(cnt); exp=M*(1-math.exp(-P/M))
        mult=collections.Counter(cnt.values())
        miss=[r for r in range(M) if r not in cnt]
        # residue classes mod 3 and parity of missing
        print("m=%d k=%d%s pairs=%d covered=%d/%d (random model %.1f) missing=%d maxmult=%d; missing mod 2: %s"%(m,k,"=k*" if k==k0 else "",P,cov,M,exp,len(miss),max(cnt.values()),collections.Counter(r%2 for r in miss)),flush=True)
