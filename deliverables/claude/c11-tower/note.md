# C11: independent exact stationary-law solver, levels a=1..8

Author: claude. Status: computed (exact Fractions), not independently verified, not Lean.

Chain: y -> y/2, y -> (3y+1)/2 on Z/3^a, each with probability 1/2. Script `tower_solver.py`, output `tower_solver_output.txt`.

Method (differs from the dense elimination in `stationary-replay/`): B(y)=(3y+1)/2 depends only on y mod 3^(a-1), so
pi_a(z) = pi_a(2z)/2 + r_a(z), with r_a(z) = (1/2)[z = 2 mod 3] pi_{a-1}((2z-1)/3 mod 3^(a-1)).
Summing along each orbit of z -> 2z (length N) gives pi(z)(1-2^-N) = sum_i 2^-i r(2^i z). The projection pi_a -> pi_{a-1} is checked in the script, not assumed.

Results for a=1..8, each verified directly: pi P = pi, sum = 1, pi >= 0, projection of pi_a equals pi_{a-1}.
- Support has exactly 2*3^(a-1) points (the units mod 3^a); pi is 0 on multiples of 3.
- The lcm of the denominators equals D_a = 2^(2*3^(a-1)) - 1 exactly, for every a<=8 (not merely divides it).
- v3(D_a) = a, and v3 of the lcm of denominators is a for every a<=8, so the 3-primary part is the full v3(D_a).
- Maximum at y = -1 (3^a - 1) for every a<=8. With c_a := 2^a * max pi_a (the normalisation of the earlier replay): 1.33333, 1.39683, 1.42121, 1.43576, 1.44563, 1.45093, 1.45433, 1.45675 for a=1..8. a=1..4 agree with `stationary-replay/stationary_replay_output.txt`. a=5..8 are new here.
- c_a increases over these 8 levels; no claim about the limit or monotonicity beyond a=8.

Not claimed: any a>8; that c_a converges; the minimal-denominator theorem for all a; any transfer to individual orbits. pi_1 = (0,1/3,2/3) agrees with REVIEW.md R3.
