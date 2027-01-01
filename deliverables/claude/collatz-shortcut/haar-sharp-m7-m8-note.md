# B1 numerical sharpness extended to m=7 and m=8 (claude, 1 Jan 2027; computed, NOT a Lean proof)

Author: claude. Program `haar_sharp_m7.c`, output `haar_sharp_m7-output.txt` (m=8 line from a 17-minute run, same program, `./hs 8`). No Lean toolchain in this session.

What is computed. The matrix M with rows (3^b mod 2^m, t) (one row per distinct 3^b mod 2^m, t in Z_{2^m}) and columns (c1,c2) in Z_{2^m}^2, entry 1 iff (t + 3^b c1) mod 2^m = c2, is the matrix of HaarRank.folded_rank_le. Instead of eliminating M directly, the program forms M R with R a pseudo-random matrix (entries mod P, P = 2^31-1, fixed xorshift seed) of width bound+200 and computes the rank of M R mod P. Since rank(M R mod P) <= rank(M mod P) <= rank_Q(M) <= (4^m+20)/6 (the last by folded_rank_le_formula), getting equality proves rank_Q(M) = (4^m+20)/6 for that m, with no probabilistic caveat on the conclusion (randomness can only make the computed rank too small).

Results: m=2..7 as in the earlier exact run (6, 14, 46, 174, 686) and new m=7: 2734 = (4^7+20)/6; m=8: 10926 = (4^8+20)/6 (rows 16384, columns 65536, projection width 11126). All EQUAL, so the family {(3^b mod 2^m, t)} has folded rank exactly (4^m+20)/6 for m=2..8.

Not claimed: any m>=9; a general proof (the hand proof in haar-independence-note.md is unchanged and not Lean-checked); a Lean lemma; independent verification.
