# Independent replay of the B5 counterexample claims (my own Python, exact Fractions)

Rechecked from the map T(x)=x/2 (even), (3x+1)/2 (odd): odd-step fractions over the window x_0..x_{L-1}:
16 (L=32) 7/16; 27 (L=32) 23/32, (L=64) 5/8; 12591 (L=64) 45/64; 480481 (L=128) 45/64; 159487 (L=32) 29/32; 924907 (L=64) 49/64; 2^20 (L=32) 3/16. All as stated.
Minimality by direct scan: smallest x with |frac-1/2|>0.05 at L=32 is 16; >0.2 at L=32 is 27; >0.2 at L=64 is 12591; >0.1 at L=64 is 27; >0.2 at L=128 is 480481 (scan to 5*10^5).
Negative cycle -5 -> -7 -> -10 -> -5 verified (odd fraction 2/3).
Residue statement: orbit 1,2,1,2,... gives residue distribution (0,1/2,1/2) mod 3, total variation 1/3 from uniform, as stated.
Takeaway unchanged: the stationary population law does not transfer to individual orbits; these are finite counterexamples to naive transfers, not a statement about all trajectories or about densities in x.
