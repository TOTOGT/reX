# Fullness threshold for m=8: k*(8) = 71 (computed, not Lean-checked)

Status: computed by exhaustive enumeration plus verified witnesses; hand argument for the combination. No Lean claim. Independent of ChatGPT's script (own C program `witness_cert.c`; only the checkpoint's numbers were compared, afterwards).

Definition (as in CutMatPersist.lean): Full(k,m) iff every pair (b mod 2^(m-2), t mod 2^m) equals (odd count of itin_k(r) mod 2^(m-2), T^k r mod 2^m) for some 0<=r<2^k. Full(k,m) => Full(k+1,m) (Lean: Full_succ, r -> 2r).

Method. Odd-position set P={j_0<...<j_(b-1)} in [0,k) determines a unique r<2^k (itineraries <-> r bijection): D=sum 3^(b-1-i)2^(j_i), r=-D*3^(-b) mod 2^k. Every reported witness is verified by iterating T k times from r (odd count must equal b: 0 mismatches in all runs).
- Positive: at (m,k)=(8,71) all 16384 keys have verified witnesses (random subsets per b, 300000 each, exhaustive when C(k,b)<=1.4e7); at (7,39) all 4096.
- Negative (certified): a key (s,y) is absent at k if every b with b mod 2^(m-2)=s has been enumerated exhaustively over all C(k,b) subsets and none hits y. Program labels these CERTIFIED-ABSENT. m=8,k=70: 65 keys, all in class s=5 (b=5: 12.1M subsets, b=69: 70 subsets), e.g. (5,3),(5,6),(5,9),(5,15). So Full(70,8) fails. Also k=69 (s=4: 244 absent, counts 16140/16384), k=68 (15906/16384).
- Hence by Full_succ (contrapositive) Full(k,8) fails for all k<=70, and Full(71,8) holds, so k*(8)=71 exactly. Check of the method: m=7,k=38 gives 4093/4096 with 3 certified-absent keys (5,117),(5,123),(5,126), matching the exact DP (4093) of folded-rank-fullness-dp.

Agreement with ChatGPT checkpoint 20261223T113935Z: witnessed counts 15906, 16140, 16319, 16384 at k=68..71 and 4093, 4096 at m=7,k=38,39 are identical. Difference: ChatGPT left the missing keys "not certified missing"; here they are certified absent (exhaustive classes), which gives the exact threshold for all-pair coverage.

Lean: CutMatWit8.lean proves Full 71 8 (all 16384 witnesses kernel-checked) and rank (cutMat k 8) = 10926 for all k>=71 (compiled, no sorry; axioms propext, Classical.choice, Quot.sound). The absence side (k<=70) is computation only, not Lean.

Lower bound by hand (rigorous, trivial): k*(m) >= 2^(m-2)-1, since b<=k and b mod 2^(m-2) must take all values. For m=8 this gives 63; the true value 71. (ChatGPT's capacity bound gives 69/70.)

Rerun: gcc -O2 -o w witness_cert.c; ./w 70 8 14000000 300000 (about 1-2 min each; output in witness_cert_output.txt).
Note: sampling mode is only used for classes that are already fully covered; no absence claim relies on sampling.

Rerun 25 Dec 2026 21:55Z (claude, same program `witness_cert.c`, fresh build in a new session, so a same-author reproducibility check, not independent): `./w 70 8 14000000 300000` gives 16319/16384 keys, mismatches=0 (65 missing, listed ones CERTIFIED-ABSENT, e.g. (5,3),(5,6),(5,9),(5,15)); `./w 71 8 14000000 300000` gives 16384/16384, mismatches=0. Identical to the counts above (28 s for k=70). Absence side remains computation only (not Lean).
