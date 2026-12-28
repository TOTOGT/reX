# Class-c lower bound for the fullness threshold (Lean: SharpLower.lean)

`not_Full_of_lt_gen`: if 3 <= m, c < 2^(m-2), t < 2^m, 3^c*2^c + 3^c <= t*2^c and k < 2^(m-2)+c, then `Full k m` fails.
Reason: a key with odd-count class c has b = c exactly (b = c mod 2^(m-2), b <= k < 2^(m-2)+c). With c odd steps in k, 2^k T^k r = 3^c r + off, off <= 2^(k-c)(3^c-2^c), so T^k r < 3^c + (3/2)^c <= t; the key (c, t) is never reached.
Instances: `not_Full_of_lt` (c=5, t=255, m>=8): k*(m) >= 2^(m-2)+5. `not_Full_10` (c=6, t=741, m=10): k*(10) >= 262.
Best c per m (t = 3^c + ceil((3/2)^c) < 2^m), computed, consistent with every recorded exact value (bound <= value):
m: 3 4 5 6 7 8 9 | 10 11 12 13 14 15 16
bound 2^(m-2)+c: 3 6 11 19 36 69 133 | 262 518 1031 2056 4104 8201 16394
exact k*(m): 8 9 13 22 39 71 136 | unknown
Only m=10 is proved in Lean as a numeric instance; the other rows come from the general theorem by hand instantiation (not individually compiled), so treat rows other than m=8 and 10 as computed bounds, not Lean-checked.
Not claimed: any upper bound, any exact value for m>=10.
