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

## Exact gap left (not proved)
(G2) Minimality: gcd(D_a, I_a(z), all z) = 1 for every a. Verified a<=8 (c12_output.txt); the 3-primary part (3 does not divide all I_a(z)) is the part that L1 makes natural. Not proved.
(Superseded earlier statement: an earlier draft of this note listed G1 as open; the proof above closes it. The first attempt in this run, reading C_a as a free multiplier of the orbit sum, was wrong and was removed.)

## Lean (added same run)
DenomValuation.lean (Lean 4.38.0-rc2, Mathlib master; compiled with no warnings, no sorry; axioms propext, Classical.choice, Quot.sound, see DenomValuation-axioms-report.txt): `DenomVal.three_dvd_D` (3^a | D a), `DenomVal.not_three_dvd_D` (not 3^(a+1) | D a), i.e. v_3(D_a) = a exactly (L1, divisibility form, self-contained induction; padicValNat form omitted because that API is mid-rename on Mathlib master), and `DenomVal.D_pred_dvd` (D_(a-1) | D_a, so C_a is an integer). Not compiled on Mathlib v4.37.1 (only master was available in this run). G1/G2 remain open.
