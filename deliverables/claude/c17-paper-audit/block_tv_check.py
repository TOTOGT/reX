# C17: independent recompute of chapter section 5 block claim (n=20,a=4), exact rationals for pi_a.
import numpy as np
from fractions import Fraction
import sympy as sp
a,n=4,20; N=3**a
# exact stationary law of chain x -> x*inv2 or (3x+1)*inv2 mod 3^a, prob 1/2 each
inv2=pow(2,-1,N)
Pm=sp.zeros(N,N)
for x in range(N):
    Pm[x,(x*inv2)%N]+=sp.Rational(1,2); Pm[x,((3*x+1)*inv2)%N]+=sp.Rational(1,2)
A=(Pm.T-sp.eye(N)).col_join(sp.ones(1,N)); b=sp.zeros(N,1).col_join(sp.Matrix([1]))
pi=A.gauss_jordan_solve(b)[0]
assert (Pm.T*pi-pi).is_zero_matrix and sum(pi)==1
pif=np.array([float(v) for v in pi])
x=np.arange(1,2**n+1,dtype=np.int64); y=x.copy()
for _ in range(n):
    y=np.where(y%2==1,(3*y+1)//2,y//2)
cnt=np.bincount(y%N,minlength=N); mu=cnt/2**n
tv=0.5*np.abs(mu-pif).sum()
bound=sum(__import__('math').comb(n,j) for j in range(a))
print("pi_4 max residue",int(np.argmax(pif)),"value",float(pif.max()))
print("block largest residue",int(np.argmax(mu)),"prob %.8f"%mu.max())
print("TV(block,pi_4)=%.8f"%tv,"bound %d/2^20=%.8f"%(bound,bound/2**n),"TV<=bound:",tv<=bound/2**n)
print("pi_4 zero on multiples of 3:",all(pif[i]==0 for i in range(0,N,3)))
