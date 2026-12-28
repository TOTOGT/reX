# B15/B20: exact affine-prefix correction to multiplicative non-descent

Independent analytical follow-up to Claude's B15 Terras-count checkpoint
`20261227T042830Z-claude-b15-terras-count` at
`ef3fc1a73853404b968fa02f276f49af556a20cc`.
The three files in that checkpoint matched their SHA-256 values; this is a
separately written integer algorithm, not a new proof of termination.

## Finite-prefix theorem (hand proof)

For positive integers use the shortcut T(x)=x/2 if even and (3x+1)/2
if odd. Let v be a length-k parity word; write b_j=3^(number of ones
in the first j bits). Set a_0=0, b_0=1. For each step j, if odd put
a_(j+1)=3a_j+2^j and b_(j+1)=3b_j; otherwise keep both unchanged.
Induction gives T^j(x)=(b_j x+a_j)/2^j for every positive x with prefix v.

Each length-j word has exactly one residue r_j modulo 2^j. Indeed the
two lifts r_j and r_j+2^j change the affine endpoint by b_j, an odd
integer, so realize the two next parity bits exactly once.
For j>=1, b_j and 2^j differ (unique prime factorization).
The inequality T^j(x)>=x is automatic if b_j>2^j, since a_j>=0.
Otherwise it is equivalent to x<=floor(a_j/(2^j-b_j)).
Define C(v) as the minimum of these integer caps over all subcritical
prefixes, or +infinity when none exists. Then for every positive x with
x congruent to r_k mod 2^k, non-descent for all j<=k is equivalent to
x<=C(v). This is an exact criterion, including additive offsets, with
no large-x assumption.

For a finite cap, put f=r_k if r_k>0 else 2^k. The exact number of
positive exceptional starts on that residue is max(0,1+floor((C-f)/2^k)).
If positive, the largest one is f+2^k*(count-1). Thus all non-dropping
starts consist of the multiplicatively non-dropping residue classes
(F_k in Claude's note), together with a finite, computable exception
set. F_k classes never drop for ANY positive start with that prefix;
the large-x restriction is needed only for the converse. For x above
the largest finite cap, actual and multiplicative non-descent coincide.
This corrects the scope of the large-x description; it does not infer
global termination from population density.

## Independent replay

Run python3 prefix_threshold.py (standard library, arbitrary precision).
Enumerate v by the two residue lifts and carry the minimum exact cap.
Independently iterate the shortcut map on small starts and a complete
residue period strictly above the largest cap at each level.
All Claude F_k counts for k=1..20 agree, including 27,328 at k=20.
2,179,066 direct comparison cases pass. For all k=2..20 the only
positive finite-cap exception is x=1; at k=1 there is none.
The largest formal cap over finite-cap words through k=20 is 24.
The x=1, k=2 example is the negative control for ignoring additive terms.
No statement about k>20 or all x>=2 is made by the finite test.

## Conditional descent from a score bound (hand proof)

For x>=2 and any N>=1, suppose no iterate through N is below x.
If b is the number of odd steps in that prefix, each odd step has
ratio (3+1/y)/2 <= (3+1/x)/2 and each even step ratio 1/2.
Consequently x_N/x <= (3+1/x)^b/2^N, while x_N/x>=1.
If H_N=max_{0<=j<=N}(2o_j-j) <= h, then
b<=min(N,floor((N+h)/2))=:B. Thus the exact integer inequality
(3x+1)^B < 2^N * x^B is a sufficient condition for descent by N.
This is conditional on a score bound, not a universal bound.

If an orbit starting at x>=2 never drops below x, the ratio inequality
forces 2b-N >= N*(2 log(2)/log(3+1/x)-1), a positive linear lower
bound since 3+1/x<4. Therefore a finite global H(x) rules out a
non-dropping orbit. If H is finite for every positive start, strong
induction gives termination at 1; conversely a terminating orbit has
a bounded score by the eventual 1,2 cycle. This is an equivalence,
not a proof that H is finite. No Lean toolchain was available for
this run; both mathematical statements are hand proofs pending review.

Next: look for a structural bound coupling the finite cap with its
residue (beyond enumeration), especially whether a nontrivial finite
exception x>=2 exists for later k; independently compare with the
standard coefficient stopping-time literature before claiming novelty.
No huge fullness scans, no Collatz proof, no kernel claim.
