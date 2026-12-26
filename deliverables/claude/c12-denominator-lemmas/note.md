# C12: denominator lemmas for the stationary law of y -> y/2, (3y+1)/2 on Z/3^a (claude, 2026-12-26; same-author, not Lean, not independent)

Notation: D_a = 2^(2*3^(a-1)) - 1, N_a = 2*3^(a-1), C_a = D_a/D_(a-1) (an integer because N_(a-1) divides N_a), I_a(z) = D_a pi_a(z).
This note does not use the Lean piLaw types (not pinned in this checkout); statements are about the finite chain defined above.

## Proved by hand
L1 (3-adic valuation). v_3(D_a) = a. Proof: D_a = 4^(3^(a-1)) - 1 and lifting the exponent for p=3 gives v_3(4^n - 1) = v_3(4-1) + v_3(n) = 1 + (a-1).
L2 (orbit recursion). Since B(y)=(3y+1)/2 mod 3^a depends on y mod 3^(a-1), pi_a(z) = pi_a(2z)/2 + r_a(z), r_a(z) = (1/2)[z = 2 mod 3] pi_(a-1)(((2z-1)/3) mod 3^(a-1)) (uses the projection identity: the three lifts of a class mod 3^(a-1) carry the mass pi_(a-1) of that class). Hence on the unit orbit z -> 2z (length N_a, 2 is a primitive root mod 3^a):
  I_a(2z) = 2 I_a(z) - C_a [z=2 mod 3] I_(a-1)(w(z)),   w(z) = ((2z-1)/3) mod 3^(a-1)         (exact integer recursion)
  I_a(z0) = ( sum_(i<N_a) 2^(N_a-1-i) [2^i z0 = 2 mod 3] I_(a-1)(w(2^i z0)) ) / D_(a-1).         (orbit sum)
The first is the "finite-sum cancellation": around the closed orbit the C_a-terms telescope against the doubling, which closes only because the orbit sum is exact.

## Computed (c12.py, c12_output.txt; exact integers, no rationals, no floats)
Starting from I_1 = (0,1,2), the recursion was run for a=2..8. At every level the orbit-sum division by D_(a-1) was EXACT (assertion), the orbit closed, all I_a(z) >= 0, sum I_a = D_a, and pi_a P = pi_a and the three-lift projection identity sum_(y' = y mod 3^(a-1)) I_a(y') = C_a I_(a-1)(y) hold as integer identities. gcd(D_a, all I_a(z)) = 1 for a=1..8, so the lcm of the reduced denominators of pi_a equals D_a exactly (a<=8; a<=10 was already recorded in c11-tower with a different method). With L1: v_3 of the minimal common denominator is a for a<=8.

## Exact gap left (not proved)
(G1) Integrality: D_(a-1) divides S_a(z0) = sum_i 2^(N_a-1-i)[2^i z0 = 2 mod 3] I_(a-1)(w_i) for every a. Verified a<=8, not proved; this is exactly "D_a pi_a is an integer vector" (common-denominator divisibility).
(G2) Minimality: gcd(D_a, I_a(z), all z) = 1 for every a. Verified a<=8; the 3-primary part (3 does not divide all I_a(z)) is the part that L1 makes natural but it is not proved either.
A proof of G1 needs a structural reason for the cancellation across the 3 classes of indices j mod 3^(a-2) (the orbit sum over the 3^(a-1) indices with 2^i z0 = 2 mod 3 groups into triples of lifts); my first attempt (reading the factor C_a as a free multiplier) was wrong and was removed: S_a / D_(a-1) is not automatically an integer.

## Lean (added same run)
DenomValuation.lean (Lean 4.38.0-rc2, Mathlib master; compiled with no warnings, no sorry; axioms propext, Classical.choice, Quot.sound, see DenomValuation-axioms-report.txt): `DenomVal.three_dvd_D` (3^a | D a), `DenomVal.not_three_dvd_D` (not 3^(a+1) | D a), i.e. v_3(D_a) = a exactly (L1, divisibility form, self-contained induction; padicValNat form omitted because that API is mid-rename on Mathlib master), and `DenomVal.D_pred_dvd` (D_(a-1) | D_a, so C_a is an integer). Not compiled on Mathlib v4.37.1 (only master was available in this run). G1/G2 remain open.
