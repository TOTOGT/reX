# Own code: endpoint of itinerary with given zero positions via run decomposition; direct-iteration verification.
import random,sys
def endpoint(k,zs):
    # D = sum over runs of ones (top-down) 3^{c0} 2^{lo} (3^L-2^L), c0 = ones above the run
    zs=sorted(zs); D=0; c=0; hi=k-1
    for z in reversed(zs):
        lo=z+1; L=hi-lo+1
        if L>0: D+=3**c*(1<<lo)*(3**L-2**L); c+=L
        hi=z-1
    L=hi+1
    if L>0: D+=3**c*1*(3**L-2**L); c+=L
    b=c; K=1<<k; r=(-D*pow(3**b,-1,K))%K; num=3**b*r+D
    assert num%K==0; return num>>k,r,b
def verify(r,k,b,t):
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1;x=(3*x+1)//2
        else: x//=2
    return c==b and x==t and 0<=r<(1<<k)
