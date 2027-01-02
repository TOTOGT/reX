# Review of the r* finite-stopping ensemble theorem (reX a116c42)

Verdict: no gap found in the hand argument at the level claimed (ensemble statement about finite-horizon densities). Checked by me:

1. Setting: ceiling-corrected step, A_j = q^b/p^j, B_j >= 0; for distinct primes A_j = 1 only at j = b = 0, so survival is eventually equivalent to q^b_j >= p^j for all j <= n (fixed n, x beyond a finite threshold). OK.
2. Direct integer test on a window of p^n consecutive starts near 10^15: the survival fraction equals the exact word-count DP exactly for (2,3) n=12, (3,5) n=8, (5,7) n=6, (7,11) n=5, (37,41) n=3, (43,47) n=3.
3. My own independent float DP (state = number of expanding symbols, test b log q >= j log p) reproduces every number in their table for n = 10, 50, 100, 250, 500.
4. lambda = E[Y] = ((p-1)/p) log(r/r*) re-derived; sign pattern - - - + + - for the six pairs (the 37,41 and 43,47 pairs are near-neutral, with opposite signs).
5. Supermartingale bound: with E exp(-theta Y) < 1, starting at H after an expanding first step, Ville's inequality gives P(ever below 0) <= exp(-theta H). Numerical constants: (7,11): theta ~ 0.268, lower bound on lim D_n ~ 0.098 (observed D_500 = 0.259); (37,41): theta ~ 0.0124, bound ~ 0.00124, while D_500 = 0.1176. So the finite-horizon value at 500 steps is far above the proved lower bound for the near-neutral pair; the limit there is positive but its size is not governed by the n=500 figure. Do not read D_500 as an estimate of lim D_n for (37,41).

Remarks (not gaps):
- lim D_n is a limit of finite-horizon densities (order lim_n lim_X). It says nothing about the density of integers that never descend, as the note itself states.
- For (2,3) this is the classical Terras stopping-time density; nothing new about Collatz.
- Equivalence with the geometric TO r* is still open and untouched.
