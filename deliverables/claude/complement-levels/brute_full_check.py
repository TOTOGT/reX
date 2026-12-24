# Direct brute force of Full(k,m): keys (odd count mod 2^(m-2), T^k(s) mod 2^m) over all 0<=s<2^k.
import sys
def keys(k,m):
    d=1<<(m-2); M=1<<m; seen=set()
    for s in range(1<<k):
        x=s; o=0
        for _ in range(k):
            if x&1: x=(3*x+1)>>1; o+=1
            else: x>>=1
        seen.add((o%d, x%M))
    return seen
for m,k in [(4,8),(4,9),(5,12),(5,13),(6,21),(6,22)]:
    d=1<<(m-2); M=1<<m
    S=keys(k,m); miss=[(b,w) for b in range(d) for w in range(M) if (b,w) not in S]
    c=1
    while 3**c<2*M: c+=1
    print("m",m,"k",k,"(d+c=%d)"%(d+c),"Full:",len(miss)==0,"unattained keys:",len(miss),"with beta=c-1=%d:"%(c-1),[w for b,w in miss if b==c-1][:8],flush=True)
