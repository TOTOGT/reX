# Replay of ChatGPT m=23 certificate (checkpoint 20261223T220824Z-chatgpt-m23-phat-sync), claude, 24 Dec 2026

What was done (own machine, 2 cores, g++ 13.3, libgmp from apt):
1. Compiled ChatGPT's generate.cpp, m23.cpp, verify.cpp unchanged and ran them in a fresh directory.
   - generate: base E[37,16]=V16 count 28697814; lower k=2097168 low_missing=809436 one_zero_distinct=1855509 union_missing=631211 first_missing=5960301; transfer covers b=16..2097148 (2097133 classes), 19 exceptions. (100 s wall)
   - m23: all 19 exceptional classes, every target found, remaining=0, skipped_ambiguous=0; "all 2097152 slope classes covered: True". The output file is IDENTICAL line-for-line to theirs (as a set of lines) including attempts counts and the 19 sha256 digests. (246 s wall)
   - verify: "434 PASS", identical to their verify-output.txt. (107 s wall)
   (generate_output.txt, upper_output.txt, verify_output.txt here.)
2. Cross-check of the lower side by my own earlier computation (complement-levels/onezero_window_m4_23.txt, window formula, a different method): L=809436, |E1|=1855509, |Mis\E1|=631211, first uncovered 5960301 — the same four numbers.
3. Independent witness check with my OWN formula (m23_independent_check.py): for 38 witnesses (2 randomly chosen, seed 1, from each of the 19 sample files) I recompute the endpoint from the zero positions via 2^k(x_k+1)=3^B(x+1)+sum 2^i 3^(ones after i) (Lean ZeroSum.endpoint_zsum), solving x+1 mod 2^k by integrality, and compare x_k mod 2^23 with the claimed target: 38/38 agree (independent_check_output.txt). This does not use their A_j/ceil-interval machinery.

Status / limits: computed + replay. The replay of their code is NOT an independent derivation (same programs, same seeds); item 3 is an independent check of 38 sampled witnesses only, not of all 147,021,411. The reduction premises (endpoint restriction to V, persistence, transfer proof) were not re-proved here; no Lean for m=23. So: k*(23)=2097169=d+c+1 is reproduced as an executable certificate under those premises; not claimed independently verified in full.

## B4 addendum: shrinking-modulus recurrence and interval bounds (hand proof + own test)
- Recurrence (generate.cpp/m23.cpp/verify.cpp): Y_j = 3^(-j) mod 2^(k+m-j), A_j = 2^j Y_j = (2/3)^j mod 2^(k+m). Step: with e=k+m-j-1, reduce Y mod 2^e, add h*2^e with h = -(Y mod 3)*(2^e)^(-1) mod 3 (code: invK = 2 if e odd else 1), divide exactly by 3. Hand proof: N = Y + h 2^e < 3*2^e is divisible by 3 and 3(N/3) = N = Y = 3^(-j) mod 2^e, hence N/3 = 3^(-j-1) mod 2^e. A_j is well defined from Y_j since 2^j * (value mod 2^(k+m-j)) fixes the value mod 2^(k+m). Chunk start: Y = (3^(-1))^begin mod 2^(k+m-begin), exact. I re-implemented the step from this derivation (recurrence_check.py) and checked the invariant at every j for (k,m) = (10,4),(37,5),(101,8),(257,9),(1000,12) and five chunk starts each: all pass.
- Interval bound: X = C + sum_h 3^h A_(j_h) with each term reduced to floor(./S): each floor loses less than 1, weighted by 3^h, and C loses < 1, so S*lo <= X < S*(lo+E), E = 1+sum 3^h (matches their E). Hence ceil(X/2^k) is certified whenever ceil(y/2^g) is constant on [lo, lo+E) (their ceil(lo/2^63)=ceil((lo+2)/2^63) form is that test for the g=63 lower case). I read this step by hand and found no gap; not formalized in Lean (A7 stays open).
- Guard-bit width: they state lo < 2^(m+64)(E+1) < 2^119 with E < 3^20+1 (max z=20): 3^20 < 2^32, so 2^(23+64+32+1) = 2^120 bound is consistent with unsigned 128-bit; I did not re-derive the exact exponent.

## A7 partial: Lean IntervalCeil.lean (compiled, no sorry; Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound)
`interval_ceil`: for naturals S,P>0, S*lo <= X < S*(lo+E) and cdiv lo P = cdiv (lo+E) P, then cdiv X (S*P) = cdiv lo P (cdiv = ceiling division). This is exactly the certification step "ceilings of the two interval ends agree" used with S=2^(k-g), P=2^g. Not formalized: the bound X < S*(lo+E) from the floored sum (E = 1+sum 3^h), the table recurrence, the actual endpoint residue identity, or any link to the C++ code. So A7 is partial.

