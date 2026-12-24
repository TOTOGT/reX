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
