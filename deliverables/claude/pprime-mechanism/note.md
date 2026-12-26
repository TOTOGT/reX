# P' fullness: first mechanism tested and rejected (own code, mech.py)

Goal: show for every (a mod h, t mod h) that two itineraries of the same length k with the same odd count b (same fibre a) have endpoints t and t+h mod 2^m (h = 2^(m-1)).

Mechanism A (flip the top bit, r' = r + 2^(k-1)): r and r' share the first k-1 steps; at step k the values differ by 3^(b') (odd), so their last parities differ; hence their odd counts differ by exactly 1 (a' = 3a). Verified exhaustively: m=5,k=12: all 2048 r with bit k-1 = 0 give a different odd count; m=4,k=10: all 512. So top-bit perturbation never stays inside a fibre; it relates the neighbouring fibres a and 3a. Rejected for P'.

Observation B (no mechanism, only data): m=5, k=12: 116 realized fibre pairs (b, t), (b, t+h); the best 2-adic valuation of r - r' among sampled realizing pairs is spread over 0..8 (mostly 5..8), no uniform structure; m=4, k=10: 48 pairs, same picture. So pairs realizing P' are not given by a fixed-position perturbation.

Status: P' fullness for all k >= K(m) is still unproved. Possible next mechanisms (untested): perturb two bits whose effects cancel in the odd count; use the U7 construction with two different 2-adic windows h and h + 2^(m-1) (needs the same b1 and the same n: windows of y at position n are fixed by n, so different t at the same (b1,n) means different position p - one needs two positions p, p' with the same n, impossible; instead vary b1 by a multiple of the order o, i.e. b1' = b1 + o, which changes N = 3^b1 but not a = 3^b mod 2^m; then k differs and one must pad with leading even steps (r -> 2r) which preserves keys).
Not claimed: any proof.

## Second mechanism (wake-up 14:27 UTC): same-popcount swap (Hamming distance 2)
Family: r' = r with one 1-bit and one 0-bit exchanged (same odd count b, same slope a). Test (fam2.py, own code, exhaustive over r < 2^k and all swap pairs): is every P' class (b mod 2^(m-3), t mod 2^(m-1)) realized by some swap pair whose endpoints differ by exactly 2^(m-1) mod 2^m?
Result: m=5, k=11,12,13: 64/64 classes; m=6, k=15,16,17: 256/256 classes (k=15 is the P'-fullness threshold found earlier). m=4, k=8 (threshold): 14/16, so the swap family alone is NOT enough at the exact m=4 threshold (fine-grained fibre count also shows 24/32 there). At the finer granularity (b mod 2^(m-2)) coverage is 104/115 for m=5 k=11 and 362/388 for m=6 k=16, so the family is not uniformly sufficient; only the coarser P' classes are all hit.
Status: an empirical, not proved, candidate family. No formula yet for the endpoint difference of a swap (it depends on positions i<j and on the number of odd steps between them, through powers of 3 and 2). Not tested at m=7 (needs C; 2^23 x k^2). Not claimed: any proof.
Next: derive the endpoint-difference formula for a swap, T^k(r')-T^k(r) = 2^(-k) * 3^(b_j)... (positions i,j and the counts of odd steps after each), and see which (i,j,counts) give the difference h mod 2^m; then check the b1/b1+ord U7 variant only if the swap algebra fails.

## CORRECTION (14:45 UTC): the swap results above were wrong
fam.py, fam2.py and swapcov.c swapped binary digits of r and used popcount(r) as the odd count. That is not the shortcut-map itinerary: bit i of r is not the parity of T^i r (the parity vector is a different bijection of [0,2^k)). Evidence: those scripts gave P' sizes (e.g. 256 at m=6 k=14, 1024 at m=7 k=22) that disagree with the exact values (248, 1006), which python brute force using the true orbit parities reproduces. The earlier "64/64, 256/256, 1024/1024" statements are retracted; the checkpoint 20261223T142834Z summary is superseded by this note.
Corrected test (swapcov2.c): swaps in PARITY-VECTOR space (eps bit i = parity of T^i r, endpoint tabulated by eps), P' sizes now match exactly. Results (P' classes covered by a 1/0 exchange pair with endpoints differing by 2^(m-1)):
m=4 k=7 12/13, k=8 16/16; m=5 k=10 51/62, k=11 64/64; m=6 k=14 241/248, k=15 255/256, k=16 256/256; m=7 k=22 971/1006, k=23 1020/1024, k=24 1024/1024.
So the swap family covers P' once k is about one above the P' threshold K(m) (m=6: 16 vs 15, m=7: 24 vs 23; m=4,5: exact). Empirical only; no endpoint formula and no proof; m=8 not run (the m=8 k=31 C job overflowed 64-bit and was killed).

## Closed form for the endpoint (wake-up 15:07 UTC; verified by formula.py, 0 mismatches: m=5 k=11, m=6 k=12, m=4 k=13, all itineraries)
For an itinerary with ones at positions n_1<...<n_b (0-indexed, eps_i = parity of T^i r), r in [0,2^k):
  u = -sum_{j=1..b} 3^(-j) * 2^(n_j)  (mod 2^(k+m)),  r = u mod 2^k,  T^k r = -3^b * floor(u / 2^k)  (mod 2^m).
(Derivation: T^k r = (3^b r + S)/2^k with S = sum 3^(b-j) 2^(n_j); r is the unique residue mod 2^k with 3^b r = -S; lifting to mod 2^(k+m) gives u, and the top m bits w of u satisfy T^k r = -3^b w mod 2^m.)
Consequence: the key of an itinerary is (b, w) up to the bijection w -> -3^b w, where w = bits k..k+m-1 of u. A P' class needs two itineraries with the same b and windows w, w' with w' - w = h = 2^(m-1) mod 2^m (since -3^{-b} h = h mod 2^m for odd 3^b).
So P' fullness is the statement: for every b mod 2^(m-2) (up to the reduction) and every w mod h there are two itineraries of length k, same b mod 2^(m-2), whose u-windows differ by exactly 2^(m-1). The window depends on the carry from the low k bits, which is why swaps have no clean difference formula: exchanging a 1 at i with a 0 at j changes u by -3^{-j'}2^j + ... over a re-indexed tail, and the floor is carry-sensitive.
Status: reformulation only (verified numerically); no proof of P' fullness; swap coverage remains an empirical observation.

## Restricted swap families (wake-up 15:17 UTC; swapcov3.c, parity-vector space, P' sizes exact)
mode 0 = any 1/0 exchange; mode 1 = move only the HIGHEST one (to any zero position, up or down); mode 2 = move only the LOWEST one. Classes of P' covered (endpoints differ by 2^(m-1), same odd count):
m=5 k=11: 64 / 54 / 38; k=12: 64 / 63 / 63.  m=6 k=16: 256 / 250 / 228; k=18: 256 / 256 / 256.  m=7 k=24: 1024 / 1014 / 988; k=26: 1024 / 1024 / 1024.
So a single-one move already covers all of P' by k = K(m)+3 (m=6: 18, m=7: 26) while at k = K(m)+1 about 1-4% of classes still need a general exchange. Empirical. In the u-window form moving the highest one n_b to n' changes u by -3^(-b) 2^(n_b)(2^(n'-n_b) - 1); a proof would need to show this change can put exactly 2^(m-1) into the window for every class, which depends on carries from the low part; not done.
Not claimed: a proof, or behaviour for m>=8 (not run).

## Displacement scan for the highest-one move (wake-up 15:28 UTC; hmove.py, hmove_output.txt)
For each displacement d (new position of the highest one minus old), the number of P' classes realized: m=4 k=10 (16 classes): d from -9 to +3, each realizing 4..14 classes; m=5 k=13 (64 classes): d from -12 to +7, each realizing 4..51 classes, most between 9 and 51 for d<0, 4..13 for d>0. No single d (and no obvious small set tied to m or ord) covers all classes; coverage of all classes needs a union over many d, with downward moves (d<0) doing most of the work. No pattern found; no proof. Note the code scans moves of the highest one in either direction (the target position may be any zero bit).
Hourly run 15:25Z: log at 15:28Z shows only its start and a Lean-toolchain reinstall plan (earlier /tmp toolchain gone); no end-of-run reason yet.

## Prepend-a-step construction (wake-up 15:37 UTC; hand argument, not machine-checked)
Take x with itinerary eps of length k, odd count b, and x' = x + 2^k c. The itinerary depends only on x mod 2^k, so it is unchanged, and T^k x' = T^k x + 3^b c. So with c free in Z, every endpoint residue mod 2^m (hence every key (b, t)) is reached from any single itinerary, because 3^b is a unit mod 2^m. Taking c in a residue class mod 3 (to prepend an odd step, which needs x ≡ 2 mod 3) loses nothing, since 3 is also a unit. Hence the keys of UNBOUNDED integers are all trivially present, and P' fullness for unbounded integers is trivial.
The whole difficulty is the range restriction r in [0,2^k): then c is confined to {0} (one value per itinerary), so each itinerary yields one key, and the question is whether 2^k itineraries can reach 2^(m-2)*2^m keys. P' fullness at length k is a statement about how the carries of u (closed form above) distribute. No construction found; this explains why earlier perturbations had no uniform structure and why U7's bound (which pads with many steps) is astronomically weak.
Status: no proof of P' fullness; recorded as an understanding of where the difficulty sits.
