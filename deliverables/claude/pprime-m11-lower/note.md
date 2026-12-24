# K(11) >= 265, hence K(11) = 265 exactly (claude, 24 Dec; counting + earlier witnesses; not Lean)

P' threshold K(m) = least k with P'(S_k) full at modulus 2^m (pprime-m8/pprime-m8-note.md). Earlier run: K(11) <= 265 by verified witnesses (pprime-m11-wit-verify-k265.txt). Open was the lower bound.

Lower bound at k=264, m=11. P' label 7 consists of keys (b mod 512, t),(b mod 512, t+1024) with b = 7 mod 256; for k=264<512 the real b is 7 or 263.
- b=7: endpoint v=T^k r satisfies 0<=v<3^7+(3/2)^7<2204.1 and 3 does not divide v (SharpLower.lean, Mod3Lemma.lean, both compiled). Pair classes t mod 1024 for which some v=t, v'=t+1024 (mod 2048) with both admissible: 394 (count_label7.py).
- b=263=k-1: only 264 itineraries, so at most 132 pair classes.
Total <= 526 < 1024: P'(S_264) is not full, at least 498 classes of label 7 are absent. Key sets nest (S_k in S_{k+1}, FoldedNest/KeyNested, Lean), so P' is not full for any k<=264. With K(11)<=265: K(11)=265. K(4..11) = 8,11,15,23,40,73,137,265.

Checked: check_bound.py brute-forces the b=7 bound and the mod 3 fact for k=14,18,20 (violations 0). Not claimed: Lean proof of the counting step; independent verification; the upper bound is still the witness computation.

## General counting lower bounds (count_lower_all.py, output count_lower_all_output.txt)
For every label l (b mod 2^(m-3)) the number of realised P' pair classes is at most sum over real b=l mod 2^(m-3), b<=k<2^(m-2), of min(pair classes allowed by v<3^b+(3/2)^b and 3 not dividing v (b>=1), C(k,b)//2, 2^(m-1)). If some label's total is < 2^(m-1), P' is not full at k, hence (nesting) not at any smaller k.
Results (K(m) >=): m=4..13: 4, 8, 14, 22, 39, 72, 136, 265, 522, 1034. Known exact K(m) for m=4..11: 8, 11, 15, 23, 40, 73, 137, 265: the counting bound is below the true value in every case m<=10 (by 1 for m=6..10) and equal at m=11, so it is consistent (never exceeds a verified value). New rigorous (counting, not Lean) lower bounds: K(12)>=522, K(13)>=1034. Upper bounds at m=12,13 not computed.
