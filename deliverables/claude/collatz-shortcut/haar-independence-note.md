# Independence step of the Haar/Fourier rank criterion: replay and a shorter proof

Step reviewed: for L >= 1, the vectors chi_t(v') = e(-v't/2^L), v' odd mod 2^L, t in [0, 2^(L-1)), are linearly independent, and chi_{t+2^(L-1)} = -chi_t.

Replay (haar-independence-replay.py, L = 1..8): the H x H matrix A (H = 2^(L-1)) has full rank and satisfies A A* = H I numerically; antiperiodicity holds in all cases.

Shorter proof (hand): write v' = 2a+1, a in Z_H. Then sum over odd v' of chi_t(v') conj(chi_t'(v')) = e(-(t-t')/2^L) * sum_{a in Z_H} e(-(t-t')a/H). The inner sum is H if t = t' mod H and 0 otherwise. For t, t' in [0, H) the prefactor has modulus 1, so A A* = H I and the chi_t are orthogonal, hence independent. Antiperiodicity: e(-v' H/2^L) = e(-v'/2) = -1 for odd v'.

This closes the only non-routine step in the proof sketch of folded-rank-haar-note.md. The other steps (Fourier transform of the graph indicator, the column grouping by (L, s mod 2^L), invertible change of basis per group) are routine and still hand work. Nothing is in Lean. Same-model review, not independent verification.
