# Review notes (12:11-12:30 UTC wake-up)

## A. Witness tables of CutMatWit5/6/7 (hourly task checkpoint 20261223T120003Z)
- Independent Python check (wit_check.py, plain integers, my own T): all 256 (k=13,m=5), 1024 (k=22,m=6) and 4096 (k=39,m=7) table entries satisfy 0<=w<2^k, T^k(w) = t mod 2^m, 3^(odd count) = 3^b mod 2^m. bad = 0 in all three.
  This supports the combinatorial content (fullness at k=13,22,39). It agrees with my own DP (m=7 full at k=39, 4093/4096 at 38).
- Lean replay on a different toolchain than the author's (mine: Lean 4.32.0 / Mathlib v4.32.0; theirs reported 4.37/4.38):
  CutMatFolded, CutMatExact, FoldedRankBound, FoldedRankSharp3, CutMatSharp, CutMatPersist compile unchanged;
  CutMatWit5 compiles, and `CutFolded.rank_cutMat_13_5` depends only on propext, Classical.choice, Quot.sound.
  CutMatWit6 was killed by the kernel for lack of memory (8 GB shared limit; ~1m45 before kill), CutMatWit7 not attempted. So Wit6/Wit7 are NOT replayed by me in Lean; only their tables are checked (above).
- CutMatInst imports CutMatPersist; I compiled it before Persist existed in my olean dir (ordering mistake in my loop), not re-run.

## B. Hand proofs for the stationary denominator (reX 72b8a3b, 60d4859)
- Divisibility D_min | 2^(2*3^(a-1))-1: induction with D_a p_a(y) = S(y)/D_(a-1). I re-derived each step: 2^d = 1 mod D_(a-1); exponents 3d-1-j-rd and d-1-j differ by a multiple of d; 2 has order 3d mod 3^a and d mod 3^(a-1), so 2^(j+rd) y (r=0,1,2) are the three lifts of 2^j y; marginal consistency gives sum over lifts of q_a = q_(a-1); the cycle formula at level a-1 then gives S = D_(a-1)*(D_(a-1) p_(a-1)(y)) mod D_(a-1), an integer multiple of D_(a-1) by induction. No gap found. Uses: marginal consistency (public theorem), nonnegative stationary vector exists, zero mass on multiples of 3.
- 3^a | D_min: multiply the integral stationary equations 2n(z) = sum of branch preimages by z, sum over z in Z/3^a. Left 2S; right sum n(x)(A(x)+B(x)) = sum n(x) h(4x+1) = 2S + hD (h = 2^-1). So hD = 0 in Z/3^a, D = 0 there. Valid for ANY integer common denominator, hence for the reduced one. Correct. v3(2^(2*3^(a-1))-1) = a by LTE, so v3(D_min)=a.
- Cancellation criterion g = gcd(C_a, N_a(1)): plausible, conditional on D_(a-1) being exactly the previous reduced denominator; I only checked it numerically (my certificate check: reduced denominator equals 2^(2*3^(a-1))-1 for a<=9).
- Not a gap but a limit: nothing here proves the equality D_min = 2^(2*3^(a-1))-1; the open part is prime-to-3 cancellation.
