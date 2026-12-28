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

## Lean (Label7B7.lean, Label7Final.lean in collatz-shortcut/; Lean 4.38.0-rc2, Mathlib master, compiled, standard axioms, no sorry)
CutFolded.label7_missing: there is t<1024 such that no starts r,r'<2^264 with equal odd count b = 7 mod 256 have Tn 264 r = t and Tn 264 r' = t+1024 (mod 2048). Proof: b is 7 or 263; b=7 gives <=394 classes (b7Classes_card, tn_b7 from Tn_lt_of_count and Tn_not_dvd_three); b=263 gives <=264 classes (CountBound.S1_card); 394+264<1024. This is the counting core of K(11)>=265 in Lean. Not formalised: the identification with PpN/keysAt (statement is about real odd counts, equal to b mod 512 since 264<512), the persistence step to all k<=264, the upper bound K(11)<=265 (computed witnesses).
Link (Label7Link.lean): CutFolded.not_pfull_11_264 states the failure of exactly the hypothesis of RecRankExact.rank_cutMat_eq_of_full at j=10, k=264 (PpN 2048 1024 (keysAt 264 11)); proof uses 3^b mod 2048 injective on b<265 and 3^b = 3^7 mod 1024 only for b = 7 mod 256 (decide). Still not in Lean: all k<=264 (nesting), K(11)<=265.
Persistence (Label7Persist.lean): CutFolded.not_pfull_11_le, all k<=264, via keysAt_mono and PpN_mono.
m=12 (Label8.lean): which_label.py shows label 8 is the label the counting bound uses at m=12 (k=521: b=8 gives <=1513 pair classes, b=520 gives <=521, total 2034 < 2048) and label 8 again at m=13 (k=1033). CutFolded.not_pfull_12_le proves in Lean that the P' hypothesis fails for all k<=521 at m=12, i.e. K(12)>=522. Exact K(12) unknown (upper bound not computed).
m=13 (Label9.lean): CutFolded.not_pfull_13_le, all k<=1033 (label 8: 830 + 1033 < 4096), Lean, K(13)>=1034 on the P' route.
Further counting lower bounds (m14_15.py, m14_15_output.txt; Python, same argument, valid since k < 2^(m-2); not Lean): K(14)>=2059, K(15)>=4108, K(16)>=8204 (excess over 2^(m-3): 11, 12, 12). Lean covers m=11,12,13 only.