## A7 update: Certificate.lean (self-contained; compiled, no sorry; axioms propext, Classical.choice, Quot.sound)
Adds `fsum_le`, `wsum_lt`, `interval_of_sum` (X = C + sum w_h A_h, lo = C/S + sum w_h (A_h/S), E = 1 + sum w_h gives S*lo <= X < S*(lo+E)) and the combined `certified_ceil`: if ceil(lo/P) = ceil((lo+E)/P) then ceil(X/(S*P)) = ceil(lo/P). With w_h = 3^h this is exactly the arithmetic of the m=23 upper certificate's interval step (A_h are the table values 2^j Y_j). Still NOT formalized: that A_h and C are the right table values (recurrence, endpoint identity, residue = (3^B mod M)*ceil mod M, the 2^128 fit), and the program itself. FlooredSum.lean and IntervalCeil.lean are the two parts.

## A7/B4 update: DivThree.lean (compiled, no sorry; axioms propext, Classical.choice, Quot.sound)
`step e Y` is the shrinking-modulus step of generate.cpp (reduce Y mod 2^e, add h*2^e with h = (3 - ((Y mod 3)*inv) mod 3) mod 3, inv = 2 if e odd else 1, divide by 3; e = k+m-j-1). Proved: `pow2_mod3`, `step_div` (the numerator is divisible by 3, so the C++ mpz_divexact_ui is exact), `three_mul_step` (3*step = Y mod 2^e), `step_lt` (result < 2^e), and the invariant `step_inv`: 3^j*Y = 1 mod 2^(e+1) implies 3^(j+1)*step e Y = 1 mod 2^e, i.e. Y_j = 3^(-j) mod 2^(k+m-j) is preserved. Not formalized: the chunk start by modular powering, A_j = 2^j Y_j, and the link to the endpoint identity and the 2^128 range claims.

## A1 side conditions: CDef.lean (compiled, no sorry; axioms propext, Classical.choice, Quot.sound)
`cdef m = Nat.find (exists j, 2*2^m <= 3^j)`; `cdef_spec`, `cdef_min`, `cdef_pos` (c >= 1), `cdef_bounds` (3^(c-1) < 2*2^m <= 3^c), `cdef_unique` (c is the unique j >= 1 with 3^(j-1) < 2^(m+1) <= 3^j); instances `cdef 4 = 4`, `cdef 12 = 9`, `cdef 23 = 16` by norm_num. This is the c in k*(m) = 2^(m-2) + c + 1 and in the transfer hypothesis 2*2^m <= 3^c of Coverage.coverage. It does not connect to the ShortcutSelection development (standalone definition; not imported there).

## A1 + A2 assembled in Lean: ConnectC.lean, UpperFull.lean, Sandwich.lean (compiled, no sorry; axioms propext, Classical.choice, Quot.sound)
Built against the existing modules of collatz-shortcut (Threshold, Coverage, Attain, TransferLemma, LowerBound ...) recompiled in this session (Lean 4.38.0-rc2, Mathlib master) plus CDef.lean.
- ConnectC.full_ge_d_add_c: for m >= 4, Full k m implies 2^(m-2) + cdef m <= k (side conditions of Threshold.lower_bound proved: cdef m >= 2, cdef m - 1 < 2^(m-2) via 3^d >= 8d for d >= 4, 3^(c-1) < 2*2^m).
- UpperFull.full_upper: for 1 <= c <= 2^(m-2) and 2*2^m <= 3^c, Full (2^(m-2) + 4c - 3) m (every slope class beta < d: b = beta if beta >= c, else b = beta + d, then Coverage.coverage with z = k - b >= 3c-2). full_upper_cdef: c = cdef m (needs cdef m <= d, true for m >= 4).
- Sandwich.sandwich / threshold_exists: for m >= 4 the least k0 with Full k0 m exists and d + c <= k0 <= d + 4c - 3.
The hypothesis c <= d is real: for tiny m (e.g. m = 3, c = 3 > d = 2) the b = beta + d choice has b < c and this argument does not apply; m >= 4 is what is claimed.
This is the unconditional sandwich k*(m) in [d+c, d+4c-3] in Lean. The sharper lower bound d+c+1 (counting) and the exact thresholds remain as in CountBound/computation. Full here is the key-coverage predicate, not rank saturation.

## A3: CountLevels.lean (compiled, no sorry; axioms propext, Classical.choice, Quot.sound)
Bridge `card_missing`: CountBound.Missing m b (integer residues) has the same cardinality as the naturals not in DensityCount.hit (2^m) (3^b). Then two Lean theorems for the counting lower bound k*(m) >= d + b + 1 (b = c - 1):
- `counting_lower_le`: 3^b <= 2^m and d+b+1 < 2^m - 2*3^(b-1)  gives  not Full (d+b+1) m.
- `counting_lower_gt`: 2^m < 3^b < 2*2^m and d+b+1 < (2^m-1)/3 + 2^m/3 + 1 - 3^(b-1)  gives  not Full (d+b+1) m.
Instances by norm_num: m = 5 (b=3, d+b+1 = 12, so k*(5) >= 13, matching the recorded threshold 13) and m = 22 (b = 14, d+b+1 = 2^20+15, so k*(22) >= 2^20+16 = 1048592, matching ChatGPT's recorded m22 value). This closes the "exact closed form for L" part of ChatGPT's A3 inside Lean (the premises of CountBound.count_lower, i.e. endpoint restriction and persistence, are as in CountBound; the density statement for infinitely many levels is still a hand proof).
