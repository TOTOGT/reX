"""Multiplicity histogram of the z=3 endpoint map (zero sets -> endpoint mod 2^m) vs a Poisson model, at and around the last gap."""
import math, collections, sys
def counts(k,m):
    M=1<<m; b=k-3; N=1<<k; i3=pow(3,-b,N); p3=[3**i for i in range(k+2)]; p2=[1<<i for i in range(k+2)]
    R=[p3[L]-p2[L] for L in range(k+2)]; B=p3[b]; mask=M-1; cnt=[0]*M
    for z1 in range(k):
        for z2 in range(z1+1,k):
            for z3 in range(z2+1,k):
                L1=z1; L2=z2-z1-1; L3=z3-z2-1; L4=k-1-z3; c=0; u=L4
                if L4>0: c+=p2[z3+1]*R[L4]
                if L3>0: c+=p3[u]*p2[z2+1]*R[L3]
                u+=L3
                if L2>0: c+=p3[u]*p2[z1+1]*R[L2]
                u+=L2
                if L1>0: c+=p3[u]*R[L1]
                r=(-c*i3)&(N-1); cnt[((B*r+c)>>k)&mask]+=1
    return cnt
for m,k in [(13,84),(14,101),(15,137)]:
    c=counts(k,m); M=1<<m; n=sum(c); lam=n/M; mean=lam; var=sum((x-mean)**2 for x in c)/M
    h=collections.Counter(c)
    print("m=%d k=%d triples=%d lambda=%.2f var/mean=%.2f min=%d max=%d  #zero=%d  Poisson expected #zero=%.4f"%(m,k,n,lam,var/mean,min(c),max(c),h[0],M*math.exp(-lam)),flush=True)
