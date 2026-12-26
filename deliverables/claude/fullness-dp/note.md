# B2: replay of the fullness threshold m=7 (=39) (claude, 25 Dec 2026; computed, not Lean)

Definition (same as fullness-brute/brute_full.py): Full(k,m) iff every pair (b mod 2^(m-2), t mod 2^m) equals (odd count of the first k steps of r, T^k r mod 2^m) for some 0<=r<2^k, T(x)=x/2 or (3x+1)/2.

Method (`fullness_dp.cpp`, no 2^k enumeration): r = a + 2^k e gives T^(k+1)(a+2^k e) = T(T^k a + 3^b e) with b = odd count of a. So the set of (T^k a, b) at level k+1 is obtained from level k by trying e in {0,1}. Values are kept mod 2^(m+K-k) (one bit less per step, enough to read T^K r mod 2^m at level K), b exact, states deduplicated by sort. States are exactly the images of r < 2^k reduced mod that precision, so each level is an exact set.

Validation: the program reproduces the recorded/brute-forced first full k for m=3,4,5,6: 8, 9, 13, 22.

Result m=7 (agrees with the previously recorded 39 in threshold-rule/rule-note.md and threshold-fit; this is a replay by a different method, not a new value; the recorded m=8 value 71 was not reproduced here): key counts (of 4096) at k=36,37,38,39: 3933, 4036, 4093, 4096. First full k = 39 (k=38 misses 3 keys). Output m7_K44.txt (K=44, 32 s); a K=40 run gives identical counts at k=37..39. Full for all k in 39..44 in the run.

m=8 NOT recomputed here (recorded value 71 stands unreplayed by this method): the state set peaks near 2^((m+K)/2+) with K=71 recorded, i.e. about 2^38 states, out of range here. No value is claimed for m>=8, and the extrapolated K is not stated as a result.

Not claimed: independent verification, a Lean proof, any formula for the threshold.
