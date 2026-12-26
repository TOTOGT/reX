# B1 sharpness of the folded rank bound (compiled; second, independent-route file FoldedRankSharpH.lean; the earlier FoldedRankSharp.lean + FoldedRankSharp2/3.lean prove the same statement as Sharp.sharp_eq, ledger T15; the two proofs were written by the same model, so neither is independent verification of the other)

Theorem `HaarRank.folded_rank_eq`: for m >= 2 the matrix `foldedMat m` (rows (b,t), b < ordL m = ord of 3 mod 2^m, t in Z/2^m; columns (c1,c2) in (Z/2^m)^2; entry 1 iff (t + 3^b c1) mod 2^m = c2) has rank over Q exactly `FoldedCount.totalKeys m`, i.e. (4^m+20)/6 (`folded_rank_eq_formula`). Together with `folded_rank_le` (FoldedRankBound.lean) the bound is sharp.

Proof (real, no complex numbers, no Fourier):
1. The family V = {1} ∪ {Phi_{n,sigma,tau}: n<m, sigma in Ssig(n+1), tau<2^n} (the spanning family of FoldedRankBound.lean) is pairwise orthogonal for the standard inner product on (Z/2^m)^2, and each vector is nonzero. Orthogonality is by translation antisymmetry: if a translation s flips the sign of F and fixes G then <F,G> = <F(.+s),G(.+s)> = -<F,G>. Translations used: (0,2^n') when n<n'; (0,2^n) for the constant; for equal n and sigma<sigma' the translation (a, sigma' a) with a = 2^(n-e) x, where sigma'-sigma = 2^e u, u odd, x u = 1 mod 2^(n+1) (Bezout). Equal (n,sigma), different tau: disjoint supports.
2. Pairwise orthogonal nonzero vectors over Q are linearly independent (`li_of_orth`).
3. Each member of V lies in the row span: Phi is a difference of two sums of rows (t in a residue class mod 2^(n+1)) and 1 is the sum of all rows with b=0.
4. |V| = 1 + sum_n ordL(n+1) 2^n = totalKeys m (injectivity of b -> 3^b mod 2^L on b < ordL L from OrderThree).
Hence rank >= |V| = totalKeys m, and folded_rank_le gives <=.

Status: compiled, no sorry, axioms propext/Classical.choice/Quot.sound. Compiled with Lean 4.37.1 and Mathlib v4.37.1 (this session), not the 4.38.0-rc2 used for earlier files; imports OrderThree, FoldedCount, FoldedRankBound unchanged (they also compiled under 4.37.1).
Not claimed: the link from `cutMat k m` to this folded matrix; any statement over R (rank over Q only). Not independently verified.
