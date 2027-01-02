# Sharpness threshold of the universal folded-rank bound (computed, k<=20)

Exact enumeration of R_{k,m} = {(3^b mod 2^m, T^k r mod 2^m) : r in [0,2^k)} against the full family <3> x Z/2^m (script `folded-rank-fullness.py`, output `folded-rank-fullness-output.txt`).
First k with R_{k,m} equal to the full family (so, by `folded-rank-universal-bound-note.md`, rank = (4^m+20)/6 exactly): m=2: k=6 (rank 6); m=3: k=8 (rank 14); m=4: k=9 (rank 46); m=5: k=13 (rank 174). For m=6 the family is not full for any k<=20 (search range only; no claim beyond it).
Caveat: "full" is checked as set equality of pairs; once full, the rank is the formula by the universal-bound note (a Fourier/orthogonality argument, not Lean). Status: computed, self-checked only. Not claimed: that R stays full for all larger k (the set R_{k,m} is not obviously monotone in k), or a general threshold formula k0(m).
