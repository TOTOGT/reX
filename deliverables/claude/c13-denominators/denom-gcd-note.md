# C13 extension: minimal denominator of pi_a is exactly D_a for a=2..12 (claude, exact integers)

Status: computed (exact Python integers), not Lean, not independently verified by another party.

Setup: chain y -> y/2, (3y+1)/2 on Z/3^a; D_a = 2^(2*3^(a-1)) - 1; n_a(z) := D_a * pi_a(z) (an integer).
Hand-derived recurrence (stationarity pi(z) = pi(2z)/2 + r(z), r(z) = [z = 2 mod 3] pi_{a-1}((2z-1)/3)/2, using the marginal pi_a -> pi_{a-1}):
  n_a(2z) = 2 n_a(z) - [z = 2 mod 3] * (D_a/D_{a-1}) * n_{a-1}(w(z)),   w(z) = (2z-1)/3 mod 3^(a-1).
Units mod 3^a are a single doubling cycle of length N = 2*3^(a-1). The seed n_a(1) is sum_i 2^(N-i-1) (...) divided exactly by D_a (divisibility asserted).
Consequence (denominator) : lcm of reduced denominators of pi_a = D_a / gcd(D_a, all n_a(z)); and D_a is a common denominator (pi(z)*D_a is an integer: the seed division is exact at every level checked and the recurrence is integral; that exactness for all a is the observation (cycle identity pi(z)(2^N-1) = sum of integer-weighted terms from level a-1, by induction), not re-proved formally here). So lcm | D_a; equality iff gcd(D_a, all n_a(z)) = 1.

Self-checks inside the script, every level: the orbit closes (n returns to its seed after N steps), sum_z n_a(z) = D_a, seed division exact. a=1 base n_1 = (0,1,2).

Result (denom_gcd.py 12 11, output denom_gcd_output.txt, 106 s): for a=2..12, gcd(D_a, n_a(z)) over visited units is 1 (at z=1 alone for a=2,5..12; a=3 and 4 need 3 and 5 units because 7 | n(1)). Hence the lcm of denominators is exactly D_a for a<=12. At a=11,12 (new; earlier record to a=10) one pi_a(z) already has denominator exactly D_a. 
Extends C13/c11-tower (a<=10) by a=11,12; matches those for a<=10.

Not claimed: any a>=13; the all-a theorem (still open: needs gcd(D_a, n_a(z)) = 1 for some z for all a); anything about orbits. The a=13 level was not run (needs the full level-12 table, ~15 GB).

## Extension to a=13 (denom_disk.py 13; output denom_disk_a13_output.txt; ~17 min)
Streaming variant: levels <=11 in memory, level 12 numerators written to disk (15.7 GB, deleted afterwards), level 13 streamed with random-access lookups. Self-checks passed at level 12 and level 13: orbit closes (n returns to its seed after N = 1062882 steps), sum_z n_13(z) = D_13 = 2^1062882 - 1, seed division exact. Result: gcd(D_13, n_13(1)) = 1, so pi_13(1) already has denominator exactly D_13 and the lcm of denominators of pi_13 is exactly D_13. Also sanity: denom_disk.py 11 reproduces the in-memory result (gcd 1). 
So the exact minimal common denominator equals D_a for a=2..13. Not claimed: a>=14 (level-13 table would be ~140 GB), the all-a theorem, anything about orbits. Same author, no independent party.
