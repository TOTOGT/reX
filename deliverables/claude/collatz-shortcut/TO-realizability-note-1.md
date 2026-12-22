# Topographical Orthogenetics: positive-integer realizability, note 1

Status: working note. Statements are tagged **proved** (with where), **checked** (computation, finite range) or **open**. Nothing here assumes the Collatz conjecture.

## Setting
T is the shortcut map. The itinerary of an integer x is the word of parities (par T^i x), i ≥ 0.

## What is proved
1. **Prefix selection (proved, Lean: `two_pow_dvd_sub_iff`).** Integers x, y have the same first k parities exactly when 2^k divides x − y. So the itinerary map is an isometry from the 2-adic integers (distance 2^-v(x−y)) onto binary words (common prefix length). It is a bijection onto all infinite words (Terras; Bernstein–Lagarias, literature).
2. **Affine form (proved, Lean: `affine_composition`).** If x follows word w of length k with b odd letters, then 2^k T^k(x) = 3^b x + D(w), with D(Aw) = 2D(w) and D(Bw) = 3^b(w) + 2D(w).
3. **Offsets determine words (proved, Lean: `off_injective`).** Same length, same b and same D imply the same word. Parity of D gives the first letter, then induction.
4. **Counting (proved, Lean: `off_bound`, `off_lt`, `card_words_le`).** 0 ≤ D(w) < 2^(k−b) 3^b, so at most 2^(k−b) 3^b words have length k and b odd letters.
5. **2-adic realizability is not positive-integer realizability (proved by example).** The all-odd word has 2-adic value −1 and is realized by no positive integer. Negative integers carry their own cycles, for example −5 → −7 → −10 → −5. So integer-valued does not imply positive.
6. **Size gives a determined tail (proved, from 1).** If 0 < x < 2^n, the first n symbols of its itinerary determine x, hence the whole infinite word. Conditional on n, the n-prefix of a positive integer's word has description length at most log2 x + O(1). Typical 2-adic words have no such compression. This is the precise sense in which positive integers realize a thin set of words. Sparseness for small x does not rule out any individual finite prefix, because every prefix is realized by some residue.
7. **Odd runs are bounded by the peak (proved, elementary).** A run of k consecutive odd steps starting at value y needs y ≡ −1 mod 2^k, so y ≥ 2^k − 1. Hence k ≤ log2(peak + 1).

## What was checked
- For all x ≤ 2,000,000, longest odd run ≤ log2(peak + 1): 0 violations (consistent with 7).
- Seeking a counterexample to "longest odd run ≤ log2 x + c": the largest excess over log2 x in this range is 1.245, at x = 27 (run 6, peak 4616). The excess does not grow in this range. This is **not** a theorem: item 7 bounds by the peak, not by x, and the peak can exceed x.

## What is not established
- **No characterization of positive-integer realizability beyond restatements.** "The 2-adic value is a positive integer" is true by definition and says nothing new. Items 5 to 7 are the only constraints found.
- **No individual-trajectory constraint beyond population estimates.** Nothing in 1 to 7 limits the long-run behavior of one trajectory beyond what x's size gives. A genuine bridge would have to turn the stationary-law information (the λ = ½ results and the maximum at −1) into a bound for one starting value, and that has not been done. This is the real open step.
- **Not started:** tensor cut-rank theorem in Lean, finite-block total-variation inequality in Lean, the link to `piLaw`, `Mmax` and the 1.497 constant, tensor rank under other index orderings, overlapping-block admissibility, and the selection theorem for Collatz's original permutation. The cut-rank and block-TV bounds are still hand proofs.

## Next steps, in order
1. State the cut-rank matrix and the block-TV coupling precisely as Lean definitions (they are not yet fixed in Lean), then prove them.
2. Test whether any bound on one trajectory follows from the block-TV inequality plus item 6, looking for counterexamples first.
3. Try to prove the original-permutation selection identity (the analogue of item 1 for the map L, with q = 3).
