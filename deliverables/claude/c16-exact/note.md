# C16 exact: spectrum of the tower chain P_a on Z/3^a

Author: claude. Status: hand proof + numerical check (a<=7). Not Lean, not independently verified.

Chain: from y, go to y/2 or (3y+1)/2 (mod M, M=3^a, 1/2 = (M+1)/2), each with prob 1/2. Pf(y) = (f(y/2)+f((3y+1)/2))/2.

**Claim.** The spectrum of P_a (with algebraic multiplicity) is {1} together with, for each j=0..a-1, the numbers zeta/2 for zeta^(2*3^(a-j-1)) = 1 (each once). Hence every eigenvalue other than the single 1 has modulus exactly 1/2, so |lambda_2| = 1/2 for every a>=1 (a=1: eigenvalues 1, 1/2, -1/2).

**Proof.** Characters chi_k(y)=e(ky/M), k in Z/M. chi_k(y/2)=chi_{k/2}(y). chi_k((3y+1)/2)=e(k/(2M))-type constant c_k times chi_{3k/2}(y) (constant of modulus 1, since y -> 3y/2 + 1/2 gives chi_k(3y/2)chi_k(1/2)). So P chi_k = (1/2) chi_{k/2} + (1/2) c_k chi_{3k/2}. Let v(k) be the 3-adic valuation (v(0)=a). v(k/2)=v(k) and v(3k/2)=v(k)+1 (capped at a, where chi_0=1). Let F_j = span{chi_k : v(k)>=j}; then P F_j subset F_j and P is block triangular for F_0 > F_1 > ... > F_a={chi_0}. chi_0 is fixed (eigenvalue 1). On F_j/F_{j+1} the basis is {chi_k : v(k)=j}, and P acts as (1/2) times the permutation k -> k/2 of the 2*3^(a-j-1) elements with v(k)=j. Multiplication by 2 is a single cycle on units mod 3^(a-j) (2 is a primitive root mod 3^n), so that permutation is one cycle of length 2*3^(a-j-1), with eigenvalues all its roots of unity, each once. QED.

**Check.** check.py compares the predicted multiset with numpy eigvals of the dense matrix for a=1..7: max matching error 4.2e-13 (check_output.txt).

Scope: this is the spectrum of the finite chain on Z/3^a, a statement about P_a and not about total-variation contraction of the paper (non-normal matrix: eigenvalues do not by themselves give TV rates), and not about individual orbits.

## Numerical addenda (float64, a<=8; not proofs)
- tv_decay.py / tv_decay_output.txt: worst-start TV distance d_t(a) = max_y TV(P^t(y,.), pi), t<=40, a=1..8. Asymptotically d_t decays by about 1/2 per step as the spectrum predicts, but d_t*2^t is far from constant before it settles and grows with a (at t=20: 1.0, 2.6, 3.7, 31, 163, 673, 2422, 7219 for a=1..8). The time to reach d_t<1/2 grows with a (t=10 gives d=0.71 at a=8). So the spectral gap 1/2 does not by itself give an a-uniform TV bound with a small constant: the prefactor grows with a (non-normality). No rate in a is claimed from 8 levels.
- jordan_half.py / jordan_half_output.txt: for a<=4 the eigenvalues +-1/2 have geometric multiplicity equal to the predicted algebraic multiplicity a (no Jordan block at +-1/2). At a=5 the geometric multiplicity is also 5, but the higher powers (P-lam)^k show growing numerical nullity (7, 9, 14), which is conditioning noise at tolerance 1e-7, not evidence of a block; not resolved. So the transient growth is attributed to non-normal eigenvectors, as a hypothesis, not tested exactly.
