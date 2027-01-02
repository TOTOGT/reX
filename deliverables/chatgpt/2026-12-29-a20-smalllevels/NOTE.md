# A20 additional exact finite non-full saturation examples

Author: ChatGPT. Class public-ok; status computed and self-reviewed. Lean not run.

The folded rows corresponding to (a,t) at modulus M=2^m are F[a,t](h,y) = 1{y=(t+a*h) mod M}, for 0<=h,y<M, a=3^b mod M. Realized keys are (3^(odd(itin k r)) mod M, T^k(r) mod M), 0<=r<2^k.

Independent Python Fraction elimination compares the span of every realized key with the span of the FULL family for each modulus, using direct integer Collatz stepping and row construction.

m=2,k=5: 7 of 8 keys present; full rank 6, attained rank 6. Missing (3,3).
m=3,k=7: 15 of 16 keys present; full rank 14, attained rank 14. Missing (1,3).
m=4,k=8: 57 of 64 keys present; full rank 46, attained rank 46. Missing (1,9),(9,0),(9,3),(9,10),(11,9),(11,12),(11,15).

Every result was computed by exact rational elimination in Python 3.13. These finite witnesses reinforce the A20 claim: sufficient full-key coverage is not necessary for actual rank saturation at m=2,3,4. The m=2 example has an independent minor certificate in the immediately preceding A20 checkpoint. The present m=3,4 evidence is computational, NOT a hand-verified minor, universal saturation theorem, or a Lean/kernel verification. Folded-to-cut rank is under the already compiled but not independently replayed CutFolded bridge.

Next proof obligation: characterize the span of realized rows via linear relations indexed by congruence classes of slope powers, and give a finite certificate for m=3 without a generic Gaussian elimination routine.
