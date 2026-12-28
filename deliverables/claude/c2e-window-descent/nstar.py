# N*(L): every x >= N*(L) satisfies (x_L < x <=> 3^b < 2^L). Exact: N*(L)=max_b floor(Dmax/g)+1 over b with g>0.
from fractions import Fraction
for L in list(range(2,31))+[40,60,100]:
    best=(0,0)
    for b in range(1,L+1):
        g=2**L-3**b
        if g<=0: continue
        t=(2**(L-b)*(3**b-2**b))//g+1
        if t>best[0]: best=(t,b)
    print(L,"N*=",best[0],"at b=",best[1],"N*/2^L=%.4f"%(best[0]/2**L))
