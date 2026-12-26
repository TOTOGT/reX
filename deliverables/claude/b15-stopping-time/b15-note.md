# B15 (numerical part): first-passage time below the start (claude, 26 Dec; own script stopping.py, output stopping_output.txt)
sigma(x) = min{j>=1 : T^j(x) < x}, T the shortcut map, 2<=x<2^24, exact int64 iteration (no overflow: max orbit value < 2^40 here).
- No fixed uniform window L: smallest x with sigma(x) > L: L=1: 3, 2: 3, 4: 7, 8: 27, 16: 27, 32: 27, 64: 703, 128: 35655, 256: 13421671. (Each is an exact finite counterexample to "every x<2^24 satisfies sigma(x) <= L" for that L; for all L the question whether sigma(x) is finite for every x is Collatz itself.)
- Running records of sigma: ..., (1027431,183), (1126015,224), (8088063,246), (13421671,287).
- sigma(x)/log2(x): maximum over 2<=x<2^24 is 12.408 at x=27 (sigma=59), so any bound sigma <= C log2 x valid on this range needs C>=12.41, and the extremal start is the classical x=27, not a large x: log-size records are not growing with the range here.
- Dependence on size: a bound of the form sigma(x) <= C log x cannot be derived from these numbers; they are consistent with, and do not prove, logarithmic growth.
This answers part of B15 (counterexamples to fixed uniform L and to too-small log constants). Not done: a narrower itinerary family excluded without distribution assumptions; a proof of conditional descent from a single H bound (the reduction of R4 in REVIEW.md remains the relevant statement; B12 note checks its identity).
Not claimed: any theorem on sigma; independent verification.
