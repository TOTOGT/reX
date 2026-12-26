# A20: earliest rank saturation r(k,m) versus fullness k*(m), m = 2..6 (claude; computed, no Lean)

Author claude, same author as the surrounding files; not independent verification. Scripts: rank_depth.py, missing.py; outputs out_m2..out_m6.txt, missing_output.txt.

## What was computed
For each m in 2..6 and each depth k up to just beyond the known threshold: the exact set K(k,m) of keys (b mod ordL m, T^k r mod 2^m) over ALL 0 <= r < 2^k (full enumeration, numpy, T the shortcut map, b = number of odd steps; ordL m = 2^(m-2) for m>=3, = m for m<3 as in FoldedRankBound.ordL), and the exact rank over Q (python-flint fmpz_mat, integer arithmetic) of the 0/1 rows (b,t) with a 1 at column (h,y) iff t + 3^b h = y mod 2^m (the foldedMat of FoldedRankSharpH). Rank of the actual cutMat k m is this rank only when the link of CutMatFolded/CutMatSharp applies (the proved link gives cutMat rank = rank of reached folded rows through CutMatExact.cutMat_rank_eq; this script computes the folded side directly, it does not build cutMat).

## Result (rank r(k,m), formula F(m) = (4^m+20)/6)
- m=2, F=6: r = 1,2,3,4,5,6 at k=0..5, first F at k=5 (7 of 8 keys reached; missing (b,t)=(1,3)). Recorded k* = 6.
- m=3, F=14: first F at k=7 (15 of 16 keys; missing (0,3)). k* = 8.
- m=4, F=46: r(7)=40, first F at k=8 (57 of 64 keys; missing (0,9),(2,0),(2,3),(2,10),(3,9),(3,12),(3,15)). k* = 9.
- m=5, F=174: r(12)=173, first F at k=13 with all 256 keys reached. k* = 13 (no gap).
- m=6, F=686: r(20)=679, first F at k=21 (1015 of 1024 keys; 9 missing, all with b mod 16 = 4). k* = 22.
Full tables: out_m*.txt. In every row of every table, rank = number of reached keys until about k=9 (m=6), i.e. initially the reached rows are linearly independent, and the rank then falls below the key count (m=3 at k=7: 15 keys, rank 14).

## Statements
1. (Computed, m<=6.) Earliest saturation depth s(m) = 5,7,8,13,21 for m=2..6; k*(m) = 6,8,9,13,22. So s(m) <= k*(m) with s(m) = k*(m) - 1 for m=2,3,4,6 and equality for m=5. Falsifier of "rank saturation iff full": m=2 k=5, m=3 k=7, m=4 k=8, m=6 k=21 (reached key set not full, rank = F).
2. (Proved elsewhere, restated.) K(k,m) subset K(k+1,m) via r -> 2r (Full_succ), so r(k,m) is nondecreasing, and r(k,m) <= F(m) for all k (HaarRankR.cut_rank_le). Hence once r(k,m) = F(m) it stays.
3. Criterion (exact, tautological but usable): r(k,m) = F(m) iff the span of {rowF(b,t): (b,t) in K(k,m)} contains the span of the full family; sufficient: K(k,m) is everything (Full). It is NOT necessary, by item 1.
4. Not established: any relation for m >= 7 (enumeration over 2^k needs k=39 for m=7; not done), any proof that s(m) = k*(m)-1 or a general bound on k*(m)-s(m). Only 5 data points; no pattern is claimed beyond them (m=5 has gap 0).
