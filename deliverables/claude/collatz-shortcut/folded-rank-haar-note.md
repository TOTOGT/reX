# Folded cut-rank: exact criterion by a 2-adic (Haar-type) functional family

Status: mathematical argument written here (not Lean-compiled); checked by exact computation, see below. Author: claude. Not independently verified.

## Setting
M = 2^m. For a finite set R of pairs (s,t), s odd mod M, t mod M, let G_{s,t} in C^{Z_M x Z_M} be the indicator of {(h, t+sh)}. The folded cut-matrix rows are G_{s,t} for (s,t) = (3^b mod M, T^k r mod M) over r in [0,2^k) (all-zero rows dropped). Rank depends only on the set R of distinct pairs, and equals dim span{G_{s,t} : (s,t) in R}.

## Theorem (exact rank criterion)
For (s,t) in R and L = 1..m put the "ball" key (s mod 2^L, t mod 2^(L-1)) and sign eps_L(t) = (-1)^(bit L-1 of t). Let
  F_0 = sum_{(s,t) in R} e_{(s,t)}    (all-ones functional on C^R),
  F_{L,sigma,tau} = sum over (s,t) in R with s = sigma (mod 2^L), t = tau (mod 2^(L-1)) of eps_L(t) e_{(s,t)}.
Then rank{G_{s,t}} = dim span of {F_0} union {F_{L,sigma,tau}} (a space of functionals on C^R).
Equivalently rank = |R| - dim{c in C^R : c(B+) = c(B-) for every ball, and total sum 0}, where B+/- are the halves t = tau resp. tau + 2^(L-1) mod 2^L, c(B) = sum of c over B.

## Proof sketch
Fourier transform in both variables: G^_{s,t}(u,v) = M e(-vt/M) [u + s v = 0 mod M]. So G^_{s,t} is supported on the points (-sv, v). Write v = 2^j v', v' odd, L = m - j. The point (-sv,v) depends on s only through s mod 2^L (distinct s mod 2^L give distinct points, for fixed v; different v give different points). So the matrix W with rows (s,t), columns the points, splits into column groups (L, sigma = s mod 2^L); on group (L,sigma) the row has entries e(-v't/2^L) over odd v' mod 2^L when s = sigma mod 2^L, and 0 otherwise (for L=0: the single column v = 0, entry 1). The functions t -> (v' -> e(-v't/2^L)) on the 2^(L-1) odd residues satisfy chi_{t+2^(L-1)} = -chi_t, and chi_t for t in [0,2^(L-1)) are linearly independent (DFT over a=(v'-1)/2 composed with a diagonal phase). Hence a column group contributes, after a change of basis of its columns, one column per tau mod 2^(L-1), with entry eps_L(t) on rows with s = sigma mod 2^L and t = tau mod 2^(L-1). These columns are exactly F_{L,sigma,tau}; the L=0 column is F_0. Column rank of W = rank. QED (change of basis is invertible per group, so rank is preserved).

## Consequences (all elementary from the criterion)
1. Upper bound rank <= keyM = |R| (trivial) and lower bound keyH: the level L=m functionals have keys (s mod M, t mod H); each such key class is a single functional, and distinct classes have disjoint support, so these alone have rank = number of classes whose functional is nonzero = keyH, hence rank >= keyH. (Reproves the folded lower bound.)
2. The defect |R| - rank is the dimension of the c-space above: for (k,m) = (4,2), R = {1,3} x {0,1,2} has 6 elements and rank 5, so the kernel is one-dimensional, spanned by G_{1,0}+G_{1,2} = G_{3,0}+G_{3,2} found earlier (checked by hand: F_0 gives 1+1-1-1=0; level 1 gives eps(0)=+,eps(2)=+ so 0; level 2 balls (1,0 mod 2) and (3,0 mod 2) each give +1-1=0 since eps_2(0)=+, eps_2(2)=-).
3. For r in the folded matrix, R is determined by the set {(3^b, T^k r)}; no formula in (k,m) alone follows from this, but the criterion is a polynomial-time exact rank computation, replacing the 2^m-column matrix by at most 1 + sum_L |classes| functionals.

## Evidence (exact, reproducible)
- `folded-rank-haar.py`: for all 66 (k<=8, m<=min(12, ceil(k log2 3)+1)) cases, rank from the criterion equals rank of the explicit matrix (mod-p elimination) AND equals the rank in `folded-rank-table.txt` (all 66 agree, diff empty).
- `folded-rank-haar-ext.py` / `folded-rank-haar-ext-output.txt`: k=9..12, m<=9: 36 further cases, 0 mismatches.
- 300 random pair sets R (m<=6): criterion = explicit rank in all.
Computations use rank mod p = 2147483629 (a lower bound for the char-0 rank; the Fourier argument is over C, and the small cases also agreed with the float rank in the earlier table). Not claimed: closed formula in (k,m); Lean formalization; independent replay.
