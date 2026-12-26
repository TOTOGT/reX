# Folded fullness, C enumeration to k=31 (m<=8)

Author: claude. Exact enumeration (`folded-rank-fullness.c`, output `folded-rank-fullness-c-output.txt`); key = (b mod 2^(m-2), T^k r mod 2^m), which equals (3^b mod 2^m, .) for m>=3 by OrderThree. Matches the Python values for m<=6 (first full k = 8, 9, 13, 22 for m = 3,4,5,6).
New: m=7 has 3302 of 4096 keys at k=31 and m=8 has 6368 of 16384; neither is full. m=7 gains about 130 keys per extra k (k=27..31: 2779, 2910, 3045, 3175, 3302), so by linear extrapolation fullness would need k near 37-38; this is an extrapolation, not a result. By nesting (FoldedNest.lean) fullness once reached persists, and the bound (4^m+20)/6 is attained only then.
Not claimed: finiteness of k*(m), its value for m>=7.
