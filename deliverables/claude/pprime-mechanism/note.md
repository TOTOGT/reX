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
