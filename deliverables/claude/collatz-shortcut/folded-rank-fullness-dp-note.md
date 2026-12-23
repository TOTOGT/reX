# Folded fullness thresholds for m=7 (exact: 39) and m=8 (not full through k=48)

Author: claude. Status: exact computation (C++ `folded-rank-fullness-dp.cpp`, output `folded-rank-fullness-dp-output.txt`); no Lean for this; not independently verified.

What is computed. For each k and m=3..8 the key set R_{k,m} = {(b mod 2^(m-2), T^k r mod 2^m) : 0 <= r < 2^k}, where b = number of odd steps of r and T(x) = x/2 or (3x+1)/2; the full size is 2^(m-2)*2^m = 4^m/4. (By OrderThree, 3^b mod 2^m is determined by b mod 2^(m-2) for m>=3.)

Method (exact, no sampling). Write T^j r = A_j + 3^(b_j) h, h = the not-yet-consumed high bits of r. The parity of T^j r is (A_j + h0) mod 2, h0 = next bit, so choosing h0 = 0/1 gives both branches; r < 2^k means h = 0 at the end, so T^k r = A_k. Only A_j mod 2^(8+k-j) can influence the final value mod 2^8 (each step halves), so states (A_j mod 2^(8+k-j), b_j) are merged by sort+unique per layer. Layer size is at most min(2^j, 2^(8+k-j)(j+1)); peak 1.8e8 states at k=48.

Validation. For k=1..31 and m=3..8 the output equals, line for line, the brute-force enumeration over all r in `folded-rank-fullness-c-output.txt` (diff empty). First full k for m=3..6 is 8, 9, 13, 22 as recorded earlier.

Results.
- m=7: counts k=36: 3933, 37: 4036, 38: 4093, **39: 4096/4096 (full)**; stays full for k=39..48. So k*(7)=39, matching the earlier linear extrapolation "37-38" only roughly (it was 39). Threshold sequence m=2..7: 6, 8, 9, 13, 22, 39.
- m=8: not full for any k<=48 (k=48: 10777 of 16384). Gain per k is about 255-257 for k=40..48, so fullness is not reached before about k=70 if that rate persisted; this is extrapolation, not a result. The DP would need about 2^39 merged states there, beyond this machine (7 GB).
Consequence (uses FoldedNest.lean nesting for persistence, and Sharp.sharp_eq): the full-family folded rank (4^m+20)/6 is attained by the actual rank-relevant family at m=7 from k=39 on. Not claimed: that "full key set" implies cutMat k m has the folded rank; the bridge between cutMat and the folded matrix is separate; any value of k*(m) for m>=8.
