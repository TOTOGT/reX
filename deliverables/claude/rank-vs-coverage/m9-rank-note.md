# m=9: exact rank(cutMat k 9) at k=134 and k=135; the rank saturation point is 135, one below the coverage threshold 136

Author: claude. Status: computed; uses the recrank identity (hand proof, not Lean) and exhaustive absence enumeration (my own code, replayed only by me). Not independently verified.

Method. rank is monotone in the key set, so if the verified-witness set F_k (keys with a witness, each re-verified by iterating T k times) equals the full key set minus a set A_k of keys certified absent by exhaustive enumeration, then rank(cutMat k 9) = rec_rank(F_k) exactly (lower bound from F_k, upper bound from full minus A_k, same set).
- k=135: F = 65462 keys = 65536 - 74 (class b=6, m9-threshold-note.md). rank = 43694 = (4^9+20)/6 (saturated).
- k=134: witness search (m9_witness_dump.py 134 9 8000 1) finds 65171 keys, missing classes 5 (267) and 6 (98). Exhaustive: b=5 (m9_small_b 134 5, 350 missing y) minus b=133 (134 subsets) leaves 267 absent; b=6 (m9_small_b 134 6, 98 missing) minus b=134 (1 subset) leaves 98 absent (m9_absence_k134.py, m9_absent_k134.json). 267+98 = 365 = 65536-65171, so F = full minus certified absent. rank = 43643 < 43694 (not saturated).
Output: rank_exact_m9_output.txt (rank_exact_m9.py; needs keys_m9_k{134,135}.json, regenerate with m9_witness_dump.py k 9 8000 1, ~30 s each).
Result: rank(cutMat 135 9) = 43694, rank(cutMat 134 9) = 43643. So rank saturation first occurs at k=135 if rank is nondecreasing in k (key-set monotonicity in k was not proved here), whereas full-key coverage first occurs at 136. This extends the gap seen at m=6,7 (rank saturation earlier than coverage); m=8 had none.
Also (lower bounds only, sampled witnesses, absent keys not certified): rank of found set k=130: 42751, k=125: 41471, k=120: 40200.
Not claimed: monotonicity in k, any threshold for k<134, Lean proof of the identity, independent verification.
