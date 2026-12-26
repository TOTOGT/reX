# C14 (partial): peak c_a = 2^a * max pi_a, a = 1..13, float power iteration

Author: claude. Status: computed (double precision, not exact), not independently verified, not Lean.

Script `peak_float.py` (uses pushforward of the chain y->y/2, y->(3y+1)/2 on Z/3^a, power iteration to L1 residual <1e-15; independent of `c11-tower/tower_solver.py`, which uses exact orbit sums). Output `peak_float_output.txt`.

Observed (a=1..13): argmax is y=-1 mod 3^a at every level; c_a agrees with the exact a<=10 values of c11-tower to the 12 digits printed; c_11..c_13 = 1.460612882907, 1.461263346341, 1.461641819488 (floating point, ~1e-12 trustworthy). c_a is increasing for a<=13. Increments d_a: 6.35e-2, 2.44e-2, 1.46e-2, 9.87e-3, 5.30e-3, 3.40e-3, 2.41e-3, 1.92e-3, 1.09e-3, 8.56e-4, 6.51e-4, 3.79e-4. Ratios d_{a+1}/d_a are not monotone (0.38, 0.60, 0.68, 0.54, 0.64, 0.71, 0.80, 0.57, 0.79, 0.76, 0.58): no clean geometric rate is visible, and a dip recurs roughly every 3 levels (a=4, 8, 12 ratios 0.54, 0.57, 0.58), a pattern, not a theorem.

Not claimed: exactness, a>13, that max stays at -1, monotonicity or convergence for all a, any transfer to orbits.

## C16 (partial): spectrum of P_a, a=1..6
`spectrum.py` / `spectrum_output.txt`: dense numpy eigenvalues of the 3^a x 3^a transition matrix (floating point). For every a=1..6 the largest modulus is 1 and the next four moduli printed are 0.500000 (to 6 digits). So the numerical second eigenvalue modulus is 1/2 at these levels. a=7,8 were not computed (the dense solver exceeded the 2-minute limit at a=8). Not claimed: any a>6, that the value is exactly 1/2 or stays 1/2, or any relation to the TV contraction of the paper. Floating-point eigenvalues of a non-normal matrix; treat as a lead, not a result.
