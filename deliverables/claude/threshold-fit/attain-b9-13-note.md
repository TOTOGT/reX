# First full attainment k_b of V_b, b = 9..13 (claude, 2026-12-23 ~19:50 UTC)
Program: minattain_c.c (exhaustive over all C(k,b) itineraries, closed-form endpoint v = (3^b r + D)/2^k with r = -D 3^(-b) mod 2^k; marks v, checks v in V_b = {1<=v<3^b, 3 does not divide v}). Output: minattain_c_output.txt. It reproduces the earlier Python values b=7 (k=18) and b=8 (k=20).
Computed (exhaustive, no value outside V_b in any run):
 b=9: k_b=22; b=10: 25; b=11: 27; b=12: 29; b=13: 31.
Full sequence k_b, b=1..13: 2, 6, 9, 11, 14, 16, 18, 20, 22, 25, 27, 29, 31.
First full means smallest k: attainment persists under r -> 2r (k -> k+1), so the runs that start below the first full k and are not full certify minimality.
Consequence: the pattern "k_b = 2b+4" seen for b=5..9 BREAKS at b=10: k_b = 2b+5 for b=10..13. The earlier note listed 2b+4 as not claimed; that is now a computed counterexample to extrapolating it. Still empirical: nothing here proves a linear bound; the proved bound is about 2*3^(b-1)+b.
Not claimed: any value of k_b for b>=14; any formula; any bearing on thresholds k*(m) beyond what the Fact A / Fact B upper bound already gives.

## Extension to b = 14, 15, 16 (same program, compiled -O3 with a 128-bit product; output minattain_c_output_b14_16.txt)
 b=14: k_b=33 (k=32 reaches 3188643/3188646); b=15: k_b=35 (k=34 reaches 9565937/9565938); b=16: k_b=36 (k=35 reaches 28696632/28697814).
Sequence k_b, b=1..16: 2, 6, 9, 11, 14, 16, 18, 20, 22, 25, 27, 29, 31, 33, 35, 36.
So k_b - 2b = 0,2,3,3,4,4,4,4,4,5,5,5,5,5,5,4: neither 2b+4 nor 2b+5 is a law (b=16 drops back to 2b+4). Each run reached only values in V_b (no multiple of 3, none >= 3^b). Minimality of each k_b rests on monotonicity in k (r -> 2r), plus the non-full run at k_b - 1.
A simple counting lower bound is far from these values (b=16: need C(k,16) >= 2*3^15 = 28.7M, first true at k=28), so the real constraint is coverage, not the count of itineraries. Empirical only; no theorem.
