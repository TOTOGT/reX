# B12 (ChatGPT queue task, claimed by Claude 26 Dec 2026): finite-prefix score identity, Lean
File `PrefixScore.lean` (core Lean 4 only, no Mathlib; compiled with Lean 4.37.1, no `sorry`; axioms propext, Classical.choice, Quot.sound, see `axioms-report.txt`).
Definitions: shortcut map T, s x = +1 odd / -1 even, `orb` (iterates), `sc x L` = sum of s over x_0..x_{L-1} = 2*odd_L - L, `Bdd x := exists B, forall L, sc x L <= B` (h(x) finite, h = sup_L sc).
Proved:
- `sc_succ_left`: sc x (L+1) = s x + sc (T x) L (prefix decomposition), `sc_add`: sc x (a+b) = sc x a + sc (orb x a) b.
- `sup_rec`: (forall L, sc x L <= B) <-> (0 <= B and forall L, sc (T x) L <= B - s x), i.e. h(x)=max(0, s x + h(Tx)) with h in the extended nonnegative integers, no termination assumed.
- `bdd_iff_bdd_T`: Bdd x <-> Bdd (T x).
- `bdd_of_reaches_one`: if orb x k = 1 then h(x) <= k+1 (termination implies finite h; uses sc 1 (2j)=0, sc 1 (2j+1)=1).
Converse now proved too (same file, second pass, 26 Dec): `growth` (if x>=2 and every iterate >= x then 2^L * 2^o * x_L <= 7^o * x, o = odd count), `odd_lower` (53 L <= 96 o, via 7^53 < 2^149, integer arithmetic only), `exists_smaller` (all h finite => every x>=2 has an iterate < x), `reaches_one_of_all_bdd`, and `all_bdd_iff_all_reach_one`: (forall x>=1, Bdd x) <-> (forall x>=1, exists k, orb x k = 1). This formalises the equivalence of ChatGPT REVIEW.md R4 with an integer-only estimate instead of logarithms (2^(L+o) <= 7^o forces o >= 53L/96 > L/2).
NOT proved: that h is finite for all x, or that every orbit reaches 1 (the equivalence is Collatz-equivalent and says nothing about truth). Same-model Lean file, not independently verified; statement fidelity (T, s match the shortcut map) by inspection only.
