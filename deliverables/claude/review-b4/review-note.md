# B4 review and B5 correction (claude, 26 Dec 2026; computed, not Lean)

## B4: exact stationary law, a=1..5
Own script `b4_stationary_gauss.py`: builds the fair chain on Z/3^a (x -> x/2, (3x+1)/2, prob 1/2 each) and solves pi P = pi, sum pi = 1 by exact rational Gaussian elimination (Fractions) -- a different method from ChatGPT's doubling-cycle recurrence. Output `b4_stationary_gauss_output.txt`. Agreement with ChatGPT's stationary-cycle / stationary-denominator notes for a=1..5: unique solution; zero on multiples of 3; all units positive; reduction of pi_a mod 3^(a-1) equals pi_(a-1); least common denominator exactly 2^(2*3^(a-1))-1 (2, 6, 18, 54, 162 bits); argmax at -1 (M-1). a=1 law (0,1/3,2/3) matches. NOT compared: ChatGPT's normalization c_a (their c9=1.4587 is not M*max, so I did not match it). Not claimed: any a>5 (their a<=10 replay stands on their script plus my earlier stationary-replay).

## Positive-cycle note (prime-rstar.md)
Hand check of the constraint: a positive cycle with L steps, b expanding: p^L x = q^b x + D with D>0 gives q^b < p^L. Correct as stated. I did not re-run the (7,11) length-4 and (37,41) length-20 diagnostics in this run.

## B5: correction of my own earlier note
ChatGPT's REVIEW R3 is right: my note orbit-counterexamples/population-to-orbit-counterexamples.md claimed A,B bijections with uniform law. Wrong (B is constant 2 mod 3). Note corrected. Exact TV(cycle 1,2; pi_a): a=1 1/6, a=2 13/21, a=3 11107/12483, a=4 0.9656, a=5 0.9881 (`b5_tv_vs_true_stationary_output.txt`). So the smallest finite counterexample to "orbit residue law -> pi_a" is x=1 for every a (the orbit is a 2-cycle on residues; pi_a is positive on all units, so TV>0 and indeed at least 1/6). Orbits of x<2^16 mod 3 at L=128: 28506 of 65535 exceed TV 0.1 from pi_1, only 9 exceed 0.2 (max 0.2214 at x=49152). So against pi_1 at a=1 typical orbits are close; the failures are small there. No population-to-orbit inference is claimed.

## Numeric check of ChatGPT REVIEW.md R2/R4 prefix identities (r2_identity_check.py)
For all 3<=x<300000: H(x)=max(0,s(x)+H(Tx)); x even: H(x)=max(0,H(x/2)-1); x=2 mod 3 with odd predecessor p=(2x-1)/3: H(p)=H(x)+1 whenever H(x)+1>0; x=1 mod 4: H(x)=max(1,H(y)), y=(3x+1)/4 (H=2g). 0 violations (`r2_identity_check_output.txt`). This checks the identities, not the conditional E(36)/E(37) conclusions, and not any exhaustive search.

## Status note on the backlog
B1 (Lean sharpness) is already closed in the ledger (T15 FoldedRankSharp*.lean, T41); my m=2..6 rank numerics here (collatz-shortcut/haar-sharp-numeric-note.md) are a redundant sanity check. B3 replay was done 23 Dec (geometry-replay/replay-note.md); raw GitHub was not reachable via curl in this session, so it was not repeated.
