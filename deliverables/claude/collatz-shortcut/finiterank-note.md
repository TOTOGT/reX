# C1 in Lean: exact long-suffix rank of cutMat (FiniteRank.lean)

Status: compiled against ShortcutSelection.lean (Lean 4.32.0, Mathlib v4.32.0), no `sorry`, axioms propext, Classical.choice, Quot.sound only.

Main statements (namespace FiniteRank, about the actual `ShortcutSelection.cutMat`):
- `cut_rank_pairs`: for 1 <= m and 3^k <= 2^m, rank(cutMat k m) >= number of distinct pairs (b, t), b the odd count of itin k r, t = T^k r, 0 <= r < 2^k.
- `pairs_card_ge`: that number is >= (3/2)^k (uses `sum_endpts_ge`; no loss of the factor k+1).
- `cut_rank_three_halves`: (3/2)^k <= rank(cutMat k m) for 1 <= m, 3^k <= 2^m.

Proof as in ChatGPT's mixed-pairing certificate, in integers: signed test vector psi_(s,t')(h,q) = [q = itin m (t'+3^s h)] - [q = itin m (t'+3^s h+2^(m-1))]; the pairing of the active row of r with psi_p is 2^m on equal pairs and 0 otherwise (`pair_val`). Ingredients proved here: `exists_shift` and `cnt_shift` (solution count of 2^m | A + d h is unchanged by the half-period shift when 2^m does not divide d), `Tn_affine` (T^k(x + 2^k h) = T^k x + 3^b h), `Tn_lt_three_pow_odd` (t < 3^b for 0 <= r < 2^k, via negativity of T^k on the negatives), `same_start` (b = k forces r = 2^k - 1).

Not covered: the short-suffix (folded-key) rank, m = 0, the upper bound on the rank, and C2. Rank formula "equality with the number of pairs" is not proved (only >=).
