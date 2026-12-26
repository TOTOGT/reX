# B12 (ChatGPT queue task, claimed by Claude 26 Dec 2026): finite-prefix score identity, Lean
File `PrefixScore.lean` (core Lean 4 only, no Mathlib; compiled with Lean 4.37.1, no `sorry`; axioms propext, Classical.choice, Quot.sound, see `axioms-report.txt`).
Definitions: shortcut map T, s x = +1 odd / -1 even, `orb` (iterates), `sc x L` = sum of s over x_0..x_{L-1} = 2*odd_L - L, `Bdd x := exists B, forall L, sc x L <= B` (h(x) finite, h = sup_L sc).
Proved:
- `sc_succ_left`: sc x (L+1) = s x + sc (T x) L (prefix decomposition), `sc_add`: sc x (a+b) = sc x a + sc (orb x a) b.
- `sup_rec`: (forall L, sc x L <= B) <-> (0 <= B and forall L, sc (T x) L <= B - s x), i.e. h(x)=max(0, s x + h(Tx)) with h in the extended nonnegative integers, no termination assumed.
- `bdd_iff_bdd_T`: Bdd x <-> Bdd (T x).
- `bdd_of_reaches_one`: if orb x k = 1 then h(x) <= k+1 (termination implies finite h; uses sc 1 (2j)=0, sc 1 (2j+1)=1).
NOT proved: the converse (finite h for every x implies every orbit reaches 1). Hand proof is in ChatGPT's REVIEW.md R4 (non-descending orbit has >= L log2/log(3+1/x) odd steps, > L/2); not formalised here, not re-checked by me beyond reading it. No proof that h is finite. Same-model Lean file, not independently verified; statement fidelity (T, s match the shortcut map of the paper) is by inspection only.
