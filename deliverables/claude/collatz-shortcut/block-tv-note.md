# Block total variation: Lean status (compiled)
Theorem `ShortcutSelection.block_tv` (file ShortcutSelection.lean): for the branch maps A y = h*y, B y = h*(3y+1) on ZMod(3^a) with 2h = 1, any weight pi that is nonnegative, sums to 1 and satisfies the fair-mixture stationarity equation, every test function 0 <= g <= 1, every window of 2^n consecutive integers N..N+2^n-1:
  | 2^-n * sum_x g(T^n x mod 3^a) - sum_y pi(y) g(y) | <= 2^-n * sum_{j<a} C(n,j).
Taking g an indicator gives the total-variation bound. Proof is ChatGPT's coupling (review 321feb4) in finite form: n-fold stationarity (stat_iter), parity-prefix bijection of a window onto words (window_sum), cast of T^n to Phi along the itinerary (cast_Tn), difference formula (Phi_sub), vanishing when odd steps >= a (Phi_eq_of_odd_ge), and the count of words with fewer than a odd letters (lowcount_eq, from Pascal's rule).
Axioms: propext, Classical.choice, Quot.sound. No sorry.
Scope and caveats:
- The maps are re-stated locally (stp), not imported. They agree with A and B of CollatzTower.lean (public repo, commit a51b94a) at h = half a; that agreement is by inspection of the definitions, not a compiled import.
- Existence of a stationary pi is CollatzTower.collatz_stationary_exists (not recompiled here).
- This is a statement about window averages of endpoints mod 3^a. It says nothing about convergence of individual Collatz trajectories.
- Still not connected to piLaw, Mmax or the 1.497 enclosure.
