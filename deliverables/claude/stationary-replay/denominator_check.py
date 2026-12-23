import sys
from math import gcd
from stationary_replay import gauss_stationary
def v3(n):
    k=0
    while n%3==0: n//=3; k+=1
    return k
for a in range(1,int(sys.argv[1])+1):
    pi=gauss_stationary(a); den=1
    for v in pi: den=den*v.denominator//gcd(den,v.denominator)
    F=(1<<(2*3**(a-1)))-1
    print(f"a={a} divides_2^(2*3^(a-1))-1={F%den==0} v3(D)={v3(den)} (claim {a}) D==F={den==F} v3(F)={v3(F)}")
