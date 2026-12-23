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
