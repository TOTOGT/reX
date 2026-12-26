"""Independent check of a(c) for c<=8 by brute force: simulate T^a r directly for every r<2^a (no DP), count odd steps, collect endpoints t in V_c."""
import numpy as np
def check(c,a):
    r=np.arange(2**a,dtype=np.int64); x=r.copy(); o=np.zeros_like(r)
    for _ in range(a):
        od=(x&1)==1; o+=od; x=np.where(od,(3*x+1)//2,x//2)
    s=x[(o==c)&(x>=1)&(x<3**c)&(x%3!=0)]
    return len(np.unique(s))==2*3**(c-1)
for c,a in [(1,2),(2,6),(3,9),(4,11),(5,14),(6,16),(7,18),(8,20)]:
    print(c,"a(c)=",a,"Att a:",check(c,a),"Att a-1:",check(c,a-1) if a>1 else None)
