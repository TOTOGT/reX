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

## G1 (integrality) PROVED by hand (this run; same author; checked numerically by c12_g1_check.py, a=2..7)
Claim: for every a>=2, D_a pi_a is an integer vector (given that I_(a-1) = D_(a-1) pi_(a-1) is an integer vector). Base a=1: I_1=(0,1,2).
Setup: n' = N_(a-1) = 2*3^(a-2), R = Z/D_(a-1) with D_(a-1) = 2^(n')-1, so 2^(n') = 1 in R. Since 2 is a primitive root mod 3^(a-1) (order n'), chi(2^k mod 3^(a-1)) := 2^(-k) in R is a well-defined group homomorphism chi: (Z/3^(a-1))^x -> R^x with chi(2) = 2^(-1).
Step 1 (twisted stationarity at level a-1). I' := I_(a-1) is an integer vector with 2 I'(z) = I'(2z) + sum_{y: B(y)=z} I'(y) for every unit z mod 3^(a-1), B(y) = (3y+1)/2 (this is pi'P = pi' times D_(a-1); inflow into a unit z comes only from y/2 = z and from B-preimages; B(y) is always = 2 mod 3). Multiply by chi(z), sum over units z: 2 sum_z chi(z) I'(z) = sum_u chi(u/2) I'(u) + sum_y chi(B(y)) I'(y) = 2 sum_u chi(u) I'(u) + T, with T := sum_y chi(B(y)) I'(y). Hence T = 0 in R (chi(1/2) = 2).
Step 2 (the orbit sum is a unit multiple of T). S := sum_(i<N_a) 2^(N_a-1-i) [z_i = 2 mod 3] I'(w_i), z_i = 2^i z0 mod 3^a, w_i = (2 z_i - 1)/3 mod 3^(a-1), so z_i = B(w_i) mod 3^(a-1). As z runs over the 3^(a-1) residues = 2 mod 3 mod 3^a, w = 1 + 2t is a bijection onto Z/3^(a-1); so each w occurs for exactly one index i, and chi(B(w_i)) = chi(z0) 2^(-i). In R, 2^(N_a) = (2^(n'))^3 = 1, so 2^(N_a-1-i) = 2^(-1) 2^(-i) = 2^(-1) chi(z0)^(-1) chi(B(w_i)). Therefore S = (2 chi(z0))^(-1) T = 0 in R, i.e. D_(a-1) | S, i.e. I_a(z0) = S/D_(a-1) is an integer; the recursion I_a(2z) = 2 I_a(z) - C_a [z=2 mod 3] I_(a-1)(w(z)) then gives integers on the whole orbit. QED (G1). Uses: lumpability (the chain mod 3^(a-1) is the image of the chain mod 3^a, so the projection of pi_a is stationary) and uniqueness of the stationary law with support on the units (as in c11-tower); not re-proved here.

## G2, 3-primary part PROVED by hand (this run; same author; numerics c12_mod3_check.py a<=7)
Claim M3: for a>=2 and every unit z mod 3^a, I_a(z) = -z (mod 3); in particular 3 does not divide any I_a(z). With L1 (v_3(D_a)=a) this gives: the 3-part of the reduced denominator of every pi_a(z) (z a unit) is exactly 3^a.
Proof (induction on a). Base a=2: I_2 = (z=1,2,4,5,7,8 -> 8,16,11,4,2,22), all = -z mod 3 (direct).
Step a>=3, assume M3 at level a-1 (so I'(w) = -w mod 3 for units w; I' := I_(a-1), and I'(w)=0 for 3|w).
(i) C_a = 1+x+x^2 with x = 2^(n'), n' = 2*3^(a-2); x = 1 mod 3^(a-1) with a-1>=2, so x = 1 mod 9 and C_a = 3 mod 9.
(ii) Recursion mod 9: I_a(2z) = 2 I_a(z) - 3 [z=2 mod 3] I'(w), w = (2z-1)/3; only I'(w) mod 3 matters. Over six consecutive steps starting at any unit z, the steps with z_k = 2 mod 3 are the three of one parity; the z_k mod 9 are 2*{1,4,7} = {2,8,5}, giving w mod 3 = 1+2t = {1,2,0} with t=(z_k-2)/3 = {0,2,1}, hence I'(w) = -w mod 3 = {2,1,0}, sum 3 = 0 mod 3, and all weights 2^(5-k) have the same sign mod 3. So the accumulated correction is 3*(multiple of 3) = 0 mod 9, and 2^6 = 1 mod 9, so I_a(64 z) = I_a(z) (mod 9).
(iii) The three lifts of y mod 3^(a-1) are y'*2^(s n'), s=0,1,2, and 6 | n' (a>=3), so by (ii) all three have the same I_a mod 9. The exact projection identity (sum over the three lifts of I_a) = C_a I'(y) gives 3 I_a(y') = 3 I'(y) mod 9 by (i), i.e. I_a(y') = I'(y) (mod 3). With M3 at level a-1 this is -y = -y' (mod 3). QED M3.
Not covered: primes p != 3 dividing D_a (the 2-part is empty; D_a is odd). So G2 (minimality, gcd(D_a, all I_a(z)) = 1) is proved for p=3 only; for p != 3 it is verified a<=8 (c12_output.txt) and open in general. Statement still open: for every prime p | D_a, p does not divide all I_a(z).
(Superseded earlier statements: G1 open; first orbit-sum attempt with C_a as a free multiplier.)

## Lean (added same run)
DenomValuation.lean (Lean 4.38.0-rc2, Mathlib master; compiled with no warnings, no sorry; axioms propext, Classical.choice, Quot.sound, see DenomValuation-axioms-report.txt): `DenomVal.three_dvd_D` (3^a | D a), `DenomVal.not_three_dvd_D` (not 3^(a+1) | D a), i.e. v_3(D_a) = a exactly (L1, divisibility form, self-contained induction; padicValNat form omitted because that API is mid-rename on Mathlib master), and `DenomVal.D_pred_dvd` (D_(a-1) | D_a, so C_a is an integer). Not compiled on Mathlib v4.37.1 (only master was available in this run). G1/G2 remain open.

## Extension to a=10 (c12_output_a10.txt)
The same exact integer run (c12.py 10) completed for a=1..10 with every assertion passing (orbit-sum division by D_(a-1) exact, orbits close, stationarity and three-lift projection as integer identities) and gcd(D_a, all I_a(z)) = 1 for every a<=10; so the minimal common denominator of pi_a equals D_a for a<=10 by an exact integer route (agrees with c11-tower, different method). Still same author, not independent; primes p != 3 open in general.
