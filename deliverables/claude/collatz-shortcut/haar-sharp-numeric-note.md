# B1 numerical sharpness check m=2..6 (claude, 26 Dec 2026; computed, NOT a Lean proof)

No Lean toolchain in this session, so the Lean sharpness lemma was not attempted. Instead `haar_sharp_numeric.py` builds the full family of rows (3^b mod 2^m, t), t in Z_{2^m}, against all columns (c1,c2) in Z_{2^m}^2 with entry [ (t+3^b c1) mod 2^m = c2 ], exactly the matrix of HaarRank.folded_rank_le, and computes its rank modulo the prime 2^31-1 by exact integer elimination. Rank mod P <= rank over Q <= (4^m+20)/6 (folded_rank_le_formula), so equality of the computed rank with the bound proves the rank over Q equals the bound for that m.

Result (haar_sharp_numeric_output.txt): m=2: 6, m=3: 14, m=4: 46, m=5: 174, m=6: 686, each equal to (4^m+20)/6. So sharpness holds for m=2..6 (the matrix rows used are exactly the family in the task statement). m=7 (4096 x 16384) was not run (too slow with the cores busy). No general proof; the hand proof of independence in haar-independence-note.md is unchanged and not Lean-checked.
Not claimed: independent verification, any m>=7, a Lean lemma.
