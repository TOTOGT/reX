"""Which residues mod 2^m are missing from the z=3 image at the last-gap k (k from a12-three-zero note). Uses three_fast formulas (copied logic) returning the set."""
import sys; sys.path.insert(0,'../a12-three-zero')
def missing(k,m):
    M=1<<m; b=k-3; N=1<<k; i3=pow(3,-b,N); p3=[3**i for i in range(k+2)]; p2=[1<<i for i in range(k+2)]
    R=[p3[L]-p2[L] for L in range(k+2)]; B=p3[b]; mask=M-1; seen=bytearray(M)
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
                r=(-c*i3)&(N-1); seen[((B*r+c)>>k)&mask]=1
    return [x for x in range(M) if not seen[x]]
last={6:12,7:17,8:22,9:29,10:40,11:48,12:65,13:84}
for m,k in last.items():
    ms=missing(k,m); M=1<<m
    print(m,k,len(ms),ms[:6],"x mod 3^?:",[(x*3)%M for x in ms[:3]],"M-x:",[M-x for x in ms[:3]],flush=True)
