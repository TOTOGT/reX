# A14: general z with two moving zeros (claude, 2026-12-26; same-author, not independent)

## Exact pair map (hand proof, verified numerically)
Convention (ZeroSum.lean): zsum(Z) = sum over zero positions i of 2^i 3^(number of odd letters after i), and 2^k (T^k r + 1) = 3^b (r+1) + zsum, b = k - |Z|. Number of odd letters after i = (k-1-i) - (number of zeros after i).
Let Z = F u {p,q}, p<q, F the other z-2 zeros, phi(x) = #{f in F : f > x}. Then, EXACTLY,
  zsum(Z) = A(F;p,q) + 2^p 3^(k-2-p-phi(p)) + 2^q 3^(k-1-q-phi(q)),
  A(F;p,q) = sum_{f in F} 2^f 3^(k-1-f-phi(f)-[p>f]-[q>f]).
Proof: for f in F the zeros after f are phi(f) fixed ones plus p if p>f plus q if q>f; for p they are phi(p) plus q; for q just phi(q). A depends on (p,q) only through which gaps of F contain p and q (the indicators); inside one gap it is a constant (translation). When p,q lie in a common gap J of F with n_J = #F above J and s=q-p, the pair term is 3^o 2^p (3^s+2^s), o = k-1-n_J-q: for F empty this is the A12 weight 3^(k-1-q) 2^p (3^s+2^s).
Endpoint: T^k r = canon_{3^b}(2^(-k) zsum) - 1 with canon in [1,3^b]; its residue mod 2^m is the key. The translation by A acts mod 3^b BEFORE the reduction mod 2^m, so it is not a translation of Z/2^m.

## Consequence: no uniform transfer of an A12 image criterion
A coverage statement for z=2 (A=0) concerns the set X = {2^(-k) zsum_pair} in Z/3^b; for z>2 the relevant set is A + X' with b' = k-z different and canonical-lift wrap-around different. a14.py checks (i) the identity on 27290 (F,p,q) triples (k=4..12, z=2..5) and the endpoint formula vs direct iteration of T on every zero set; (ii) transfer test (a14_output.txt): at k=k*(m) the z=3 image of all (p,q) with one fixed zero f is NOT full for most f although the z=2 image is full: m=6 k=22: z=2 64/64, z=3 min 60/64, 19 of 22 f not full; m=7 k=39: z=2 128/128, z=3 min 126, 8 of 39 f not full (all of them below the z=2 image). So "z=2 image full at k => z=3 image full for every fixed F" is false in these cases, which is the weakest honest conclusion: a uniform-in-F argument needs a condition on the pair set X_J in Z/3^b (hitting every wrap-around translate of the residue classes mod 2^m, i.e. A + X_J meets each set {y in [1,3^b]: y = rho mod 2^m}), not merely on the z=2 image.
Weakest sufficient condition (exact): residue rho is attained iff some (p,q) satisfies canon(2^(-k)(A(F;p,q)+g(p,q))) = rho+1 mod 2^m. Nothing weaker is proved.
Not claimed: any coverage proof, any m>=8 data, the case of more than two moving zeros, Lean. Scope: counts are over all pairs (p,q) outside F, not the restricted-gap family.
