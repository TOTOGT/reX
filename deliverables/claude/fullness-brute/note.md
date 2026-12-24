# Independent brute-force check of the fullness thresholds m=2..6 (claude, 24 Dec; computed, not Lean)

Own script brute_full.py (numpy, from-scratch definition): Full(k,m) iff every (b mod 2^(m-2), t mod 2^m) equals (odd count of the first k steps of r, T^k r mod 2^m) for some 0<=r<2^k, T(x)=x/2 or (3x+1)/2. Exhaustive over r<2^k, k<=22.

First full k: m=3: 8, m=4: 9, m=5: 13, m=6: 22 (output brute_full_output.txt). These agree with the recorded 8, 9, 13, 22. Key counts also stayed at the full total for the following k up to 12 (m=3) and the nesting Full(k)=>Full(k+1) is Lean-proved elsewhere.
m=2: with b mod 2^(m-2) = b mod 1 the first full k is 5; with b mod 2 (the order of 3 mod 4, as in the folded family definition) it is 6 (8 keys; counts for k=1..8: 2,3,4,6,7,8,8,8). So the recorded value 6 for m=2 uses the order of 3 mod 2^m, which equals 2^(m-2) only for m>=3. Not a disagreement, a definition difference at m=2.

Not claimed: anything for m>=7 (brute force over 2^k is out of range there; the exact DP and witness certificates cover those), independent verification of the Lean statements, or the recorded values by any other route than this one.

## P' thresholds K(4..7) (pprime_brute.py, pprime_brute_output.txt)
Own exhaustive script over r<2^k: label = (odd count mod 2^(m-3)), class t mod 2^(m-1), a class is hit iff t and t+2^(m-1) both occur as T^k r mod 2^m for that label. First k with all 2^(m-3)*2^(m-1) classes hit: m=4: 8, m=5: 11, m=6: 15, m=7: 23. These agree with the recorded K(4..7)=8,11,15,23.
Sub-threshold class counts do NOT all match the figures quoted in pprime-mechanism/*.md (251 here vs 248 at m=6,k=14; 1012 vs 1006 at m=7,k=22; m=4 k=7: 13 and m=5 k=10: 62 do match). The difference is probably a grouping convention (pairing within the same actual odd count b versus within b mod 2^(m-3)); not resolved. The threshold K(m) is unaffected for m<=7 (both conventions give the same first full k). Not claimed: any m>=8 value, independent verification of the Lean statements.

## Resolution of the 248/1006 difference (pprime_grouping.py, pprime_grouping_output.txt)
Convention A (pair within the same b mod 2^(m-3)) gives 251/256 at (m,k)=(6,14) and 1012/1024 at (7,22). Convention B (pair t, t+2^(m-1) within the same ACTUAL odd count b, then reduce b mod 2^(m-3)) gives 248 and 1006, exactly the recorded figures. First full k is 8, 11, 15, 23 for m=4..7 under both. So the earlier "unresolved" remark is settled: the recorded P' uses convention B (same real fibre), consistent with the pprime-m12 witness pairs in "one real fibre". Not claimed: anything beyond m=7.
