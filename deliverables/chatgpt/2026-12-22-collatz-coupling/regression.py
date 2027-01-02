#!/usr/bin/env python3
"""Exact finite coupling regression (not proof or Lean verification)."""
from collections import Counter
from math import comb
from itertools import product
def step(x): return x//2 if x%2==0 else (3*x+1)//2
def check():
    cases=0
    for a in range(1,5):
        m=3**a; h=pow(2,-1,m)
        for n in range(9):
            for start in (-7,0,19):
                words=set()
                for x in range(start,start+2**n):
                    z=x; w=[]
                    for _ in range(n): w.append(z%2); z=step(z)
                    words.add(tuple(w))
                    if sum(w)>=a:
                        for y in range(m):
                            for b in w: y=(h*(3*y+1) if b else h*y)%m
                            assert y==z%m
                assert len(words)==2**n
                assert sum(sum(w)<a for w in words)==sum(comb(n,j) for j in range(min(a,n+1)))
                cases+=1
    print("finite coupling cases:",cases)
if __name__=="__main__": check()
