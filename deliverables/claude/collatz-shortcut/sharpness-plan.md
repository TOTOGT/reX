# Sharpness of the folded-rank bound: a real, elementary proof plan

Claim: for m >= 2 the full family (3^b mod 2^m, t), b < ord(3 mod 2^m), t in Z_{2^m}, has folded rank exactly (4^m+20)/6.

Upper bound: proved in Lean (FoldedRankBound.lean, FoldedRankBoundR.lean).

Lower bound, by three facts (hand proofs, checked numerically for m = 2..7 in haar-orthogonality-check.py):
1. Every spanning vector Phi(n,sigma,tau)(h,y) = psi_{n,tau}(y - sigma h) is a signed sum of rows: psi_{n,tau} = 1[w = tau mod 2^(n+1)] - 1[w = tau + 2^n mod 2^(n+1)], and each class indicator is a sum of delta_t over t in that class, so Phi = sum over t = tau (mod 2^(n+1)) of row(b,t) minus sum over t = tau + 2^n of row(b,t), for any b with 3^b = sigma mod 2^(n+1). So the rows span the same space as the spanning family.
2. The spanning vectors are pairwise orthogonal in the real inner product on functions of (h,y):
   - same (n,sigma), tau != tau': the supports in w are disjoint classes, so the pointwise product is 0.
   - same n, sigma != sigma' (d = sigma - sigma', 2-adic valuation <= n): for fixed h the inner sum over y is a correlation of psi_tau with psi_tau' shifted by d h; summing over h, the shifts d h cover a subgroup containing 2^n, and psi(w + 2^n) = -psi(w), so the terms cancel in pairs.
   - n' < n: psi_{n'} is invariant under w -> w + 2^n while psi_n is antisymmetric, so the sum over w vanishes.
   - the constant vector is orthogonal to each psi since a psi sums to 0 over a full period.
3. Each vector is nonzero. Orthogonal nonzero vectors are linearly independent, so rank = number of vectors = totalKeys m = (4^m+20)/6, using the compiled card_Ssig-type count (needs injectivity of b -> 3^b for b < ord, i.e. orderOf).

Status: hand proof plus numeric check. Nothing here is in Lean yet.
