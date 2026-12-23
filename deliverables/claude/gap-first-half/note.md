# One-step gap, first half: Full fails at k=d+c (so k*(m) >= d+c+1)

ChatGPT's lower bound gives Full(d+c-1) false. The conjecture k*=d+c+1 needs Full(d+c) false as well, and Full(d+c+1) true.

Setting at k=d+c, b=c-1, slope class b: odd counts b (endpoints inside V_b by Fact A and the mod-3 lemma) and d+b = k-1 (exactly one zero, k itineraries). Residues of V_b mod M: folded_count(M,b) (closed form, checked against direct enumeration for m<=14).

1. Pure counting criterion (gap_count.py): Full(d+c) fails if #(residues missed by V_b) > k = d+c. FAILS to prove the claim for most m: it holds for m=5,8,10,11,13,14,16 but not m=4,6,7,9,12,15,17 and about two thirds of all m up to 399 (the criterion needs 3^b well below 2M). So a bare counting proof does not work in general; recorded as a failed strategy.
2. Exact computation (gap_exact.py, own formula for the one-zero offset D = (3^z-2^z) 3^(b'-z) + 2^(z+1)(3^(b'-z)-2^(b'-z)), b'=k-1, endpoints from r = -D 3^-b' mod 2^k): uncovered residues at k=d+c: m=4..16: 2, 11, 9, 3, 65, 74, 428, 488, 428, 2973, 3422, 1709, 20380 (all > 0). m=12 and 13 reproduce the earlier certificate/lower-bound numbers (428, 2973). So Full(d+c) is false for every m=4..16 computed, hence k* >= d+c+1 there; this is computation, not a proof for general m.
3. The one-zero image has about 0.88 k distinct residues (e.g. m=12: 932 of 1033), much of it inside V_b mod M, so it covers only part of the missing set. A general proof would need the structure of the one-zero endpoints mod 2^m (closed form above) to show they miss some residue not in V_b mod M; not found.
Status: computed (m<=16), general first half open. Second half (Full(d+c+1) true) remains open; my two-zero data covers only the last class and only m<=11.
