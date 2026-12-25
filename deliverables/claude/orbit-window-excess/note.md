# B5/B8: size-conditioned start-window excess of odd steps (exact finite table, claude, 25 Dec 2026)

Computation (`window_excess.py`, output `window_excess_output.txt`): shortcut map T (x/2 even, (3x+1)/2 odd) on positive integers. For every bit length n = 2..22 and every x of that bit length (all 2^(n-1) values, exact int64 arithmetic, values < 2^62 asserted), o_L(x) = number of odd points among x_0..x_{L-1}, L <= 1500 (windows starting at x itself; the maximal shortcut time to reach 1 for x < 2^22 is 936, at x = 3732423, so every orbit enters the cycle 1,2 inside the window, after which the excess only oscillates by +-1/2 and E(n) is the exact maximum over all L; a first run with L <= 400 gave identical rows). E(n) = max over x and L of (o_L(x) - L/2).

Finding: E(n) is not bounded by n/2: E(5)=10.5 at x=27 (L=45), E(10)=13, E(14)=18.5, E(18)=29.5 at x=230631 (L=253), E(20)=35 at x=837799 (L=304), E(22)=40 at x=3732423 (L=342); E(n)/n = 0.50 (n<=4: the pure run 2^n-1), then 2.10 (n=5), about 1.2-1.4 for n=8..17, and rising 1.64 (n=18), 1.75, 1.76, 1.82 (n=22).
Consequences for candidate inferences (counterexample-first; none is claimed true):
- "odd count in a start window of length L is at most L/2 + n/2 + O(1)" is FALSE already at n=5 (x=27, excess 10.5 > 2.5).
- "excess <= 2 n" holds on this table except x=27 (10.5 > 10); "excess <= 1.5 n" fails first at n=5 (x=27) and again for n >= 18 (E(18)/18 = 1.64).
- Windows starting mid-orbit at a value y < 2^22 are start windows of y and are covered; windows starting at a value y >= 2^22 reached from a smaller x (orbit peaks) are not covered, and nothing is said for x >= 2^22 beyond the extension rows below; the growth of E(n)/n is not extrapolated.
Interpretation: a size-conditioned bound of the form excess <= c log2 x needs c > 1.82 at least (x < 2^22). It is an observed finite table, not a conjecture and not a proof; no population-to-orbit inference is made.
Same-model computation, not independently verified.

Extension (same script, run as `window_excess.py 24 23`, rows appended to the output file): n=23: E=44.5 at x=6649279 (L=365), E/n=1.935; n=24: E=47.0 at x=15733191 (L=416), E/n=1.958. So E(n)/n keeps rising over n=18..24 (1.64, 1.63, 1.75, 1.76, 1.82, 1.94, 1.96); a bound excess <= c log2 x with c <= 1.96 is refuted for some x < 2^24, and the data do not show whether E(n)/n converges. Observed only.
