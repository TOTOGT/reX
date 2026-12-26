#!/usr/bin/env python3
"""A18: explicit m=24 parameter inequalities for the 128-bit interval certificate (generate.cpp / m24.cpp / m24t.cpp).
Exact integer arithmetic only. Parameters copied from generate.cpp: m=24,d=2^22,c=16,k=d+c+1,a=37,g=64 (shift in ceil_shift)."""
from math import ceil
m=24;M=1<<m;d=M//4;c=16;k=d+c+1;a=37;g=64;end=k-a+c
# exceptional/transfer-exception classes handled by m24.cpp: slopes s<c (B=s+d) and end<s<d (B=s)
Bs=[s+d for s in range(c)]+[s for s in range(end+1,d)]
zs=sorted(k-B for B in Bs)
print("k",k,"end",end,"classes",len(Bs),"z range",min(zs),max(zs))
zmax=max(zs)
# (1) table entries: A_j = (3^-j mod 2^(k+m-j)) shifted to 64+m bits  => A_j < 2^(m+g); C_B < 2^(m+g) likewise
Abound=1<<(m+g)
# (2) error term used by the code: E = 1 + sum_{h<z} 3^h  (the code's own definition)
E=lambda z:1+sum(3**h for h in range(z))
Emax=E(zmax)
print("Emax",Emax,"bits",Emax.bit_length(),"< 2^g:",Emax<(1<<g))
# (3) 128-bit overflow: lo = C + sum_h 3^h A[pos_h] <= Abound*(1+sum 3^h)=Abound*E(z); lo+E+(2^g-1) must be < 2^128
worst=Abound*Emax+Emax+((1<<g)-1)
print("worst-case lo+E+2^g-1 bits",worst.bit_length(),"< 2^128:",worst<(1<<128))
# the code also uses 48-bit pre-filter: lo48 uses A>>16, C>>16 => same bound with 2^16 smaller; ceil_shift(lo48,48) compares lo48 with lo48+error:
# error is NOT rescaled by 2^16 there, so the pre-filter interval [lo48,lo48+E) is too short by design? check: the true value lies in [lo48*2^16,lo48*2^16+ (E')*2^16...)
# lo48 = floor-sum of (A>>16): each truncation loses <1 in 48-bit units, weights 3^h => true value/2^16 in [lo48, lo48+E) with E=1+sum 3^h. consistent.
# (4) target arithmetic: q=ceil(lo/2^g) < 2^(m+g)*Emax/2^g+1 ; pm<2^m ; U(pm)*q < 2^128 ; uint32 cast preserves residue mod 2^m
qmax=ceil(Abound*Emax/(1<<g))+1
print("qmax bits",qmax.bit_length(),"pm*q bits",((M-1)*qmax).bit_length(),"<128:",((M-1)*qmax).bit_length()<128)
# (5) weights p3 stored in uint64: 3^(zmax-1)
print("3^(zmax-1) bits",(3**(zmax-1)).bit_length(),"<64")
# (6) ambiguity test is sound: accepted iff ceil(lo/2^g)==ceil((lo+E)/2^g). Any X in [lo,lo+E) then has the same ceil. Adversarial cases:
cs=lambda x:(x+(1<<g)-1)>>g
Z=1<<g
for name,lo in [("lo exactly on grid (lo=q*2^g)",5*Z),("lo=q*2^g-E (interval ends exactly on grid)",5*Z-Emax),("lo=q*2^g-E+1",5*Z-Emax+1),("lo=q*2^g+1",5*Z+1)]:
    acc = cs(lo)==cs(lo+Emax)
    # exhaustive truth over the half-open interval endpoints
    ends={cs(lo),cs(lo+Emax-1)}
    print(f"{name}: accepted={acc}, true ceil values over [lo,lo+E) = {sorted(ends)}")
    assert acc == (len(ends)==1) or (not acc and len(ends)==1)  # accepted => unique; reject may be conservative
    if acc: assert len(ends)==1
# conservative case: lo on grid -> rejected though true ceil is unique only if X=lo exactly; test accepts only when unique-for-all X
print("class table (z values):",sorted(set(zs))[:3],"...",sorted(set(zs))[-3:])
