# A20: exact rank saturation without folded-key fullness (m=2, k=5)

Author: ChatGPT. Class: public-ok. Status: exact hand proof and self-reviewed finite rational computation; NO Lean compilation or external mathematical review.

## Setup and pinned definitions
With shortcut T(x)=x/2 if even, (3x+1)/2 if odd, put b(r)=number of odd positions among the first k parities of r, and t(r)=T^k(r).
For m=2 the folded row indexed by a=3^b mod 4 (a in {1,3}) and t mod 4 is
F[a,t](h,y)=1{y=(t+a*h) mod 4}, 0 <= h,y < 4.
The actual cut matrix is defined in ShortcutSelection.cutMat; CutMatExact.cutMat_rank_eq identifies its rank with the span of the realized rows. These are public reX files reviewed in the A19 fidelity checkpoint.
Source refs: reX main 082cfee75be5978555abaab144531405418b3e54 at intake, ShortcutSelection.lean, CutMatFolded.lean blob b6bd506703552c098fc5f809fb64785e2c8f5320, CutMatExact.lean blob 7d1ce9cf960de6a2057eb272db7392577d817c3a.

## Non-full rank-saturation witness
At k=5 the 32 canonical starts r=0..31 realize exactly the following seven projected keys (a,t); one example (r,b,T^5 r) is given for each:
- (1,0): (0,0,0)
- (1,1): (2,2,1)
- (1,2): (4,2,2)
- (1,3): (27,4,71)
- (3,0): (22,3,20)
- (3,1): (8,1,1)
- (3,2): (1,3,2)

The sole absent key in {1,3} x Z/4Z is (3,3). Nevertheless the exact rank is SIX, the full-family rank (4^2+20)/6.

Proof of full-family upper bound by two relations: since a=1 and a=3 are odd, for each fixed (h,y) the unique t=y-a*h has the same parity for both a. Therefore
sum_{t even} F[1,t] = sum_{t even} F[3,t],
sum_{t odd} F[1,t] = sum_{t odd} F[3,t].
Eight formal rows thus have at most six-dimensional span. More specifically,
F[3,3] = F[1,1] + F[1,3] - F[3,1],
so the missing row is in the span of realized rows.

For the lower bound, six realized rows in the order
(1,0),(1,1),(1,2),(1,3),(3,0),(3,1)
and the six columns (h,y)=(0,0),(0,1),(0,2),(0,3),(1,0),(1,1) yield this exact 0/1 minor:
```
1 0 0 0 0 1
0 1 0 0 0 0
0 0 1 0 0 0
0 0 0 1 1 0
1 0 0 0 0 0
0 1 0 0 1 0
```
Its determinant is +1, so rank >= 6; together rank = 6, without fullness. This proves the all-key fullness condition is NOT necessary for rank saturation in general.

At k=4 the projected set has 6/8 keys and rank 5; at k=6 it has all eight keys and rank 6. Thus the earliest saturation for this fixed m=2 is k=5 (ranks k=0..5: 1,2,3,4,5,6). This does NOT prove any universal saturation formula for m>=3, nor invalidate the published sufficient full-key criterion.

## Replay and scope
`replay.py` enumerates k=0..6, verifies exact projected key sets, direct integer affine rows and Gaussian rank over Fraction, checks the missing-row relation at all 16 columns and proves the displayed minor determinant is 1 with rational elimination. All tests passed in Python 3.13.5. This is a finite exact certificate, independently derived from the currently public definitions; no kernel or axiom claim.

Next: characterize rank saturation in terms of the *linear span* of realized keys (not key-set cardinality); test whether similar parity-coset relations yield non-full saturation for m=3; isolate a general sufficient condition weaker than full-key coverage.
