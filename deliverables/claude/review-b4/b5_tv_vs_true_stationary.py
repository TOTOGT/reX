# claude, 26 Dec 2026. Correction of the baseline in orbit-counterexamples (which wrongly said A,B bijective, uniform law).
# Compare the empirical residue law of the orbit of x (T = x/2 or (3x+1)/2 by parity) mod 3^a with the TRUE stationary law pi_a
# of the fair chain (exact, by Gaussian elimination in b4_stationary_gauss.py). Exact fractions for the x=1 cycle.
import sys; sys.argv=['x','0']
exec(open('b4_stationary_gauss.py').read().split('for a in range(1')[0])
from fractions import Fraction
def tv(p,q): return sum(abs(a-b) for a,b in zip(p,q))/2
print("x=1 cycle 1,2,1,2,... (limiting empirical law uniform on residues of 1 and 2) vs pi_a:")
for a in range(1,6):
    M=3**a; pi=solve(a); emp=[Fraction(0)]*M; emp[1%M]+=Fraction(1,2); emp[2%M]+=Fraction(1,2)
    uni=[Fraction(1,M)]*M
    print(f" a={a} TV(cycle,pi_a)={tv(emp,pi)} ={float(tv(emp,pi)):.6f}   [TV(cycle,uniform)={float(tv(emp,uni)):.6f}]")
# finite search: x<2^16, L=128 orbit prefix residues mod 3 vs pi_1=(0,1/3,2/3)
import itertools
pi1=[0,1/3,2/3]; cnt01=cnt02=cnt03=0; mx=(0,0); N=1<<16; L=128
for x in range(1,N):
    c=[0,0,0]; y=x
    for _ in range(L):
        c[y%3]+=1; y=(3*y+1)//2 if y&1 else y//2
    d=sum(abs(c[i]/L-pi1[i]) for i in range(3))/2
    cnt01+=d>0.1; cnt02+=d>0.2; 
    if d>mx[0]: mx=(d,x)
print(f"x<2^16, L=128, residues mod 3 of orbit vs pi_1: TV>0.1 for {cnt01} of {N-1}; TV>0.2 for {cnt02}; max {mx[0]:.4f} at x={mx[1]}")
