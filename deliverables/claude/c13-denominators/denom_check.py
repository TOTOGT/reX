# C13: exact stationary law pi_a (chain x->x/2, (3x+1)/2 mod 3^a, prob 1/2 each); common denominator vs D_a=2^(2*3^(a-1))-1.
import sympy as sp
from math import gcd
from functools import reduce
for a in range(1,6):
    N=3**a; inv2=pow(2,-1,N)
    P=sp.zeros(N,N)
    for x in range(N):
        P[x,(x*inv2)%N]+=sp.Rational(1,2); P[x,((3*x+1)*inv2)%N]+=sp.Rational(1,2)
    A=(P.T-sp.eye(N)).col_join(sp.ones(1,N)); b=sp.zeros(N,1).col_join(sp.Matrix([1]))
    pi=A.gauss_jordan_solve(b)[0]
    dens=[sp.Rational(v).q for v in pi]
    lcm=reduce(lambda u,v:u*v//gcd(u,v),dens,1)
    D=2**(2*3**(a-1))-1
    f=sp.factorint(lcm)
    print(f"a={a}: lcm of reduced denominators = {lcm if lcm<10**30 else '~10^%d'%len(str(lcm))}; D_a=2^{2*3**(a-1)}-1; lcm | D_a: {D%lcm==0}; D_a/lcm = {D//lcm if D%lcm==0 else None}; v_3(lcm)={f.get(3,0)}; v_3(D_a)={sp.multiplicity(3,D)}; distinct primes in lcm {len(f)}; support size {sum(1 for v in pi if v!=0)}",flush=True)
