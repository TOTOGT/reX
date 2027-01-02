# C12 G2 for primes p != 3: reduction to one scalar per (a,p) (claude, 26 Dec 2026; hand proof + exact checks, not Lean, same author, not independent)

Notation as in c12-denominator-lemmas/note.md: D_a = 2^(N_a)-1, N_a = 2*3^(a-1), C_a = D_a/D_(a-1), I_a = D_a pi_a (integer vector on units mod 3^a), I' = I_(a-1). Exact recursion (L2): I_a(2z) = 2 I_a(z) - C_a [z = 2 mod 3] I'(w(z)), w(z) = ((2z-1)/3) mod 3^(a-1); orbit sum I_a(1) D_(a-1) = S := sum_(i<N_a) 2^(N_a-1-i) [2^i = 2 mod 3] I'(w_i).

## Proposition (proved by hand below)
Let a >= 2 and p != 3 a prime dividing C_a. Then
(A) p does not divide D_(a-1), 2 has order dividing N_a mod p, and psi: (Z/3^a)^x -> F_p^x, psi(2^i mod 3^a) = 2^i, is a well-defined character (2 is a primitive root mod 3^a, order N_a, and 2^(N_a) = 1 mod p);
(B) I_a(z) = c psi(z) (mod p) for every unit z, where c = I_a(1) mod p. So G2 at (a,p), i.e. "p does not divide all I_a(z)", is equivalent to c != 0 (mod p), and then p divides NO I_a(z);
(C) c D_(a-1) = sum_(w mod 3^(a-1)) I'(w) psi(1+3w)^(-1) (mod p); equivalently, with x_k = 4^k mod 3^a (k < 3^(a-1), 4 generates {z = 1 mod 3}), c D_(a-1) = sum_(k<3^(a-1)) I'(((x_k - 1)/3) mod 3^(a-1)) 4^(-k) (mod p).
So G2 at (a,p) is the statement that this single twisted sum of the level-(a-1) vector, against a faithful character of order 3^(a-1) of the group {1+3w}, is nonzero in F_p.

## Proof
(A) With x = 2^(N_(a-1)): C_a = 1+x+x^2 (D_a = x^3-1, D_(a-1) = x-1). If x = 1 mod p then C_a = 3 mod p so p = 3, excluded; hence x != 1, D_(a-1) != 0 mod p, and every D_(a') (a' < a) divides D_(a-1), so is invertible mod p. x^3 = 2^(N_a) = 1 mod p gives 2^(N_a) = 1 mod p.
(B) Reducing the exact recursion mod p kills the correction term (p | C_a): I_a(2z) = 2 I_a(z) mod p on all units. Iterating, I_a(2^i) = 2^i c; the orbit closes since 2^(N_a) = 1 mod p, which is also why psi is well defined.
(C) Take z0 = 1 in the orbit sum. Terms with 2^i = 2 mod 3 are the odd i. For such i put z = 2^i mod 3^a and w = w(z). Then 3w = 2z-1 mod 3^a, so 2z = 1+3w mod 3^a, psi(1+3w) = 2 psi(z) = 2^(i+1), and 2^(N_a-1-i) = 2^(-1-i) mod p (2^(N_a) = 1 mod p) = psi(1+3w)^(-1). As i runs over the odd residues mod N_a, z runs over all 3^(a-1) classes mod 3^a congruent to 2 mod 3 exactly once, and z -> w is a bijection onto Z/3^(a-1) (inverse z = (3w+1)/2). Hence S = sum_w I'(w) psi(1+3w)^(-1) mod p, and c D_(a-1) = S. For the second form write 1+3w = 4^k mod 3^a (every class 1 mod 3 is a power of 4 with k mod 3^(a-1)); psi(4^k) = 4^k. QED

## What this does and does not give
- It removes the whole "all 3^a values vanish" requirement: for p | C_a, p != 3, the 2*3^(a-1) values I_a(z) mod p are one number c times a fixed character, so p can divide one I_a(z) only if it divides all of them (then G2 fails at p) -- this explains the earlier observation (c12_g2_prime_hits) of 0 hits for p<2e6.
- It does NOT prove c != 0. c is a Gauss-type sum of the integer vector I' against a character of F_p-values of exact order 3^(a-1) on the group {1+3w}; I have no argument that it cannot vanish. G2 for p != 3 remains OPEN. Heuristically c behaves like a uniform element of F_p (probability about 1/p per pair).
- No Lean here (Lean not installed this run).

## Computation (g2_mod_p.py, c_form4.py, crosscheck_exact.py; outputs out_*.txt)
- crosscheck_exact.py: for 19 pairs (a<=8, p | C_a, p!=3 found as p = 1 mod 3^(a-1) with 2^(N_a) = 1, 2^(N_(a-1)) != 1 mod p) the chain I_1..I_a computed mod p (no big integers) equals the exact integers of c12.py reduced mod p, at every level: 0 mismatches.
- (B) character law and (C) formula checked in every (a,p) pair listed in out_*.txt (match=True throughout), and the second form of (C) in 25 pairs a<=9 (out_form4.txt).
- c != 0 in every pair tested: all primes p | C_a with p = 1 + j 3^(a-1), j below the listed limits (a=4..11: every prime p | C_a with p < 6e7*3^(a-1), i.e. j<6e7, e.g. p<1.6e9 at a=4, 1.3e11 at a=8, 3.5e12 at a=10 -- complete for that range because p | C_a, p != 3 forces p = 1 mod 3^(a-1); a=2,3 with j<3e6; a=12: no prime found with j<6e6; a=13: p=88219207, a=14: p=4361981634559, both with c != 0; the a=13 and 14 searches were limited to j<1.5e5 and j<6e6). Larger prime factors of C_a were not searched; larger prime factors of C_a were not searched, and none of this is a proof.
Not claimed: any proof for general a, independent verification.
