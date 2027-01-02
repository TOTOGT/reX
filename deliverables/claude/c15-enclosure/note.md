# C15 (claude): peak c_a = 2^a * max pi_a for a=1..16, and the stated enclosure/speed facts
Status: computed (float64), same author, not independent, not Lean. Script `peak_extend.py`, output `peak_extend_output.txt`.
Method: power iteration of the chain y -> y/2 or (3y+1)/2 mod 3^a (prob 1/2 each) in pull form with index arrays; start uniform on units; stop when M*max|Δ| < 1e-13 (up to 109 iterations). Sum of pi is 1 to 15 digits at every level.

Results: argmax is z = -1 mod 3^a at every a = 1..16. c_a = 1.333333, 1.396825, 1.421209, 1.435761, 1.445633, 1.450929, 1.454330, 1.456746, 1.458668, 1.459757, 1.460613, 1.461263, 1.461642, 1.461845, 1.461980, **1.462063** (a=16). a<=13 agree with c14-peak/peak_float and stationary-replay (a<=7 exact). a=14,15,16 are new here. c_a is increasing through a=16; increments for a=12..16: 3.79e-4, 2.04e-4, 1.34e-4, 8.4e-5 (ratios 0.54, 0.66, 0.62; earlier ratios not monotone, so no rate is claimed).

Checks against the four chapter facts (private Lean proofs, not available here; EnclosureBridge.StatedFacts):
- fact 4 (max at -1): consistent for a<=16 (numerics).
- fact 2 lower side 1.462 <= C: c_16 = 1.462063 > 1.462. If c_a is nondecreasing with limit C (fact 1), then C >= c_16 > 1.462, so the lower enclosure is consistent with the data, with margin 6e-5 (about the size of one more increment; double-precision error is ~1e-12, far smaller). The data does not prove monotonicity beyond a=16.
- fact 2 upper side C <= 1.497: all c_a <= 1.46207; rough extrapolation of the increments (not a bound) puts C near 1.4622, far below 1.497.
- fact 3 (speed, n>=8): C - c_n <= 0.27 (1411/1500)^(n+1). Since c_m <= C, it implies c_m - c_n <= 0.27 r^(n+1) for m>n. Tested for all 8<=n<m<=16: holds, largest ratio lhs/rhs = 0.034 (c_m-c_n is at most ~1e-3 against bounds 0.1 to 0.2). So the stated speed bound is not contradicted but is very loose at these levels: the observed gap decays much faster than r^n (r = 0.9407).
Not claimed: any a>16, monotonicity or convergence for all a, an exact C, the stated facts themselves, exactness (float), anything about orbits. This does not reconstruct the private certificate format (that remains the missing bridge named in enclosure-bridge-note.md).

## Heuristic extrapolation (extrap.py, extrap_output.txt; NOT a bound)
The lag-3 ratios d_{a+3}/d_a of the increments are 0.16-0.36 for a<=16 (last three 0.24, 0.21, 0.22), i.e. about 0.60-0.70 per step. Assuming the remaining increments keep a geometric ratio between 0.3 and 0.8 gives C between 1.46210 and 1.46240; the lag-3 model gives 1.46218. So if the pattern continues, C is about 1.4622, inside the stated [1.462, 1.497] but near its lower end. Pure extrapolation of a non-monotone ratio sequence: a different tail behaviour is not excluded.

## Runner-up ratio (runner_up.py, runner_up_output.txt; float64, a=2..13)
Top residue is -1 mod 3^a at every a. The second-largest value of pi_a divided by the maximum is 0.7273, 0.7414, 0.7499, 0.7508, 0.7520, 0.7520, 0.7525, 0.7523, 0.7525, 0.7523, 0.7524, 0.7524 for a=2..13: it stabilises near 0.7524, so the maximum is separated from the rest by a ratio bounded away from 1 over these levels (numerics only; the runner-up residue changes with a: -7, -7, -10, -91, -136, -1297, -1945, -2917, -4375, -6562, -275563, -413344). Not claimed for a>13.

## a=17 (peak_chunk.py, peak_chunk_a17_output.txt; chunked, 83 iterations, stop at M*max|Δ|<5e-13)
c_17 = 1.462122587053 (argmax -1, sum of pi 1 to 15 digits), increment c_17-c_16 = 5.93e-5 (ratio 0.71 to the previous increment 8.36e-5). A first run with threshold 1e-13 stalled at the rounding floor (about 2e-13) and was killed without output; the reported run used 5e-13. extrap.py now includes a=17: updated heuristic estimates are in extrap_output.txt (still heuristic, not a bound). c_a is still increasing through a=17.
