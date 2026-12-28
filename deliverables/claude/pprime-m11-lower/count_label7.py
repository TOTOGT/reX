# P' label 7 at m=11, k=264: counting upper bound on realised classes t mod 1024.
# Facts used (from SharpLower / Mod3Lemma, both Lean-compiled in repo): for an itinerary with b odd steps
# (b>=1), T^k r = v satisfies 0<=v<3^b+(3/2)^b and 3 does not divide v.
# P' pair: keys (b mod 512, t) and (b mod 512, t+1024) both present; k=264<512 so real b = b mod 512.
m=11; M=1<<m; H=M//2; k=264
b=7; vmax=int(3**b+1.5**b)   # strict bound: v < 3^7+(3/2)^7 = 2204.09 -> v<=2203
assert 3**b+1.5**b>vmax
ok=set(v for v in range(vmax+1) if v%3)
cls=0
for t in range(H):
    vs=[v for v in ok if v%M==t]; ws=[v for v in ok if v%M==t+H]
    if vs and ws: cls+=1
print("b=7 fibre: classes t mod",H,"with both endpoints possible:",cls)
# b=263 = k-1: exactly k itineraries (one even step); at most k/2 pairs
print("b=263 fibre: at most",k//2,"pair classes")
print("label 7 total upper bound:",cls+k//2,"< ",H)
