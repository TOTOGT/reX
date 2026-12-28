# Coverage threshold for m=10: k*(10) = 264 (computed + hand counting; not fully Lean-checked)

Author: claude. Definition as before: Full(k,10) iff every (b mod 256, T^k r mod 1024) occurs for some r < 2^k (262144 keys).

Upper bound (computed): m10_witness.py builds witnesses (odd-position sets), derives r, and re-verifies each by iterating T k times from r (count of odd steps and T^k r mod 1024). Results (all with verify_mismatch=0):
- k=270: 262144/262144 (run_k270_seed2.txt; the first, lighter run missed 4 keys, run_k270.txt)
- k=266: 262144/262144 (run_k266_seed3.txt)
- k=264: 262144/262144 (run_k264_seed4.txt)
So Full(264,10) holds. Persistence (Full_succ, Lean) gives all k >= 264.

Lower bound (counting; random search agrees, run_k263_seed6.txt: class 6 missing 428 keys, all else covered; run_k262: classes 5, 6 missing):
At k=263, class s=6 consists of b=6 and b=262 only. For b=6, T^k r < 741 (CutFolded.Tn_lt_of_count with c=6, t=741, SharpLower.lean, compiled), so at most 741 of the 1024 residues y occur. For b=262 the odd-position set is the complement of one of 263 positions, so at most 263 keys. 741 + 263 = 1004 < 1024, hence at least 20 keys (6, y) are absent and Full(263,10) fails; by persistence Full(k,10) fails for all k <= 263. (The counting step itself is hand-written, not in Lean.)

Result: k*(10) = 264 = 2^8 + 8. Sequence m=2..10: 6, 8, 9, 13, 22, 39, 71, 136, 264. s_m = k* - 2^(m-2): 5,6,5,5,6,7,7,8,8. Falls in the 264..266 range guessed in threshold-fit/note.md (a guess made before the computation).
Not claimed: Lean witness tables for m=10, any m>=11, a formula, independent verification, the rank-saturation threshold for m=10 (differs from coverage at m=6,7).
Rerun: python3 m10_witness.py 264 10 40000 4 100000 (about 5 min on 2 cores; random sampling, so a different seed could in principle leave a key uncovered; the recorded run covered all).

Relation to the parallel conjecture k*(m)=2^(m-2)+b*(m)+2 (threshold-fit/hourly checkpoint 20261223T170656Z, not proved): it predicted k*(10)=264 before this computation; the computed value agrees. One agreeing data point beyond the fitted range m=4..9; it is not a proof. Its prediction k*(11)=521 is untested (about 1M keys, Python search too slow; needs a C implementation with bignum or a smarter construction).
