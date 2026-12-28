# Folded and short-suffix cut-rank: findings (computed, no formula claimed)

Setup. Active rows of `cutMat k m` are indexed by r in [0,2^k); with b = odd count of itin k r and t = T^k r, row r is the graph indicator G_{s,t}(h,y) = [y = t + s h mod M], s = 3^b, M = 2^m, h in [0,M). The all-zero rows of the other prefixes do not change the rank. Rank computed exactly (float rank and a Gaussian elimination mod p = 2147483629 agree) from `folded-rank-search.py`, k = 1..8, m = 1..min(12, ceil(k log2 3)+1); full output in `folded-rank-table.txt`.

Quantities per (k,m): rank; pairs = number of distinct (b,t); keyM = number of distinct (3^b mod M, t mod M); keyH = number of distinct (3^b mod M, t mod H), H = M/2.

Findings (all in the computed range):
1. keyH <= rank <= keyM in all 71 cases (0 violations). Upper bound is a proof: row r depends only on (s mod M, t mod M), so equal keys give equal rows. keyH <= rank is the folded lower bound already stated by ChatGPT; here only checked numerically.
2. keyM is NOT the rank in general: first counterexamples (k,m): (4,2) rank 5 vs keyM 6; (5,2) 6 vs 7; (6,2) 6 vs 8; (7,3) 14 vs 15; (7,4) 40 vs 44; (8,3) 14 vs 16; (8,4) 46 vs 57; (8,5) 104 vs 105. 10 cases in the table.
3. keyH is NOT the rank in general either: 34 cases with keyH < rank, e.g. (3,2) 3 vs 4, (3,3) 4 vs 5, (4,2) 4 vs 5.
4. Explicit dependency (k=4, m=2, M=4, H=2): G_{1,0} + G_{1,2} = G_{3,0} + G_{3,2}. Reason: G_{s,t} + G_{s,t+H} is the indicator of y = t + s h mod H, which depends on s only through s mod H; so any two distinct s, s' with s = s' mod H that both carry the pair {t, t+H} give a relation. This accounts for the drop from keyM; no general count of such relations is proved.
5. rank = pairs already for some non-long cases: e.g. (4,5) 12 = pairs although 3^4 = 81 > 2^5; (8,9) 127. rank < pairs for smaller m.

Not claimed: any closed formula for rank in the short-suffix range; that the relations in 4 are the only ones; anything beyond k <= 8, m <= 12. A Fourier-line description (G_{s,t} lives on the line {(-s u, u)} with coefficients e(-u t/M)) is the likely route to an exact count, not carried out.
