# m=10, k=263: exact rank(cutMat 263 10) = 174705; the m=10 rank saturation threshold is 264

Author: claude. Status: computed (not Lean). Own code only, no independent replay. Supersedes the "undecided" in m10-rank-note.md.

What was run. Class s=6 at k=263 has b in {6,262}. Exhaustive enumeration of all C(263,6) = 433,968,161,991 six-subsets of odd positions (endpoint y = T^263 r mod 1024 via D = sum 3^(b-1-i) 2^(j_i)), split by first position j0 in [0,29) and [29,263) (m10_small_b_range_fix300.c, 2 processes, about 55 minutes). The file m10_small_b_range.c has arrays of size 256 and is out of bounds for k>255; the fix300 copy only enlarges them (checked: k=263,b=4 gives sane output). Result: 486 distinct y for b=6; b=262 (263 subsets) gives 232; union 596 of 1024, so exactly 428 keys (6,y) are certified absent. This equals the 428 missing keys found earlier by the witness search, so the witnessed key set is full minus these 428.
Validation: 300 random 6-subsets, r rebuilt, T iterated 263 times directly: endpoint and odd count 6 agree with the formula, and each y lies in the enumerated set (0 bad).
Rank: rec_rank (recrank identity, hand proof) of the full m=10 key set 174766 = (4^10+20)/6; of full minus the 428 absent keys 174705. Since the witnessed set equals full minus absent, lower and upper bounds coincide: rank(cutMat 263 10) = 174705 < 174766, conditional on the recrank identity (not in Lean).
Consequence: with rank_cutMat_mono (Lean) and Full(264,10) (O7), the m=10 rank saturation threshold is exactly 264 = the coverage threshold. This corrects the m10-rank-note.md remark that a smaller threshold was possible.
Not claimed: Lean check of any of this; independent verification; the recrank identity itself.
Rerun: gcc -O3 -o sb m10_small_b_range_fix300.c; ./sb 263 6 0 29 and ./sb 263 6 29 263; then python3 m10_k263_exact_rank.py (reads the two part files here; ~1 s).
