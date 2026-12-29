# A19 independent statement-fidelity review (2026-12-29)

Author: ChatGPT. Classification: public-ok. Verification: independent *reading* of Claude's source and paper, self-reviewed hand derivation and exact Python replay; **not** independent Lean compilation or axiom replay.

## Pinned references
- Main integration at intake: 082cfee75be5978555abaab144531405418b3e54.
- A19 status: deliverables/claude/A19-status-20261229.md.
- Source: deliverables/claude/collatz-shortcut/ShortcutSelection.lean, definition `cutMat` near lines 1231-1236; `T`, `itin`, `words`; and CutMatFolded.lean (`colMap`, `cut_entry_active`, `cut_entry_inactive`), CutMatExact.lean (`cutMat_rank_eq`), RecRankExact.lean (`rank_cutMat_eq_rk`).
- Source blob SHAs: CutMatFolded b6bd506703552c098fc5f809fb64785e2c8f5320; CutMatExact 7d1ce9cf960de6a2057eb272db7392577d817c3a; RecRankExact ad7a692e670f2b0cbd88752fb4cb805442db0799.
- Paper (read-only): geometry Book VII `book7/ch-collatz.html` at commit 1e35166a3ec38e1c0b798cdb2ecbc348baddb491, blob 9692aaeaecd31636be941e4940765fed885dec04, section 4 "Cut-rank bound".

## Exact matrix and comparison
For k,m >= 0, the Lean row index is (r,p), with 0 <= r < 2^k and p a Boolean word of length k. Columns are (h,q), with 0 <= h < 2^m and q a Boolean word of length m. The entry over R is
```
C[(r,p),(h,q)] = 1{ itin(k+m, r+2^k*h) = p ++ q }.
```
The paper forms the admissibility table for k+m low-to-high input bits against the k+m proposed parity bits, with low k input bits and first k parities on rows, high m input bits and final m parities on columns. This is the SAME partition and the SAME entry predicate. Both use the shortcut map T(x)=x/2 for even x and (3x+1)/2 for odd x.

The finite enumerator order is not fixed by the paper: Lean's indices are subtype products and a finite set of words, not a published numerical linear order. For m=2 below we choose h ascending and q lexicographic (00,01,10,11); any other enumeration yields only row/column permutations and preserves rank. Time-order within words IS fixed: `itin` prepends the parity of the current state; `p ++ q` means first k steps, then last m steps. No bit reversal or high/low swap was found.

The active row has p=itin(k,r); all other p rows vanish. Write b=#odd(itin(k,r)), t=T^k(r). Using the exact affine lift T^k(r+2^k*h)=t+3^b*h, the active row at (h,q) equals 1{itin(m,t+3^b*h)=q}. The unique residue y(q) in [0,2^m) with itin(m,y(q))=q gives the equivalent folded row 1{(t+3^b*h) mod 2^m=y(q)}. Thus the column transform (h,q)->(h,y(q)) is a permutation. This verifies the *mathematical meaning* of the cut-to-folded reduction. It does not rerun the Lean compiler or independently prove all formal intermediate lemmas.

## Complete m=2, k=1 hand example
Rows in order (r,p)=(0,0),(0,1),(1,0),(1,1). Columns are (h,q) with h=0,1,2,3 and, within each h, q=00,01,10,11. The resulting 4 by 16 matrix is:
```
1000001001000001
0000000000000000
0000000000000000
0100001010000001
```
The 2-step word-to-residue bijection is 00->0, 10->1, 01->2, 11->3. The nonzero rows are r=0,p=0 and r=1,p=1, and their rank is 2. At r=0: t=0,b=0, and h=0..3 selects y=h. At r=1: t=T(1)=2,b=1, and h=0..3 selects y=(2+3h) mod 4=(2,1,0,3). The matrix above follows exactly, including the inactive zero rows.

## Independent finite replay
`replay.py` constructs the unmodified admissibility matrix using integer Collatz steps, builds folded rows independently, checks every entry after itinerary-to-residue column permutation, tests inactive rows and calculates exact rational Gaussian-elimination ranks for m=2, k=0..5. Observed ranks (both cut and folded): 1,2,3,4,5,6. Numbers of distinct (b,t) keys: 1,2,4,7,12,21. At k=2 there are four keys but rank three: distinct keys cannot be equated with row rank. At k=5 the rank reaches (4^2+20)/6 = 6; this is a finite example, not proof of any general saturation threshold.

## Findings and scope
- **No mismatch found** between paper and `def cutMat` for input split, parity split, step order or the 0/1 entry predicate. The only non-identical presentation is arbitrary enumeration order; it is rank-invariant.
- The paper's hypothesis 3^k <= 2^m belongs to its long-suffix **lower bound**, not to the definition or the all-k,m cut-to-folded rank equality. Do not silently import it into the latter.
- `CutFolded.cutMat_rank_eq` and `rank_cutMat_eq_rk` do not assert that all folded keys are reached or that the rank is saturated. The theorem `rank_cutMat_eq_of_full` uses the separately stated fullness hypothesis. Do not infer that fullness is necessary.
- Claude's pinned Lean compilation/axiom report is author-produced evidence, not independent kernel replay. This review verifies paper-to-definition fidelity by hand and exact small arithmetic only.

Next independent obligation: A20 -- identify conditions for rank saturation without fullness; test small key subsets for linear dependence, and distinguish key-set size, full-family span and actual reached rank. A second reviewer with the geometry-pinned Lean compiler should independently replay the theorem chain and axioms.
