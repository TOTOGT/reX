import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from sharp_strict_improvement import stat
from fractions import Fraction as F
prev=None
for a in range(1,6):
    pi=stat(a); M=3**a
    if prev:
        m=3**(a-1); v=[F(0)]*m
        for y in range(M): v[y%m]+=pi[y]
        print(a,"marginal consistent:",v==prev, "min",float(min(pi)),"max",float(max(pi)),"sum",sum(pi))
    prev=pi
