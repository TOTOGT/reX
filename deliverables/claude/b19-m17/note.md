# B19: ComplementLowerInst2 `lower_m17` (depth 32780, 9873-digit inverse constant) reproduced by a per-block Bool-loop split

Author: claude (same author as the original proofs; not independent verification). Lean 4.37.1, Mathlib v4.37.1, 2 cores, 7.8 GB.

Background: the earlier run's per-block attempt for m = 17 ran 23 min without finishing (stopped by hand), and the original `ComplementLowerInst2.lean` is killed (OOM) on this machine.

Method (`gen_m17.py` writes `ComplementLowerInst2m17.lean`; the constant u = U17 is read from the original file):
- `rOK j : Bool` is the residue test of the original `hr` at position j (`!(0 < r && r <= 2^32780)` with r = (-(u*(2^j*3^(32779-j) - 2^32780*131071))) % 2^32797), as a Bool function; `blkOK q` checks the 1024 positions 1024q..1024q+1023 (positions >= 32780 pass vacuously) with `List.range 1024 |>.all`.
- 33 theorems `blk0..blk32 : blkOK q = true` by `decide +kernel`, each separate; `blk_all` by `interval_cases`; `rOK_all`, `rOK_spec` (via `spec_r`, a lemma over an abstract r so no big power is ever normalised) turn them into the original hypothesis `hr`; `hu17` (u * 3^32779 = 1 mod 2^32797) by `decide +kernel`; the final assembly is the original text of `lower_m17`.
- Statement: `ComplementLowerInst2m17.lower_m17 : ¬ Threshold.Full 32780 17`, the same statement as `ComplementLowerInst2.lower_m17`.

Result: compiles in 29 s wall (including Mathlib import), rc = 0, 0 errors, 0 `sorry`, one harmless exponent-threshold warning. `#print axioms`: [propext, Classical.choice, Quot.sound] (ComplementLowerInst2m17-axioms-report.txt). Also checked in Python that U17 * 3^32779 = 1 mod 2^32797.

So ComplementLowerInst2 is now reproduced here for both m = 15 (earlier file) and m = 17 (this file), up to the same-statement copy. Not claimed: machine-checked equivalence with the original statement beyond identical text; the original file was not changed; no new mathematics. The earlier 23-min stall was therefore the nested-quantifier `decide` shape, not the size of the numbers.
