# P' fullness: first mechanism tested and rejected (own code, mech.py)

Goal: show for every (a mod h, t mod h) that two itineraries of the same length k with the same odd count b (same fibre a) have endpoints t and t+h mod 2^m (h = 2^(m-1)).

Mechanism A (flip the top bit, r' = r + 2^(k-1)): r and r' share the first k-1 steps; at step k the values differ by 3^(b') (odd), so their last parities differ; hence their odd counts differ by exactly 1 (a' = 3a). Verified exhaustively: m=5,k=12: all 2048 r with bit k-1 = 0 give a different odd count; m=4,k=10: all 512. So top-bit perturbation never stays inside a fibre; it relates the neighbouring fibres a and 3a. Rejected for P'.

Observation B (no mechanism, only data): m=5, k=12: 116 realized fibre pairs (b, t), (b, t+h); the best 2-adic valuation of r - r' among sampled realizing pairs is spread over 0..8 (mostly 5..8), no uniform structure; m=4, k=10: 48 pairs, same picture. So pairs realizing P' are not given by a fixed-position perturbation.

Status: P' fullness for all k >= K(m) is still unproved. Possible next mechanisms (untested): perturb two bits whose effects cancel in the odd count; use the U7 construction with two different 2-adic windows h and h + 2^(m-1) (needs the same b1 and the same n: windows of y at position n are fixed by n, so different t at the same (b1,n) means different position p - one needs two positions p, p' with the same n, impossible; instead vary b1 by a multiple of the order o, i.e. b1' = b1 + o, which changes N = 3^b1 but not a = 3^b mod 2^m; then k differs and one must pad with leading even steps (r -> 2r) which preserves keys).
Not claimed: any proof.
