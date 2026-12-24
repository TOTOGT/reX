# T21 formalized: recursive rank identity (claude, 2026-12-24)

File: RecRank.lean (Lean 4.38.0-rc2, Mathlib master from cache). Compiles with no error and no sorry; `#print axioms` for `RecRank.recrank` and `RecRank.recrank_pow2`: [propext, Classical.choice, Quot.sound] (RecRank-axioms-report.txt).

Statement. `row n (a,t)` = indicator of the graph y = a x + t on ZMod n x ZMod n (rational valued); `rk n S` = finrank of the span of the rows of S. For S a finite key set at modulus 2h, `cls S = {(a, t mod h)}`, `Pp S = {(a mod h, t mod h) : (a,t) and (a,t+h) in S}`:
  recrank:      rk (2h) S = #(cls S) + rk h (Pp S)   given hd: for keys k,k' in S with different a, some x has (a-a') x = h;
  recrank_pow2: the same for h = 2^j with no hypothesis (hd holds in Z_{2^(j+1)}), for arbitrary a, not only odd a.
This is T21 of the ledger (the folded-key-set case is the instance with keys (3^b mod 2^m, t)); it does NOT prove that rk of a key set equals rank(cutMat k m) (that is CutMatExact) and it does not prove saturation of P'.

Proof used (real, no characters; differs from the DFT proof of recrank-note.md).
- Upper bound. row(a,t)+row(a,t+h) = pullback of row'(a mod h, t mod h) (graph_iff/row_add). So V(S) = U + W with U = pullback of the row space of P'(S) and W spanned by one row per class (a, t mod h): the partner row of a rep equals pullback minus rep. dim V <= dim U + #classes, dim U = rk h P' because the pullback is injective.
- Lower bound. For a class (a0, tau) let f_tau(z) = [z = lift tau] - [z = lift tau + h] (antiperiodic) and L_{a0,tau}(v) = sum_{x,y} v(x,y) f_tau(y - a0 x). L kills every pullback (sum over y, y+h cancels). L(row(a,t)) = 0 if a != a0 (sum over x of an antiperiodic function along the coset t + (a-a0)Z_Q, which contains h; this is where hd is used) and = 2h f_tau(t) if a = a0. Hence the map V -> Q^{classes} is onto, its kernel contains U, so dim V >= #classes + dim U.
Numerical sanity check of the statement with arbitrary a: recrank-replay/check_pow2_allkeys.py, 240 random key sets, Q = 2,4,8,16, 0 mismatches (float rank).

Consequence (conditional only on identifying rk with rank(cutMat) via CutMatExact, which is in Lean): O6, O8, O9 of the ledger no longer rest on a hand proof of T21.

## Addendum: bridge to the real cut matrix (RecRankBridge.lean)
`CutFolded.rank_cutMat_le_classes (k j) (hj : 2 <= j) : (cutMat k (j+1)).rank <= (clsN (2^(j+1)) (2^j) _ (keysAt k (j+1))).card + (4^j+20)/6`, compiled, no sorry, axioms propext, Classical.choice, Quot.sound (RecRankBridge-axioms-report.txt). Here keysAt k m = {(3^odd(itin k r), T^k r) in ZMod(2^m)^2 : 0 <= r < 2^k} and the card counts the classes (a, t mod 2^j).
Steps (all in Lean): cutMat_rank_eq (CutMatExact) -> rank_le_rk (the real rank of the folded rows is at most the Q-rank of the key set: choose a Q-basis of the key row space, push it through the Q->R transport Phi, every folded row is a Q-combination) -> recrankN (T21, modulus 2^(j+1) = 2*2^j) -> rk_le_formula (the level-j keys (a mod 2^j, t mod 2^j) have a a power of 3, so their Q-rank is <= card HaarRank.fam j = (4^j+20)/6, FoldedRankBound).
Consequence: every top-level class (a, t mod 2^j) that no start r reaches lowers the rank bound by one; (4^(j+1)+20)/6 - (4^j+20)/6 = 2^(2j-1) is the number of classes of the full key set. Together with cutMat_rank_eq this is the Lean-checked upper-bound half of O6 (m=8, k<=70: 8191 classes, bound 8191+2734 = 10925), O8 and O9; the equality statements there still need the (computed) enumeration of absent keys and the Lean witnesses for the lower bounds.
Numerical sanity (check_bridge_bound.py, own code, float rank of the actual matrix): m=3,4,5, k=2..11 (29 cases), 0 violations; the bound is attained at saturation (m=3 k>=7: 14, m=4 k>=8: 46, m=5 k=10: 154).
Not proved: that the classes missing in the data are exactly the missing top-level ones for all (m,k) (that is the lower bound / P' saturation), nor any statement about k*(m) for m>=11.
Build order for the two new modules: ShortcutSelection, FoldedCount, OrderThree, FoldedRankBound, CutMatFolded, CutMatExact, RecRank, RecRankBridge (each `lake env lean -o`, Lean 4.38.0-rc2, Mathlib master).

## Addendum 2: exact statements (RecRankExact.lean)
- `RecRank.real_span_finrank`: for g : Y -> X surjective between finite types and any set F of Q-valued functions on X, the real span of the transported vectors (v o g, cast to R) has finrank equal to the Q-span of F (uses Mathlib's `linearIndependent_algebraMap_comp_iff`).
- `CutFolded.rank_cutMat_eq_rk`: rank (cutMat k m) = rk (2^m) (keysAt k m), for ALL k, m (equality, not only <=). So the real cut rank is the rational rank of the key set.
- `CutFolded.rank_cutMat_eq_of_full` (j >= 2): if the pair set P' of keysAt k (j+1) contains every key (3^b, t), t in Z_{2^j}, then rank (cutMat k (j+1)) = #classes(a, t mod 2^j) + (4^j+20)/6 exactly. Uses Sharp.sharp_eq (FoldedRankSharp3) for the lower bound at level j and RecRank for the identity.
Compiled with Lean 4.38.0-rc2 + Mathlib master, no sorry, axioms propext, Classical.choice, Quot.sound (RecRankExact-axioms-report.txt). The hypothesis "P' full" is checked by computation only (thresholds m=4..7: k = 8, 11, 15, 23 per pprime-review-note.md); proving it for itinerary key sets remains open (U8). Build order extra: FoldedRankSharp, FoldedRankSharp2, FoldedRankBoundR, FoldedRankSharp3, then RecRankExact (after RecRankBridge).

## Addendum 3: a Lean-checked instance (RecRankInst5.lean)
`CutFolded.absent_class_5_12` (kernel `decide`): for all 4096 starts r < 2^12, the key (3^odd, T^12 r) never lies in the top-level class (a, t mod 16) = (27, 15) (m = 5). `classes_5_12`: hence at most 127 of the 128 classes are met. With `rank_cutMat_le_classes`: `rank_cutMat_12_5_le : rank (cutMat 12 5) <= 127 + 46 = 173`. With `rank_cutMat_mono` (T26) and `rank_cutMat_13_5` (= 174 for k >= 13, CutMatWit5): `rank_saturation_m5`: the rank saturation threshold at m = 5 is exactly 13, entirely in Lean (standard axioms, no sorry; RecRankInst5-axioms-report.txt). The python data agree (check_exact_full_output.txt: m=5 k=12: 127 classes, rank 173; k=13: 128, 174). The same method would need a different technique for m >= 6 (a naive `Finset.image` over 2^k starts exhausted memory in the kernel at k = 12 before the absent-class form was used; m = 6, k = 20 has about 10^6 starts, not attempted).
