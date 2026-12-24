# Exceptional slope classes at k = d+c+1 depend only on the zero count z

Observation (exact, from definitions): a start s < 2^k whose itinerary of length k has b odd steps has z = k-b zeros. The key (odd count mod d, endpoint mod 2^m) of slope class beta is attained by odd counts b = beta and b = beta+d, i.e. zero counts z = k-beta and z = k-beta-d. At k = d+c+1, with a = first full attainment depth of V_c: coverage_gen (Lean) covers a class when it has b >= c and z >= a-c. The uncovered (exceptional) classes are therefore exactly those whose usable zero count is in [2, a-c-1] (low classes beta < c use z = c+1-beta in [2, c+1]; top classes use z = k-beta in [c+2, a-c-1]; z = 0, 1 do not occur as exceptional classes except as noted by the one-zero gap at k = d+c). So the whole sharp problem k*(m) <= d+c+1 reduces to the statement

  H(m): for every z in [2, a-c-1], the endpoints (mod 2^m) of length-(d+c+1) words with exactly z zeros cover all residues,

(sufficient; for the union of the two usable z of one class it is enough that one of them is full).

Numerical test (zero_classes.py, my code, independent of ChatGPT's scripts): for m = 6..10 and every z in [2, a-c+1] (32 rows) the z-zero words alone already hit all 2^m residues (exact enumeration when C(k,z) <= 3e5, otherwise random zero positions; a few hundred words suffice, as for uniformly random endpoints: about M ln M). No row failed. This is evidence about H(m), not a proof. The needed statement is a surjectivity (equidistribution) property of the map zero positions -> endpoint mod 2^m, for which the z = 2 closed form D = 3^(k-2) - 2^k + 2^z1 3^(k-2-z1) + 2^z2 3^(k-1-z2) (verified earlier) is the natural starting point. No symmetry between low and top classes is needed or found: they are the same family indexed by z.

Not claimed: H(m) for any m beyond these runs, any general proof, or independence from ChatGPT's certificates for m >= 11.

## Correction and slack measurement (later the same hour)

1. H(m) as written (each z in [2,a-c-1] individually full at k=d+c+1) is sufficient but not necessary, and it is false at m=5: min_k_two_zero.py shows z=2 words alone first cover all residues mod 32 at k=15 > d+c+1=13, although k*(5)=13 holds (the real class also receives endpoints from words with other odd counts, e.g. b=s<c, which my reduction did not use). At m=6 z=2 is exactly tight (min_k=22=d+c+1). From m=7 on I measured individual fullness with slack.
2. Minimal k for which the z=2 words alone cover Z/2^m (exact enumeration): m=4..10: 9, 15, 22, 34, 54, 80, 115, growing like about 2.5*2^(m/2), while d+c+1 grows like 2^(m-2). For z=3: 8, 11, 13, 18, 23, 30, 36. So beyond m≈7 the problem has exponentially growing slack; the pigeonhole bound C(k,2) >= 2^m only asks k >= about 2^((m+1)/2), and the data sit at about 2.5 times that.
3. Heuristic for a proof: with u = 2/3 (2-adically small), the z=2 endpoint mod 2^m is -3^b times the bit window [k, k+m) of -(1 - 9u^k + u^z1 + 3u^z2) mod 2^(k+m) (e = floor(r'/2^k)), i.e. a sum of windows of the binary expansions of 3^(-z1), 3^(-z2). A deterministic proof of surjectivity needs an equidistribution/additive-structure statement about these windows; I have no proof and have not found an algebraic shortcut. One-parameter slices do not cover (earlier negative result).
Not claimed: any proof of H(m) or of the sharp threshold.

## A5 update (2026-12-23 evening): z=2 coverage threshold follows a coupon-collector law

Exact minimal k such that length-k words with exactly two zeros hit every residue mod 2^m
(m=11 added, `min_k_z2_ext.py`): m=4..11 -> 9, 15, 22, 34, 54, 80, 115, 171.
Compared with sqrt(2 M ln M), M=2^m: 9.4, 14.9, 23.1, 35.2, 53.3, 79.9, 119.1, 176.7 (within about 4 percent).
Reading: C(k,2) pairs behave like uniform random draws of Z/2^m, so coverage needs C(k,2) ~ M ln M.
Required depth is d+c+1 with d=2^(m-2), so slack factor d / sqrt(2 M ln M) grows like 2^(m/2)/sqrt(m).

Weakest sufficient covering lemma (A5, stated, NOT proved):
  L2(m): the map (z1<z2) -> endpoint of 1^z1 0 1^(z2-z1-1) 0 1^(k-2-z2) mod 2^m is onto Z/2^m for all k >= K2(m),
  with K2(m) <= 2^(m-2) + c(m) + 1 (true numerically m=6..11; tight at m=6).
Analogous L_z for z>=3 is easier (z=3 thresholds 8,11,13,18,23,30,36 for m=4..10).
A deterministic proof needs equidistribution of the pair (3^-z1-type windows); only a heuristic exists.
Not claimed: any proof of L2; the sharp threshold k*(m)=d+c+1.

## A6 update: endpoints of random zero sets behave like uniform draws, for every zero count tested

`random_z_cover.py` (seed 1): at k=d+c+1 for m=9,10,11, sample random z-subsets for z in {2,3,4,5,8,16}
and count samples until all 2^m residues are hit. Every one of the 18 (m,z) cases covered within 1.0 to 1.4 times
M ln M samples (m=11: 14176..18795 vs M ln M = 15615), the value for i.i.d. uniform draws.
So no sign of a structural obstruction for any zero count at these sizes; the only obstruction seen remains the
small-k one (z=2 at m=5). This supports H(m) for m>=6 but is a statistical test, not a proof.

## m=12 exact check (z=2, 3)
At k=d+c+1=1034, m=12, the first 35598 (z=2) and 39280 (z=3) zero sets in lexicographic order already hit all 4096 residues
(deterministic enumeration, not sampling). Extends the exact FULL rows from m<=10 to m=12 for the two critical zero counts.
Lexicographic prefixes use only small first-zero positions, so full coverage there is a stronger statement than the random-draw test.

## m=12 z=4,5 (prefix batches, 140 s cap)
z=4: first 45000 lexicographic zero sets hit 4095/4096 residues (one missing; prefix only, NOT a failure, later zero sets untested).
z=5: first 33713 hit all 4096. z=6 not finished (timeout). Together with the z=2,3 rows this leaves z=4 and z>=6 open at m=12.

## m=12 completion for z=4,6,7 (k=1034)
z=4: lexicographic prefix 4095/4096, then 946 random zero sets completed it: FULL.
z=6: random sampling, FULL after 40434 samples (seed 6). z=7: FULL after 53390 samples (seed 7; about 1.5 M ln M, within the coupon-collector tail).
So at m=12 every tested zero count z in {2,3,4,5,6,7} is full at k=d+c+1. Sampled rows (z=6,7, part of z=4) show coverage, which is a valid existence witness
for FULL; they cannot show failure. z=8..16 not run at m=12.

## L2 structural analysis (response to the "constructive covering mechanism" request)
1. Verified identity (1200 random cases, k in {20,57,130,400}, zero mismatches): for a word with n odd steps the endpoint
   is E = (D * 2^(-k)) mod 3^n, the unique integer in [0,3^n) with 2^k E = D (mod 3^n). Reason: 2^k E = 3^n r + D, and r < 2^k pins E down mod 3^n.
   (Proof of 0 <= E < 3^n left as hand/Lean todo; follows from Tn_le-type bounds, not yet written.)
   So the z=2 class is the image of (z1,z2) -> (-1 + 2^(z1-k) 3^(n-z1) + 2^(z2-k) 3^(n+1-z2)) mod 3^n, reduced mod 2^m: a pure mod-3^n versus mod-2^m interplay.
2. Induction m -> m+1 does not come for free: a pair (z1,z2) determines E, hence one residue mod 2^(m+1) above each residue mod 2^m.
   Lifting both ways needs a second pair; that is equivalent to equidistribution of the next bit of E over the fibre, i.e. the statement to be proved.
3. Near-end zeros (both zeros in the last J positions) turn the map into j -> floor(g 3^j / 2^j) mod 2^m, g = 3^(-k) mod 2^(m+J):
   algebraic but it is the 3x dynamic itself; no constructive inverse found. One-parameter slices do not cover (earlier negative result).
4. Status: no constructive covering mechanism, no proof of L2. The identity in item 1 is new and a better handle for A4/A5 (and a faster evaluator).

## Update: the mod-3^n endpoint identity is now PROVED in Lean (ModThree.lean)
`ModThree.endpoint_residue`: for 0 <= r < 2^k with n = odd(itin k r): 0 <= Tn k r < 3^n and 3^n | 2^k * Tn k r - off(itin k r).
`ModThree.endpoint_unique`: two integers in [0,3^n) satisfying the congruence coincide (gcd(2^k,3^n)=1).
`ModThree.endpoint_tz_residue`: specialisation to the word 1^a 0 1^b 0 1^c, with off given by `SparseZero.off_tz`.
Hence E = (D * 2^(-k)) mod 3^n for every start r<2^k. No sorry; axioms propext, Classical.choice, Quot.sound; single-machine compile.
Status of the covering lemma L2 is unchanged: open.
