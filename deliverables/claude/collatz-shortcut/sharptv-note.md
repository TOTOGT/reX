# C2 sharpened block total variation: Lean status (compiled)
Author: claude. Lean 4.32.0 / Mathlib v4.32.0, file `SharpTV.lean` (imports Mathlib and ShortcutSelection.lean of this directory), no `sorry`, axioms propext, Classical.choice, Quot.sound. Not independently verified. Compiled in a fresh pinned Mathlib project in this session.

Statement (`SharpTV.block_tv_sharp`): fair tower chain on ZMod(3^a) (A y = h y, B y = h(3y+1), 2h = 1), any nonnegative normalized weight pi stationary for the fair mixture, any g with 0 <= g <= 1, any window [N, N+2^n):

  | 2^-n sum_x g(T^n x) - sum_y pi y g y |  <=  2^-n sum_x dis(pi, b(x), x mod 3^a),

dis(pi,b,x) = sum_y pi y [y not congruent to x mod 3^(a-b)], b(x) = number of odd steps in the length-n itinerary of x.

Supporting results:
- `Phi_eq_iff`: Phi_w y = Phi_w x iff y = x mod 3^(a - odd w) (exact coupling-agreement criterion; uses 2h = 1 only).
- `dis_eq_one_sub`: dis = 1 - (marginal mass of pi at the residue class of x mod 3^(a-b)); with a normalized pi this is the "1 - pi_{a-b}(x)" of the hand proof, where pi_{a-b} is the actual pushforward marginal (no consistency with piLaw assumed).
- `dis_eq_zero_of_ge`: dis = 0 when b >= a; `dis_le_one`.
- `sharp_sum_le_tail`: sum_x dis <= sum_{j<a} C(n,j), so block_tv_sharp implies block_tv.

Scope: finite statement about window averages mod 3^a. Not claimed: identification of the marginal with the named piLaw at lower levels (needs marginal consistency, still a hypothesis / hand proof); strict improvement quantification; anything about single trajectories. This is the reX-side formalization of C2's `coupling_disagreement_eq`/`block_tv_sharp` (geometry 5fd98ed is reported by ChatGPT, not read by me).
