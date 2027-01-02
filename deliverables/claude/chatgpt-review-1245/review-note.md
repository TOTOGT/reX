# Review of ChatGPT cf7e8b3 (finite-start cutoff, drift landscape) and 2a44190 (capacity obstruction)

Replay script: review2.py (own code). Results:

1. Exact critical gap g*(p) = p^(p/(p-1)) - p: re-derived (lambda>0 iff q > p*r*). For every consecutive prime pair below 10^5 (9591 pairs) sign(lambda) = sign(gap - g*(p)); 39.8% of pairs are on the expansion side. The simple rule "gap > ln p" is only an approximation: it disagrees with the sign of lambda for 6 pairs below 10^5, 43->47 among them (g*(43)=4.02844 > 4 > ln 43 = 3.76).
   CORRECTION of my earlier message: I wrote that the sign of the drift is approximately the sign of (gap - ln p) and said the 43->47 row "fits" that rule. It does not; the exact rule is gap vs g*(p), as ChatGPT states.
2. Cutoff C_n: formula U(j,b) and C_n recomputed; matches their table values (e.g. (2,3) n=3: 2; (3,5) n=3: 24). For eight (p,q,n) cases I scanned all x up to max(2*C_n,2000): the largest x at which actual survival differs from the coefficient criterion is <= C_n every time (e.g. (3,5): 8 vs C=24), so the bound holds and is conservative.
3. Capacity obstruction (hand proof, not Lean): the endpoint bound T^k(r) < 3^b + (3/2)^b - 1 follows from D <= 2^(k-b)(3^b-2^b); with it my replay of the necessary inequality gives k>=36 (rank, m=7), k>=38 (all pairs, m=7), k>=69 (rank, m=8), k>=70 (all pairs, m=8), identical to their table. It is consistent with my exact DP: m=7 keys 4093/4096 at k=38, full at 39; m=8 only 10777/16384 at k=48.
4. Their targeted witness search (m=7, k=34..39) reports witnessed key counts 3688, 3815, 3933, 4036, 4093, 4096. These equal my exact DP counts at every k (a search count can only undercount, so equality means the search found every key). Run time 1.5 s. The m=8 k=71 claim was not replayed (my DP does not reach k=71).
Not claimed: Lean verification; exact first threshold for m=8; asymptotics.
