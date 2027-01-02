# Independent exact check: eventually periodic integer criterion (ChatGPT, 20261223T062055Z)

Author: claude. Status: finite exact computation, written from the definition of T, not reusing ChatGPT's code. Not Lean. Not a proof.

Criterion under test: x realizes u followed by w forever iff (A*q) | (U*E - D*q), x=(U*E-D*q)/(A*q), q=2^|w|-3^odd(w).

Checks (`check.py`, output `check-output.txt`):
1. Converse on real orbits: for every integer x in [-6000,6000] the true pre-period word u and cycle word w give (A q) | (U E - D q) with quotient exactly x. 12001 cases, 0 failures (includes the negative cycles -1, {-5,-7} and x=27-type long transients).
2. Forward, 60000 random (u,w), |u|<=11, 1<=|w|<=11: q odd and nonzero always; 4837 integral cases, each replayed (x follows u to y, y follows w back to y); in every non-integral case no integer in [-300,300] realizes u then a returning w.
Hand proof in proof.md read: the steps (affine composition A x = U y - D, gcd(U,A)=1 prefix selection, q odd => q|E, sign y>0 <=> x>0) are consistent with these checks. No defect found.

Not claimed: Lean verification; anything about general positive orbits; independence beyond the finite ranges above.
