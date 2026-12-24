# Independent test of the recursive rank identity (T21) by random key subsets

Identity (from deliverables/claude/collatz-shortcut/../rank-vs-coverage recrank note): rank_m(S) = c(S) + rank_{m-1}(P'(S)), c(S) = #{(a, t mod Q/2)}, P'(S) = {(a mod h, t mod h): (a,t),(a,t+h) in S, t<h}.

recrank_check.py (written fresh this run) compares the recursion with the direct rank of the 0/1 matrix (rows = graphs of x -> a x + t on Z_Q x Z_Q) computed three ways: float SVD, exact Gaussian elimination mod 2147483629, and mod 1000000007. Output: recrank_check_output.txt.

Result: 236 random key subsets (m=1..5, 60 per m for m<=4 and 25 for m=5, densities 0.05..1.0), recursion = float rank = both mod-p ranks in all 236; 0 mismatches. Full key sets give 2, 6, 14, 46, 174 for m=1..5, matching (4^m+20)/6 for m>=2.
Limits: random subsets, not itinerary key sets; m<=5; mod-p ranks are lower bounds over Q (agreement with float rank and the formula makes an accidental coincidence unlikely but is not a proof). This tests the identity; it does not prove it and is not a Lean formalization.

Addendum m=6 (recrank_m6.py, float SVD rank only, no mod-p): 21 random key subsets (densities 0.1..1.0) of the 1024 level-6 keys, recursion = float rank in all 21; full set 686 = (4^6+20)/6. Float rank is a numerical rank, not exact.

## Addendum: real itinerary key sets (recrank_real.py, recrank_real_output.txt)
Keys (3^b mod 2^m, T^k r mod 2^m) enumerated directly over all r < 2^k, T = shortcut map, own code. 30 cases: m=3 k=2..8, m=4 k=3..10, m=5 k=6..13, m=6 k=10..16. In all 30, recursion = float rank of the graph matrix. In the 11 cases with m<=4, k<=8 the rank of the ACTUAL cut matrix (rows (r, itin_k r), columns (h, q), entry 1 iff itin_{k+m}(r + 2^k h) = p ++ q, built from itineraries with no folding) also equals the recursion value, so the folded-key reduction (CutMatExact) is exercised end to end there. Saturation observed at m=3 k=7, m=4 k=8, m=5 k=13 (rank = (4^m+20)/6); m=6 k=11,13,14,15,16 give 360, 460, 501, 537, 568, equal to the earlier Gram values. Float ranks (numerical), small parameters only; no proof.

## Addendum: m=7 (recrank_m7.py, recrank_m7_output.txt)
Key sets for m=7, k=26,33,36,37,38 taken from the existing rank-vs-coverage/dumpkeys.cpp (not my code; it was compiled and run as is); the graph matrix and its float rank (4096-key level, 16384 columns) and the recursion are my own code. Recursion = float rank in all five: 2062, 2518, 2693, 2724, 2734, equal to the earlier Gram values recorded in recrank-note.md. Float rank, no proof.

## Addendum: P' thresholds replayed (pprime_thresholds.py, pprime_thresholds_output.txt)
|P'(S_k(m))| recomputed with my own P' code on key sets from the existing dumpkeys.cpp: first k with P' equal to the full level m-1 key set is m=4 k=8, m=5 k=11, m=6 k=15, m=7 k=23, and it stays full for the larger k listed (up to 10, 13, 17, 25). The intermediate counts match the recorded ones (m=7 k=18..22: 736, 801, 871, 945, 1006; m=6 k=11..14: 148, 188, 220, 248). Agreement with the earlier note, computation only.
