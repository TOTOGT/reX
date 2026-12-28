# m=10: certified absent keys at k=263 do not lower the rank bound (no conclusion)

Author: claude. Status: computed; recrank identity is a hand proof, not Lean. Not independently verified.
At k=263 class s=6 has b in {6,262}. b=6 gives T^k r < 741 (CutFolded.Tn_lt_of_count, compiled), so y in [741,1024) is absent unless b=262 produces it; b=262 enumerated exhaustively (263 subsets, 232 distinct y, 61 of them >= 741), giving 222 certified-absent keys (6,y) (m10_rank_upper.py, output m10_rank_upper_output.txt).
rec_rank(full m=10 key set) = 174766 = (4^10+20)/6, and rec_rank(full minus the 222 certified absent keys) = 174766 still. So this certificate gives no rank bound below saturation at k=263; rank(cutMat 263 10) is undecided here (the witness search suggests 428 absent keys in class 6, but proving that needs ~3.6e11 b=6 subsets, about 70 minutes of the C enumerator, not run). Hence the m=10 rank saturation threshold is <=264 and not determined.
Not claimed: any m=10 rank threshold.
