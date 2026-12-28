# For each a<=A and each prime p!=3, p<2e6, dividing C_a: count units z with p | I_a(z). G2 (p!=3) can fail only if count = all.
# Only primes below the trial bound are examined; larger prime factors of C_a are NOT covered.
import sys
from c12 import levels
from sympy import primerange
A=int(sys.argv[1]); I=levels(A); B=2*10**6
for a in range(2,A+1):
    N=2*3**(a-1); 
    for p in primerange(5,B):
        if p%3!=1: continue
        # p | C_a iff ord_p(2) | N, not | N/3
        if pow(2,N,p)==1 and pow(2,N//3,p)!=1:
            z=sum(1 for v in I[a].values() if v%p==0)
            print("a=%d p=%d zeros=%d/%d"%(a,p,z,len(I[a])))
