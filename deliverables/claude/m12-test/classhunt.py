# m=12, k=1034: sampled coverage of key class c (b = c mod 1024). Random itineraries with b odd steps (b in {c, c+1024<=k}),
# keys y = T^k r mod 4096 computed exactly (big ints, odd count asserted). Reports distinct y found among 4096.
# Partial evidence only: random sampling cannot prove absence.
import random, sys
m=12;Q=1<<m;k=1034;M=1<<k
def key(odd_positions,b,inv):
    D=0
    for i,p in enumerate(odd_positions): D+=(3**(b-1-i))<<p
    r=(-D*inv)%M; x=r; o=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2; o+=1
        else: x>>=1
    assert o==b
    return x%Q
c=int(sys.argv[1]); N=int(sys.argv[2]); random.seed(c)
bs=[b for b in (c,c+1024) if b<=k]
invs={b:pow(pow(3,b,M),-1,M) for b in bs}
seen=set((v%Q) for v in range(1,3**c) if v%3) if c>0 else {0}   # below-only value set (claim, checked for c<=8)
bs=[c+1024]

t=0
while len(seen)<Q and t<N:
    t+=1
    b=c+1024
    pos=sorted(random.sample(range(k),b))
    seen.add(key(pos,b,invs[b]))
# c=0 also contains b=0 which gives key y=0 (r=0)
if c==0: seen.add(0)
print("missing:",sorted(set(range(Q))-seen))
print("class %d (b in %s): %d of %d keys found with %d samples; mod-3 multiples among found: %d"%(c,bs,len(seen),Q,N,sum(1 for y in seen if y%3==0)))
