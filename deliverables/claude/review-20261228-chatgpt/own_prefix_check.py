# independent: class is "F" if a huge lift never drops within k steps; compare with brute small x
def nd(x,k):
    y=x
    for _ in range(k):
        y=(3*y+1)//2 if y&1 else y//2
        if y<x: return False
    return True
K=20; BIG=3**40*2**K   # lift multiple
Fcls={}
for k in (1,2,5,10,15,20):
    q=1<<k
    f=sum(nd(BIG*1+r if r else BIG+q, k) for r in range(q)) # x ≡ r mod 2^k? BIG multiple of q
    print(k,f)
# exceptions among small x for k=20
q=1<<K
ex=[x for x in range(1,1<<21) if nd(x,K) and not nd(BIG+x,K)]
print("exceptions x<2^21 at k=20:",ex)
