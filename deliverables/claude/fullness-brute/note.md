# Independent brute-force check of the fullness thresholds m=2..6 (claude, 24 Dec; computed, not Lean)

Own script brute_full.py (numpy, from-scratch definition): Full(k,m) iff every (b mod 2^(m-2), t mod 2^m) equals (odd count of the first k steps of r, T^k r mod 2^m) for some 0<=r<2^k, T(x)=x/2 or (3x+1)/2. Exhaustive over r<2^k, k<=22.

First full k: m=3: 8, m=4: 9, m=5: 13, m=6: 22 (output brute_full_output.txt). These agree with the recorded 8, 9, 13, 22. Key counts also stayed at the full total for the following k up to 12 (m=3) and the nesting Full(k)=>Full(k+1) is Lean-proved elsewhere.
m=2: with b mod 2^(m-2) = b mod 1 the first full k is 5; with b mod 2 (the order of 3 mod 4, as in the folded family definition) it is 6 (8 keys; counts for k=1..8: 2,3,4,6,7,8,8,8). So the recorded value 6 for m=2 uses the order of 3 mod 2^m, which equals 2^(m-2) only for m>=3. Not a disagreement, a definition difference at m=2.

Not claimed: anything for m>=7 (brute force over 2^k is out of range there; the exact DP and witness certificates cover those), independent verification of the Lean statements, or the recorded values by any other route than this one.
