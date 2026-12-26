# U7: every key occurs, so k*(m) is finite (hand proof, with a deliberately huge bound)

Status: hand proof plus a numerical check of the construction (u7_construct_check.py). Not formalized in Lean. Not independently reviewed.

Setting. T(x)=x/2 (x even), (3x+1)/2 (x odd). A key at level k is (b mod o, T^k(r) mod 2^m) for some r in [0,2^k), where b is the number of odd steps among the first k and o = ord of 3 mod 2^m (o = 2 for m = 2, 2^(m-2) for m >= 3). Full(k,m) means all o*2^m keys occur. If a key occurs at level k it occurs at level k+1 (r -> 2r, same b, same endpoint), so k*(m) is finite iff every key occurs at some level. We show the latter.

Claim. For every b0 and t there are k and r < 2^k with b(r,k) = b0 mod o and T^k(r) = t mod 2^m.

Proof. Pick b1 = b0 mod o with N = 3^b1 >= 2^(m+1). Take the itinerary 1^b1 0^n (b1 odd steps, then n even steps), n to be chosen, k = b1 + n.
1. The prefix is realized by r1 = 2^b1 - 1, with endpoint E1 = 3^b1 - 1 = N - 1. Every r = r1 + 2^b1 s, 0 <= s < 2^n, has that prefix, and r < 2^k.
2. After the prefix the value is u = E1 + N s. The next n steps are all even iff 2^n | u, which fixes s = y mod 2^n where y = -E1/N in Z_2. Then T^k(r) = u/2^n.
3. Write y = s + 2^n h' (h' in Z_2). Since E1 + N y = 0 in Z_2, u/2^n = (E1 + N s)/2^n = -N h'. So T^k(r) = -N h' exactly, and mod 2^m it equals -3^b1 * h, where h = the m-bit window of the 2-adic digits of y at positions n..n+m-1 (LSB = position n).
4. We need h = H := -t * 3^(-b1) mod 2^m. Here y = -(N-1)/N = -a/N with 0 < a = N-1 < N, so y is purely periodic with period L = ord_N(2) = 2*3^(b1-1) (2 is a primitive root mod 3^j for all j). Its digits are those of the real binary expansion of a/N read backwards, so the set of m-bit windows is the same up to the bijection "read the other way": the window at position n equals floor(2^m * {2^p a/N}) for p = L - n - m (mod L).
5. So we need p with 2^p * a mod N in the interval [H*N/2^m, (H+1)*N/2^m). a = -1 mod N, so 2^p a runs over all residues mod N not divisible by 3. The interval has length N/2^m >= 2, hence contains two consecutive integers, one of which is not divisible by 3. Such p exists in [0,L). Take n = (L - p - m) mod L. QED

Bound. b1 <= o + ceil((m+1) log_3 2) - 1, n < L = 2*3^(b1-1), so k*(m) <= b1 + 2*3^(b1-1), doubly exponential in m. Compare the computed k*(m) = 6, 8, 9, 13, 22, 39, 71 (m = 2..8): the bound is astronomically weak. It proves finiteness only. It does NOT give the true order of growth (data: k*(m) / 2^m = 1.5, 1.0, 0.56, 0.41, 0.34, 0.30, 0.28 for m = 2..8).

Numerical check (u7_construct_check.py): the construction is executed with Python big integers and T^k(r) simulated directly. m=2,3,4,5: all 8, 16, 64, 256 keys, 0 failures. m=6: the 448 keys of the classes with b1 <= 11 (7 of 16 classes), 0 failures. This checks the construction, not the proof of step 4-5 beyond these cases.

Not claimed: Lean proof; any sharper bound; behavior of k*(m) beyond the data above.
