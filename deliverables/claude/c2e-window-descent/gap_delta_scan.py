#!/usr/bin/env python3
"""Gap inequality 2^b(2^L-3^b) > 3^b-2^b, L=ceil(b log2 3). Equivalent for b>=2 to 2^(delta)-1 > (1-(2/3)^b)/2^b with delta=L-b*log2(3)>0.
Sufficient: delta > 2^(1-b). Fixed point with 900-bit log2(3) (error < b*2^-900): scan b in [200,N], report min delta*2^k and check delta > 2^(1-b)
(trivial once delta > 2^-190; reported as margin). b<200 is covered by exact big-integer check (gap_check.py, b<=20000)."""
import sys
from mpmath import mp, log
mp.prec=1000; N=int(sys.argv[1]); P=900
C=int(log(3,2)*2**P)  # floor(log2 3 * 2^P)
mind=None; arg=None
for b in range(200,N+1):
    f=(b*C)&((1<<P)-1)      # frac(b log2 3)*2^P (error <= b)
    d=(1<<P)-f              # delta*2^P, L=ceil
    if mind is None or d<mind: mind=d; arg=b
import math
print("N",N,"min delta*2^P at b=",arg,"log2(delta)=",math.log2(mind)-P,"; required: delta>2^(1-b) i.e. log2 delta >",1-arg)
