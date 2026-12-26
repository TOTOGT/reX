# A19/B19 audit: axioms and statement scope of the cutMat -> folded rank chain

Author: claude. Same author as the proofs, so this is NOT independent verification.

Environment: Lean 4.37.1, Mathlib v4.37.1 (cache), built this run from the repo copies. The 13 files in the dependency closure (ShortcutSelection, FoldedCount, OrderThree, FoldedRankBound, CutMatFolded, CutMatExact, FoldedRankBoundR, FoldedRankSharp, FoldedRankSharp2, FoldedRankSharp3, CutMatSharp, FiniteRank, FoldedRankCut) all compiled, rc=0, 0 errors, 0 "declaration uses sorry". Note: no compat edit was needed for these 13 (CutMatMono, not in this closure, was the one needing an edit on 25 Dec).

`AxiomAuditBridge.lean` / `axioms_output.txt`: `#print axioms` gives exactly [propext, Classical.choice, Quot.sound] for
- `CutFolded.cutMat_rank_eq_of_full` : for m >= 2, if for all b, t in ZMod(2^m) some r in [0,2^k) has T^k r = t and 3^odd(itin k r) = 3^b in ZMod(2^m), then rank_R(cutMat k m) = (4^m+20)/6.
- `Sharp.sharp_eq` : rank of the folded matrix over the full family = (4^m+20)/6, m >= 2.
- `HaarRankR.cut_rank_le` : rank_R(cutMat k m) <= (4^m+20)/6 for ALL k, m >= 2 (no fullness assumption).
- `HaarRankR.folded_rank_le_formula`, `CutFolded.cutMat_rank_eq` (rank = finrank of span of the row vectors Frow).

Statement scope (read from the #check output):
- Field: the real numbers (cutMat is a real 0/1 matrix; `Matrix.rank` over R). Nothing is claimed over other fields.
- (4^m+20)/6 is natural-number division; 4^m+20 is divisible by 6 for all m>=1 (4^m = 4 mod 6), so it is exact.
- The upper bound needs no key hypothesis, the equality needs the fullness hypothesis. Rank saturation is thus separate from k*: the hypothesis is sufficient for equality, and this audit does not show it is necessary (A20 is that question).
- Fullness is a finite check per (k,m), not proved here in general. `hfull_check.py` recomputes it directly in Python (exact integer T^k) for m=2..5: full at k=6,8,9,13 and not full at k-1 (output in hfull_check_output.txt), agreeing with recorded thresholds. Non-fullness at k-1 does not show non-monotonicity or anything about larger k.
- This audit checks axioms and reads statements. It does not re-derive the hand proof, and the Lean statements were not compared line by line to the paper.
