#!/usr/bin/env python3
"""Rigorous gap-inequality range via continued fractions of alpha=log2(3).
Claim checked: for every integer b with 2 <= b < Q (Q = last certified convergent denominator),
  delta_b := ceil(b*alpha) - b*alpha  >  2^(1-b)   (which implies 2^b(2^L-3^b) > 3^b-2^b, L=ceil(b alpha), see note).
Proof used: for q_n <= b < q_{n+1}, ||b alpha|| >= ||q_n alpha|| (best approximation), delta_b >= ||b alpha||,
and ||q_n alpha|| > 1/(q_{n+1}+q_n).  So it suffices that q_{n+1}+q_n <= 2^(q_n-1) for every convergent n with q_n>=2
(then 2^(1-b) <= 2^(1-q_n) < ||q_n alpha|| <= ||b alpha||).  alpha is enclosed by interval arithmetic (mpmath.iv);
partial quotients are taken only while lower and upper endpoint CFs agree (last agreeing term dropped).
usage: gap_cf_certificate.py BITS"""
import sys
from mpmath import iv
from fractions import Fraction
import gmpy2
P=int(sys.argv[1]); iv.prec=P+64
a=iv.log(3)/iv.log(2)
# convert endpoints (mpf) to exact rationals
def mpf_to_q(x):
    sgn,man,exp,bc=x
    man=int(man)
    if sgn: man=-man
    return gmpy2.mpq(man)*(gmpy2.mpq(2)**exp)
L=mpf_to_q(a._mpi_[0]); H=mpf_to_q(a._mpi_[1])
def cf(x,maxn=10**7):
    out=[]
    while len(out)<maxn:
        t=int(x//1); out.append(t); f=x-t
        if f==0: break
        x=1/f
    return out
cl=cf(L); ch=cf(H)
n=0
while n<min(len(cl),len(ch)) and cl[n]==ch[n]: n+=1
terms=cl[:n-1]   # drop last agreeing term for safety
print("certified partial quotients:",len(terms),"first 20:",terms[:20],"max a_n:",max(terms[1:]),"at index",terms.index(max(terms[1:])))
p0,p1=1,terms[0]; q0,q1=0,1   # convergents p_n/q_n, q_{-1}=0, q_0=1
qs=[1]
for t in terms[1:]:
    q0,q1=q1,t*q1+q0; qs.append(q1)
# check each convergent with q_n>=2 and a following denominator q_{n+1}
bad=[]; checked=0
for i in range(len(qs)-1):
    q,qn=qs[i],qs[i+1]
    if q<12: continue  # b<12 handled by the exact check below
    ok = (q>=64 and qn.bit_length()+1 <= q-1) or (q<64 and qn+q <= (1<<(q-1)))
    checked+=1
    if not ok: bad.append((i,q,qn))
Q=qs[-1]
print("convergents checked:",checked,"failures:",bad[:10])
import math
print("certified for 2 <= b < q_last, q_last has",qs[-2].bit_length(),"bits (about 10^%d)"%int(qs[-2].bit_length()*math.log10(2)))

# exact big-integer check of the ORIGINAL inequality 2^b(2^L-3^b) > 3^b-2^b for 2<=b<=2000 (covers b<q for the first skipped convergents)
for b in range(2,2001):
    L=(3**b).bit_length()   # smallest L with 2^L>3^b (3^b is never a power of 2)
    assert 2**b*(2**L-3**b) > 3**b-2**b, b
print("exact check 2<=b<=2000 of 2^b(2^L-3^b)>3^b-2^b: all pass")
