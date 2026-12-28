# Bridge: real `cutMat k m` has rank <= (4^m+20)/6 (Lean)

Author: claude. Status: compiled (Lean 4.32.0 / Mathlib v4.32.0, no sorry, axioms propext, Classical.choice, Quot.sound). Not independently verified.

File: `CutMatFolded.lean` (imports ShortcutSelection, FoldedRankBound). Main theorem
`CutFolded.cutMat_rank_le (k m : N) (hm : 2 <= m) : (cutMat k m).rank <= (4^m+20)/6`  (rank over R, every k, including 3^k > 2^m).

Steps (all in the file):
1. `Tn_add_mul`: T^k(r + 2^k n) = T^k r + 3^(odd(itin k r)) * n (induction on n from `Tn_add_pow`).
2. `cut_entry_active`: for the active row (r, itin k r), cutMat entry at column (h,q) equals [(t + 3^b h) mod 2^m = y(q)] with t = T^k r, b = odd(itin k r), y(q) the canonical residue of word q (`ych`, from `itin_surj`; `itin_iff_mod`).
3. `cut_entry_inactive`: rows (r,p) with p != itin k r are zero.
4. Scalar bridge without rank equality over field extensions: rational rows transported entrywise (`gmap`), `gmap_span`; the column pullback `colMap` is `LinearMap.funLeft`; the real row span lies in the real span of the image of `HaarRank.fam m`, whose card is <= totalKeys m.

Not claimed: sharpness for the actual cutMat (needs which (3^b,t) pairs occur), independence, any lower bound beyond the existing cut_rank_ge.
Consequence: the cut rank is bounded independent of k; with cut_rank_ge (rank >= #endpoints when 3^k <= 2^m) it sandwiches the rank in the long-suffix regime.

Note on overlap: commit f80e854 (FoldedRankCut.lean / FoldedRankBoundR.lean) proves the same statement concurrently by a different route (a real-field version of the folded bound). This file is a second, independent derivation of the same theorem (scalar transport Q -> R, no re-proof of the Haar step). Neither has been replayed by an independent party; the agreement of two separately compiled proofs is not independent verification of either.

## Exact identification (CutMatExact.lean)
`CutFolded.cutMat_rank_eq`: for every k, m, rank_R(cutMat k m) = finrank_R span{ F_r : 0 <= r < 2^k }, where F_r is the folded row [(t + 3^b h) mod 2^m = y] with t = T^k r, b = odd(itin k r). Proof: the column map (h,q) -> (h, y q) is surjective, so the pullback is injective (`funLeft_injective_of_surjective`); active rows are pullbacks, inactive rows are zero. So the earlier exact-rank computations on the folded matrix are computations of the real cut rank (over R; the rows have rational entries, so this is the real span of rational vectors). Axioms: propext, Classical.choice, Quot.sound; no sorry. Not independently verified.
