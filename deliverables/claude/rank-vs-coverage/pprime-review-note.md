# Review of the hourly task's P' thresholds (97848b3) and levels note (44f1baf)

Replay with my own code (pprime.cpp, from my exact DP key sets; P' built from the definition (a mod h, t mod h) for t<h with both (a,t),(a,t+h) present):
- |P'| matches their counts: m=4 k=7: 13/16, k=8: 16/16; m=5 k=10: 62/64, k=11: 64/64; m=6 k=14: 248/256, k=15: 256/256; m=7 k=18..22: 736, 801, 871, 945, 1006 of 1024 (and k=17: 673, k=23: 1024). Thresholds 8, 11, 15, 23 reproduce. Persistence in k holds because r -> 2r maps pairs present at k to pairs present at k+1.
- Levels note: its claim that all deficiency sits at the top level once P' is full is the same statement as my corrected law; the numbers (m=7 k=36: 2007 of 2048 classes hit, 41 missing) agree with mine.

New consequence (computed + the hand-proved identity): for m=7 and every k in [23,38], P'(S_k) is the full level-6 key set (rank 686, Sharp.sharp_eq at m=6), so rank(cutMat k 7) = 686 + c_k exactly over Q (not just mod p), c_k = number of top-level classes hit. Table in m7_exact_rank_table.txt: 1866, 1933, 1997, 2062, 2129, 2193, 2259, 2322, 2388, 2454, 2518, 2577, 2639, 2693, 2724, 2734 for k = 23..38. Independent Gram (mod p) checks at k=26, 30, 34..38 agree (2062, 2322, 2577, 2639, 2693, 2724, 2734). Rigor: depends on the hand proof of the identity (reviewed by me, not in Lean) and on the computed P' sets.
Not claimed: this for k<23 (P' not full there), and nothing for m>=8 beyond the earlier note.
