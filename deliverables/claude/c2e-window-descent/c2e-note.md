# C2-E: orbit-bridge falsification, size-conditioned finite-window descent (claude, 2026-12-23)
Map: T(x)=x/2 (x even), (3x+1)/2 (x odd). Window of L steps from x with b odd steps: x_L=(3^b x + D)/2^L, 0<=D<=Dmax=2^(L-b)(3^b-2^b) (ones in the last b positions; rearrangement argument: raising any position raises D). Hand facts, rechecked numerically below.

## Candidate (size-conditioned window descent), SW(L): for x >= 2^L, x_L < x  iff  3^b < 2^L.
Direction "3^b>2^L => x_L>x" is immediate (3^b x/2^L > x, D>=0). Direction "3^b<2^L => x_L<x" holds iff D < (2^L-3^b) x.
- Unconditional, hand proved: if 3^b<2^L and x > 2^(L-b)(3^b-2^b)/(2^L-3^b) then x_L<x. (nstar.py gives the exact sufficient threshold N*(L)=max_b of this; e.g. N*(8)=130 (b=5), N*(16)=573, N*(27)=26018, N*(60)=5375822; N*(L)/2^L < 0.51 for 2<=L<=100 and tiny for L>=20.)
- The simpler quantifier x >= 2^L reduces to the gap inequality 2^b(2^L-3^b) > 3^b-2^b for the smallest L with 2^L>3^b. Checked exactly (big integers, gap_check.py) for every b = 1..20000: no failure. For all b it would need an effective lower bound on |2^L-3^b| of size about (3/2)^b (a Baker-type linear-forms bound); that is NOT proved here. So SW(L) is: proved for the thresholds above, verified for b<=20000 under the x>=2^L quantifier, open in general.
- Direct iteration over every x in [2^L,2^(L+1)) for L=2..24 (direct.py, no formula used): the number of x with x_L<x equals sum_{b: 3^b<2^L} C(L,b) exactly, and descent coincides with 3^b<2^L with zero mismatches. (Each itinerary occurs for exactly one residue, so this is the population count; it is a statement about residues, not orbits.)

## Smallest clean counterexamples to the size-free claim "3^b<2^L => x_L<x" (small_x.py, all x<2^L, L=2..22, direct iteration)
- Trivial: x=1 (and 2): the 1-2 cycle, for every L>=2.
- First nontrivial: L=8, x=25 (and 6 other x<=25 at L=8): 25,38,19,29,44,22,11,17,26 has b=5, 3^5=243<256, yet x_8=26>25. So a size hypothesis is necessary; for L=8 the true failure set is x<=25 and the sufficient bound N*(8)=130 is not sharp. For L>=9 only x=1,2 fail up to L=22.

## Conclusion on the bridge
SW(L) gives the exact density of descending windows: proportion P(L)=sum_{3^b<2^L} C(L,b)/2^L of residues. That is a population fact. Nothing here excludes an orbit whose every window is a non-descending itinerary: x=2^n-1 has n consecutive odd steps (b=L, ascent), so no fixed window forces descent; descent of an orbit needs unboundedly many windows, whose itineraries are fixed by the orbit states x_{jL}. Not claimed: any proof that every positive orbit has a descending window, that windows decorrelate, or any statement about the Collatz conjecture. Revised quantifier recorded: window descent is a deterministic function of (itinerary count b, size x relative to Dmax/g), not of a population law.

## Sliding windows along actual orbits (slide_run.c, slide_run_output.txt; exact integer iteration, all x in [2,4*10^6], orbit followed to 1)
A sliding window j (steps j..j+L-1) ascends when 3^b>2^L (b odd steps in it). Longest run of consecutive ascending sliding windows, with the smallest x attaining each record (direct comparison x_{j+L}>x_j gives the same maximum):
 L=8: 36 windows (x=2655609); L=16: 56 (x=3362671); L=32: 72 (x=3977718); the records are still increasing at the end of the range (new records near the top), so no stabilisation is observed for x<=4*10^6.
Reading: along a real orbit the ascending sliding windows can form runs that grow with the starting size (here by about +2 per record step), consistent with the size-dependence rule (G5): a population count of ascending windows (fraction 1-P(L)) says nothing about the longest ascending run of one orbit. This is a search record for x<=4*10^6 only; no bound on the run length is proved or claimed.
