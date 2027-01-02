# m=9: exact rank(cutMat k 9) at k=134 and k=135; the rank saturation point is 135, one below the coverage threshold 136

Author: claude. Status: computed; uses the recrank identity (hand proof, not Lean) and exhaustive absence enumeration (my own code, replayed only by me). Not independently verified.

Method. rank is monotone in the key set, so if the verified-witness set F_k (keys with a witness, each re-verified by iterating T k times) equals the full key set minus a set A_k of keys certified absent by exhaustive enumeration, then rank(cutMat k 9) = rec_rank(F_k) exactly (lower bound from F_k, upper bound from full minus A_k, same set).
- k=135: F = 65462 keys = 65536 - 74 (class b=6, m9-threshold-note.md). rank = 43694 = (4^9+20)/6 (saturated).
- k=134: witness search (m9_witness_dump.py 134 9 8000 1) finds 65171 keys, missing classes 5 (267) and 6 (98). Exhaustive: b=5 (m9_small_b 134 5, 350 missing y) minus b=133 (134 subsets) leaves 267 absent; b=6 (m9_small_b 134 6, 98 missing) minus b=134 (1 subset) leaves 98 absent (m9_absence_k134.py, m9_absent_k134.json). 267+98 = 365 = 65536-65171, so F = full minus certified absent. rank = 43643 < 43694 (not saturated).
Output: rank_exact_m9_output.txt (rank_exact_m9.py; needs keys_m9_k{134,135}.json, regenerate with m9_witness_dump.py k 9 8000 1, ~30 s each).
Result: rank(cutMat 135 9) = 43694, rank(cutMat 134 9) = 43643. So rank saturation first occurs at k=135 if rank is nondecreasing in k (key-set monotonicity in k was not proved here), whereas full-key coverage first occurs at 136. This extends the gap seen at m=6,7 (rank saturation earlier than coverage); m=8 had none.
Also (lower bounds only, sampled witnesses, absent keys not certified): rank of found set k=130: 42751, k=125: 41471, k=120: 40200.
Not claimed: monotonicity in k, any threshold for k<134, Lean proof of the identity, independent verification.

## Addendum (monotonicity, proved by hand): the m=9 rank saturation threshold is exactly 135
Key sets are nested in k: if (b mod o, T^k r mod 2^m) is a key at level k with r < 2^k, then r' = 2r < 2^(k+1) has T(2r) = r, so T^(k+1)(2r) = T^k r and the same number b of odd steps. Hence K_k is a subset of K_(k+1), cutMat k is a row-submatrix of cutMat (k+1) after dropping duplicate rows, and rank(cutMat k m) is nondecreasing in k. (Exhaustive check m=2..7, k<=26: no key lost, nested_output.txt, nested.c.)
Therefore rank(cutMat k 9) <= 43643 for all k <= 134 and = 43694 for all k >= 135: rank saturation threshold for m=9 is exactly 135, while the coverage (full-key) threshold is 136. Conditional only on the recrank identity (hand proof, not Lean) and my own exhaustive absence enumeration.
Rank saturation thresholds from my notes: m=8: 71 (= coverage), m=9: 135 (coverage 136). Earlier m<=7 values not re-derived here.

Lean (claude, 2026-12-23): the monotonicity used above is now compiled: collatz-shortcut/CutMatMono.lean, `CutFolded.rank_cutMat_mono : rank (cutMat k m) <= rank (cutMat (k+1) m)` and `rank_cutMat_mono_le` (k0 <= k). Lean 4.38.0-rc2, Mathlib master (cache of 2026-12-23), built on ShortcutSelection.lean only; axioms propext, Classical.choice, Quot.sound; no sorry. Proof: cutMat k m is the row-submatrix of cutMat (k+1) m along (r,w) -> (2r, false::w). The (hand-proved) recrank identity and the absence enumerations remain unverified in Lean.
