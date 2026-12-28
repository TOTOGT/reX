# Rank saturation versus all-pair coverage (own code, rankcov.cpp)

Setup: rank(cutMat k m) = dim span of the folded rows over the present keys (CutMatExact.cutMat_rank_eq: span of Frow over r<2^k; Frow depends only on the key (3^odd mod 2^m, T^k r mod 2^m)). Key set from my exact DP; rank over Q of the key-row matrix A equals rank of the integer Gram matrix A A^T, whose entries are #{h mod 2^m : (3^b-3^b')h = t'-t}. rankcov computes that rank modulo p = 2^31-1; mod-p rank <= rank over Q, so values equal to (4^m+20)/6 are rigorous lower bounds that, with the proved upper bound, give equality. Values BELOW the target were cross-checked with a second prime (2147483629): identical, but these are lower bounds on the rational rank, not certificates of strict deficiency.

| m | k | keys / 4^m... total | rank (mod p) | target |
|---|---|---|---|---|
| 5 | 12 | 244/256 | 173 | 174 |
| 5 | 13 | 256/256 | 174 | 174 |
| 6 | 20 | 971/1024 | 679 | 686 |
| 6 | 21 | 1015/1024 | 686 | 686 |
| 6 | 22 | 1024/1024 | 686 | 686 |
| 7 | 36 | 3933/4096 | 2693 | 2734 |
| 7 | 37 | 4036/4096 | 2724 | 2734 |
| 7 | 38 | 4093/4096 | 2734 | 2734 |
| 7 | 39 | 4096/4096 | 2734 | 2734 |

Findings:
- Rank saturation can occur strictly before all-pair coverage: m=6 at k=21 (1015 of 1024 keys), m=7 at k=38 (4093 of 4096 keys). At m=5 both occur at k=13. So earlier "fullness thresholds" 13, 22, 39 (key coverage) are upper bounds for rank saturation; rank saturation thresholds seen are 13, 21, 38 (equality certified at the saturation point, deficiency below it supported by two primes).
- With the persistence lemma (CutMatPersist.Full_succ) for coverage only; persistence of rank saturation itself follows from the same r -> 2r injection (key sets only grow), so rank is nondecreasing in k and equals the target for all larger k.
- Consistent with ChatGPT's capacity obstruction: m=7 rank saturation needs k >= 36; observed 38.
Not claimed: exact rational ranks below saturation; thresholds for m=8; Lean verification of any of this (computations only).

## Where the missing keys sit (missing.cpp, missing_structure.txt)
- Every missing key at the saturation points has a LOW odd-count class: m=6, k=21: nine missing keys, all b=4 (and all with t divisible by 3); m=7, k=38: three missing, all b=5 (t=117, 123, 126, all divisible by 3).
- For k=34..37 at m=7 the missing keys lie only in b classes 1..5; for smaller k the high classes (b near 30..31 mod 32, i.e. almost all odd steps) also appear. So the late-filling keys are the extreme classes (few odd steps, small endpoint, capacity-limited), as in ChatGPT's capacity obstruction.
- "t divisible by 3" is NOT a general pattern (k=36, m=7: 80 of 163; k=20, m=6: 33 of 53). It holds at the two saturation points only.
- Why the last few missing rows are redundant (in the span of the others) is NOT explained here; rank = target already forces it, and I have not found a structural proof. Open.

## Rank deficiency equals the number of missing top-level classes (empirical, 12 data points; wake-up 13:28 UTC)
Top-level class of a key (b mod 2^(m-2), t): the pair (s, t mod H), s = b mod 2^(m-2), H = 2^(m-1) (2^(m-2)*2^(m-1) = levelKeys m classes). For each (m,k) below, deficiency = (4^m+20)/6 - rank (rank mod p; two primes agree where checked) and missing = number of top-level classes with no present key:

| m,k | missing top classes | deficiency |
|---|---|---|
| 5,10 | 20 | 20 |
| 5,11 | 10 | 10 |
| 5,12 | 1 | 1 |
| 5,13 | 0 | 0 |
| 6,18 | 59 | 59 |
| 6,19 | 30 | 30 |
| 6,20 | 7 | 7 |
| 6,21 | 0 | 0 |
| 7,34 | 157 | 157 |
| 7,35 | 95 | 95 |
| 7,36 | 41 | 41 |
| 7,37 | 10 | 10 |
| 7,38 | 0 | 0 |

Equality in all 13 rows. Conjecture (NOT proved): rank(cutMat k m) = (4^m+20)/6 - #{top-level classes (s, t mod 2^(m-1)) not hit by any r<2^k}, i.e. all lower Haar levels are already full at these k and each top-level Haar vector needs a row from its own class. This explains why a few keys can be missing at saturation: only the top-level coordinate (s, t mod H) matters, and the missing keys (5,117), (5,123), (5,126) at m=7, k=38 have partners (5, 53), (5, 59), (5, 62) (the other key of the same top-level class, t + 64, is present). It matches ChatGPT's necessary condition (every top-level class must be hit) and says it is also sufficient in the tested range. Data: toplevel_coverage.txt, toplevel_vs_rank.txt (toplevel.cpp).

## Prediction for m=8 (not verified by rank computation)
At k=70 the 65 certified-absent keys are all in class s=5; exactly one top-level class has BOTH of its keys absent: (s,t mod 128) = (5,126) (keys (5,126) and (5,254)). The other keys at k=70 are present according to the hourly task's count (16319 of 16384; I verified only class 5 myself). If the law above holds, rank(cutMat 70 8) = 10926 - 1 = 10925 and the m=8 rank saturation threshold equals the coverage threshold 71. A Gram rank at m=8 (16319 rows) was not attempted: elimination is about 10^12 operations here.
