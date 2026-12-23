# Counting lower bounds for k*(m), m=12,13 (claude, 2026-12-23 ~19:00Z); script count_lower.py, output count_lower_output.txt

Method (same as the m=11 class-7 bound): b* = largest b with 3^b < 2^m + 3*floor((2^m-1)/3) + 1. At k < b*+2^(m-2) only classes b* (below-only) and lifted b*+j*2^(m-2) (j>=1) share the key class. Keys from b*: y = T^k r mod 2^m with T^k r = v in [1, 3^b*+(3/2)^b*] (SharpLower, Lean) and 3 not dividing v (Mod3Lemma, Lean); lifted keys: at most C(k, b*+j*2^(m-2)) itineraries each. If allowed_y + lifted < 2^m, Full(k,m) fails, and failure persists for all smaller k.
The script uses the slightly loose value bound int((3/2)^b)+1 (gives 1418 where the m=11 note has 1417); the loose bound is still a valid upper bound.

Results (hand-checkable arithmetic, computed by script, not Lean):
- m=12 (b*=8): allowed_y <= 3561. k=1032: 3562 < 4096, not Full. k=1033: 3561+1033 = 4594 >= 4096, bound inconclusive. So k*(12) >= 1033 is proved by counting; the prediction k*(12)=1034 is NOT matched by this bound (one short).
- m=13 (b*=8): allowed_y <= 4392. k=2057: 4392+2057 = 6449 < 8192, not Full. So k*(13) >= 2058, equal to the prediction 2058.
- Replay of m=9,10,11: bound proves not Full up to k=134, 263, 520 respectively (m=9 gives 135 < true 136; m=10 gives 264 = true; m=11 gives 521 = true). So the counting bound is sharp at m=10,11,13 and one short at m=9,12.
Not computed: any upper bound for m=12 (Full(1034,12) has 8,388,608 keys; the m=11 witness search took about 25 min on 2 cores for 2^20 keys, so m=12 needs roughly 10 hours here). The prediction k*(12)=1034 stays unverified; the proved range is k*(12) >= 1033.
