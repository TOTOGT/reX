# Counting lower bounds for k*(m), m=12,13 (claude, 2026-12-23 ~19:00Z); script count_lower.py, output count_lower_output.txt

Method (same as the m=11 class-7 bound): b* = largest b with 3^b < 2^m + 3*floor((2^m-1)/3) + 1. At k < b*+2^(m-2) only classes b* (below-only) and lifted b*+j*2^(m-2) (j>=1) share the key class. Keys from b*: y = T^k r mod 2^m with T^k r = v in [1, 3^b*+(3/2)^b*] (SharpLower, Lean) and 3 not dividing v (Mod3Lemma, Lean); lifted keys: at most C(k, b*+j*2^(m-2)) itineraries each. If allowed_y + lifted < 2^m, Full(k,m) fails, and failure persists for all smaller k.
The script uses the slightly loose value bound int((3/2)^b)+1 (gives 1418 where the m=11 note has 1417); the loose bound is still a valid upper bound.

Results (hand-checkable arithmetic, computed by script, not Lean):
- m=12 (b*=8): allowed_y <= 3561. k=1032: 3562 < 4096, not Full. k=1033: 3561+1033 = 4594 >= 4096, bound inconclusive. So k*(12) >= 1033 is proved by counting; the prediction k*(12)=1034 is NOT matched by this bound (one short).
- m=13 (b*=8): allowed_y <= 4392. k=2057: 4392+2057 = 6449 < 8192, not Full. So k*(13) >= 2058, equal to the prediction 2058.
- Replay of m=9,10,11: bound proves not Full up to k=134, 263, 520 respectively (m=9 gives 135 < true 136; m=10 gives 264 = true; m=11 gives 521 = true). So the counting bound is sharp at m=10,11,13 and one short at m=9,12.
Not computed: any upper bound for m=12 (Full(1034,12) has 8,388,608 keys; the m=11 witness search took about 25 min on 2 cores for 2^20 keys, so m=12 needs roughly 10 hours here). The prediction k*(12)=1034 stays unverified; the proved range is k*(12) >= 1033.

## Sharpening (same day, sharpen.py, sharpen_output.txt)
Instead of bounding the lifted keys by their itinerary count, enumerate them exactly: for the lifted class b' = b*+2^(m-2) at k with k-b' <= 1 zero positions, build each itinerary (odd set = all positions except the zeros), compute r = -D 3^(-b') mod 2^k, iterate T k times in big integers, assert the odd count is b', record y = T^k r mod 2^m. The union with the allowed set A (a proved superset of the class-b* keys) has size below 2^m, so Full(k,m) fails (rigorous given SharpLower and Mod3Lemma, which are the Lean parts; the enumeration is Python).
- m=9,k=135: |A|=418, 125 distinct lifted y, 21 outside A, union <= 439 < 512: not Full(135,9). Hence k*(9) >= 136 (= true value).
- m=10,k=263: union <= 602 < 1024 (true k*=264). m=11,k=520: union <= 1565 < 2048 (true k*=521).
- m=12,k=1033: |A|=3561, 1033 itineraries give 932 distinct y, 113 outside A, union <= 3674 < 4096: not Full(1033,12). So k*(12) >= 1034, which equals the prediction 2^10+8+2 = 1034. This supersedes the weaker k*(12) >= 1033 above.
- m=13: the weaker count already gives k*(13) >= 2058 = prediction.
So the lower bound matches the prediction for m=9..13. Still open: the matching upper bounds Full(k*,m) for m=12,13 (needs about 10 h and more of witness search), and a proof that the lifted classes with two or more zeros (k=k*) complete the key set.
(Run for k=1034 was started and aborted: 534061 itineraries in pure Python was too slow; not needed for the lower bound.)

## Class 8 at k=1034 (twozero.py, twozero_output.txt, valueset8.c, valueset8_output.txt)
The keys (8, y) with y outside A (535 of them, all y with 3 dividing y and y > 2490, or y = 0 type wrap cases as listed by the script) can only come from the lifted class b'=1032, which at k=1034 has two zero positions: C(1034,2) = 534061 itineraries. Computed: a random order over those itineraries covers all 535 keys after 42125 itineraries (seed 1; every key re-verified by iterating T 1034 times in big integers and asserting 1032 odd steps). So at k=1034 the lifted class supplies everything outside A.
Conditional part: coverage of A itself by the below-only class 8 is assumed, i.e. the value-set claim {1<=v<=3^8-1, 3 does not divide v} for b=8. Checked by exhausting all r < 2^k for k=24 and k=28 (valueset8.c): 4374 values, max 6560, exactly the claimed set (this is evidence for the claim at small k only; at k about 1034 it is not checked). With this assumption class 8 (mod 1024) is complete at k=1034, consistent with k*(12)=1034. The other 1023 key classes at k=1034 were NOT checked, so Full(1034,12) is not established.
