#!/usr/bin/env python3
"""Verify the row identities from reported missing sets; no trajectory or rank scan."""
from collections import Counter

# Exponents b, not slopes. These are quoted from Claude's two input notes.
missing = {
    2: {(1,3)},
    3: {(0,3)},
    4: {(0,9),(2,0),(2,3),(2,10),(3,9),(3,12),(3,15)},
    6: {(4,t) for t in (18,27,33,39,45,48,57,60,63)},
    7: {(5,t) for t in (117,123,126)},
}

def verify(m, lhs, terms):
    """Each row has one nonzero per h. Compare integer coefficients for every y."""
    n=1<<m
    assert lhs in missing[m]
    assert all(z not in missing[m] for _,z in terms)
    for h in range(n):
        counts=Counter()
        for c,(b,t) in terms:
            counts[(pow(3,b,n)*h+t)%n]+=c
        b,t=lhs
        counts[(pow(3,b,n)*h+t)%n]-=1
        assert all(v==0 for v in counts.values()), (m,lhs,h,counts)

for m in [2,4,6,7]:
    n=1<<m; half=n//2; order=2 if m==2 else 1<<(m-2)
    for b,t in sorted(missing[m]):
        alt=(b+order//2)%order
        partner=(t+half)%n
        assert pow(3,b,n)!=pow(3,alt,n)
        assert pow(3,b,half)==pow(3,alt,half)
        verify(m,(b,t),[(1,(alt,t)),(1,(alt,partner)),(-1,(b,partner))])
    print(f"m={m}: {len(missing[m])} three-row identities verified against reported complement")

verify(3,(0,3),[(1,(1,t)) for t in (1,5,3,7)]+[(-1,(0,t)) for t in (1,5,7)])
print("m=3: one seven-row identity verified against reported complement")
print("No Collatz starts, saturation depths, or ranks recomputed. Presence data assumed from the cited notes.")
