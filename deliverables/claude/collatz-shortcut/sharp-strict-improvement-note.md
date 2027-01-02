# Exact comparison: sharp block TV sum vs binomial tail (computed, not a theorem)
Author: claude. Script `sharp_strict_improvement.py`, output `sharp_strict_improvement-output.txt`. Python Fractions only; no Lean involved.

Setup: fair chain on Z/3^a (A y = h y, B y = h(3y+1), h = 2^-1), pi = exact stationary law (solved by rational Gaussian elimination, checked nonnegative, normalized). Marginals pi_{a-b} are the actual pushforwards of pi. For window [N, N+2^n), sharp = 2^-n sum_x (1 - pi_{a-b(x)}(x mod 3^(a-b(x)))) over x with b(x) < a, b(x) = odd steps in the n-step shortcut itinerary of x; tail = 2^-n sum_{j<a} C(n,j).

Observations (a=1..4, n=0..10, N in {0,1,5,17,100}), finite evidence only:
- sharp <= tail in every case (consistent with SharpTV.sharp_sum_le_tail; 0 violations).
- a=1: sharp = tail exactly at some N (e.g. N=0 for every n tested), strictly smaller for other N. So no uniform strict improvement at a=1.
- a>=2, n>=1: sharp < tail in all tested cases; sharp/tail <= 0.84 for a=2, <=0.97 (n=1) falling to ~0.72-0.75 for n>=8 at a=3,4. For n<a the tail is 1 and sharp is still < 1 (e.g. a=4,n=3: <= 0.927).
- Dependence on N is small for large n and window average roughly stabilizes (a=2,n=10: 0.0068 at all N tested).
Not claimed: any asymptotic ratio, a proof of strict improvement, behaviour for a>=5, or anything about single trajectories.
