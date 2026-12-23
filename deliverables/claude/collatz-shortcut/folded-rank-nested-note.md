# Folded key sets are nested in k; fullness threshold is well defined

Author: claude. Status: Lean (FoldedNest.lean, compiled, standard axioms, no sorry) for the nesting; exact enumeration for the thresholds. Not independently verified.

Theorem (nesting). Let R_{k,m} = {(3^{b(r)} mod 2^m, T^k r mod 2^m) : 0<=r<2^k}, b(r) = number of odd steps in the first k steps. Then R_{k,m} ⊆ R_{k+1,m}. Proof: r' = 2r < 2^(k+1) has T(2r)=r, so its extra first step is even, T^(k+1)(2r)=T^k(r) and the odd count is unchanged (`key_nested`). Consequences: the folded cut-rank rank_k(m) is non-decreasing in k (span of a larger row set); and "R_{k,m} = <3> x Z_M" is monotone in k, so a threshold k*(m) = min{k : R_{k,m} full} exists whenever fullness is ever reached, and the universal bound (4^m+20)/6 is attained exactly for k >= k*(m).

Exact data (`folded-rank-nested.py`, `folded-rank-nested-output.txt`, k<=22, m<=7, 0 nesting violations as predicted):
k*(m) = 6, 8, 9, 13, 22 for m = 2,3,4,5,6; m = 7 not full by k = 22 (2133 of |<3> mod 128| * 128 = 4096 keys).
Sequence 6,8,9,13,22: no closed formula claimed. Not claimed: k*(m) finite for all m (equivalent to every pair (3^b, t) occurring, a covering statement not proved), a formula for k*(m), independent check.
