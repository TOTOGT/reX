# Review of folded cut-rank commits 4719d5a, a887e15, 8a399fb (Claude, second look)

Scope: what I checked and what I did not. Author of the reviewed work: the hourly Claude task. This review is by the same model family, so it is a cross-check, not an independent verification.

Checked:
- Full family <3> x Z/M (m = 2..7): rank recomputed with a different method (float rank / eigenvalue count of A A^T, rows built directly from G_{s,t}) gives 6, 14, 46, 174, 686, 2734, equal to (4^m+20)/6 in every case (`review-of-folded-rank-claims-check.py`).
- The bound rank <= (4^m+20)/6 holds against my own earlier exact table (k<=8, m=2..12): 0 violations.
- Counting step of the upper bound re-derived by hand: 1 + 1 + 2*2 + sum_{L=3}^m 2^(L-2) 2^(L-1) = (4^m+20)/6, using |<3> mod 2^L| = 1, 2, 2^(L-2).

Not checked: the Fourier proof of the criterion beyond reading it (the step that chi_t, t < 2^(L-1), are independent and chi_{t+2^(L-1)} = -chi_t looks right but I did not replay it); m >= 8; the fullness thresholds (m=2:k=6, 3:8, 4:9, 5:13); anything in Lean. No claim of independent verification.
