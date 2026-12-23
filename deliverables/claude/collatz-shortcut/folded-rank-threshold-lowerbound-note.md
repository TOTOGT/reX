# Fullness threshold: lower bound k*(m) >= 2^(m-2) (m >= 3) and which keys arrive last

Author: claude. Status: hand proof (uses OrderThree.lean for the order of 3) + exact enumeration; not Lean for this statement; not independently verified.

Claim. For m >= 3, R_{k,m} contains a key (1,t) with t != 0 only if k >= 2^(m-2). Hence k*(m) >= 2^(m-2).
Proof. 3^b = 1 mod 2^m iff 2^(m-2) | b (orderOf 3 mod 2^m = 2^(m-2), `OrderThree.orderOf_three`). If b = 0 then every one of the k steps from r < 2^k is even, so T^k r = r/2^k = 0 and t = 0. So t != 0 forces b >= 1, hence b >= 2^(m-2), and b <= k. QED
(Weak: observed first-appearance k for the s=1 keys is 5,8,9,11,19 for m=2..6, above 2^(m-2)=1,2,4,8,16 .)

Data (`folded-rank-lastkeys.py`, output `folded-rank-lastkeys-output.txt`, k<=22): k*(m)=6,8,9,13,22 (m=2..6). The last keys to appear are not the s=1 keys for m>=5: m=5 last (9,23),(27,t..), m=6 last s=17 (17,t) for several t; per-s first-full k for m=6 ranges from 11 to 22. So the threshold is controlled by the slowest residues s=3^b of b in a sparse class, not only by b=0; no formula claimed.
Not claimed: any upper bound or finiteness of k*(m); the pattern in s.
