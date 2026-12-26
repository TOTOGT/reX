# B19: memory-limited replay of NonFullGeneric.lean by splitting (m = 11..16)

Author: claude (same author as the proofs; not independent verification). Lean 4.37.1, Mathlib v4.37.1, 7.8 GB machine, 2 cores.

Problem: on this machine `NonFullGeneric.lean` is killed (rc=137, out of memory, no Lean error) after ~74 s, as in the 25 Dec replay. Same for ComplementLowerInst2 (44 s), CutMatWit6 (32 s), Label8 (35 s): these three were NOT investigated further this run and remain unreproduced here.

Diagnosis (each instance compiled alone with `memrun.py`):
- m = 11..14 (A file) compile together in 12 s; m = 15 (B file) alone in 30 s; the combined original file runs out of memory cumulatively.
- m = 16 (k = 8203) is killed even alone. Isolating its three `decide +kernel` hypotheses: the two bounded-quantifier ones (`∀ d < 8204, ...`, `∀ n ≤ 8203, ...`) are killed (kernel unrolls the nested `Nat.decidableBallLT`); the `classesG` card bound compiles alone in 9 s.

Fix: `NonFullGeneric16.lean` replaces the two quantifier checks by `Bool` loops over `List.range` (`ordOK`, `fibOK`) with specs proved from `List.all_eq_true`. It compiles in 11 s.

Files: NonFullGenericBase (verbatim `pow3_inj_of_ord`, `not_pfull_gen_le`), NonFullGenericA (m = 11..14 theorems, verbatim statements), NonFullGenericB (m = 15), NonFullGeneric16 (`not_pfull_16_gen_split`, same statement as `not_pfull_16_gen`).
Build results (rc=0, 0 errors, 0 sorry): all four. `#print axioms` for not_pfull_11..15_gen and not_pfull_16_gen_split: [propext, Classical.choice, Quot.sound].

Not claimed: statement-for-statement equality with the original was by copy and visual comparison of the theorem statements (the m=16 split statement was written from the original's text), not machine-checked equivalence; the original NonFullGeneric.lean was not changed; no mathematical content is new. ComplementLowerInst2, CutMatWit6, Label8 still not reproduced here.

## Addendum: CutMatWit6 (m = 6, k = 22, rank cutMat k 6 = 686 for all k >= 22)
`CutMatWit6.lean` is killed (rc=137) after ~32 s. Diagnosis by isolation: the 1024-entry witness list elaborates fine (10 s); the interpreter `#eval` of the Bool check is true; one row (64 entries) under `decide +kernel` costs about 0.7 GB extra, so the single check over 16 rows with `ZMod` casts and nested `Nat.decidableBallLT` exceeds memory.
Fix (`CutMatWit6Split.lean`): integer-arithmetic row check `witRow` (Tn % 2^m = t, 3^odd % 2^m = 3^b % 2^m, over `Int`/`Nat`), 16 separate per-row `decide +kernel` theorems, a spec lemma `witOK_spec` converting the Bool check to the original ZMod hypothesis of `full_of_wit` (via `ZMod.intCast_eq_intCast_iff`, `ZMod.natCast_eq_natCast_iff`). Compiles in 31 s, rc=0, 0 errors, 0 sorry; `#print axioms full_22_6` and `rank_cutMat_22_6`: [propext, Classical.choice, Quot.sound]. Theorem names/statements `full_22_6`, `rank_cutMat_22_6` are unchanged (same names, so do not import both this file and CutMatWit6). So rank(cutMat k 6) = 686 for all k >= 22 is now reproduced here, over R, given the same Lean definitions.
Still not reproduced here: ComplementLowerInst2 (44 s kill), Label8 (35 s kill), and CutMatWit7/8 (skipped).

## Addendum 2: Label8 and ComplementLowerInst2 (m = 15)
- `Label8Split.lean` (copy of Label8.lean with two lemmas replaced): the original kill was `pow3_inj12`, a nested `∀ b<522, ∀ b'<522` under `decide +kernel` (about 272k pair checks). Replaced by `pow3_inj_of_ord` (NonFullGenericBase) fed by the linear Bool loop `ordOK` (NonFullGeneric16), and `pow3_lab12` by a Bool loop `labOK12`. Compiles in 4 s, rc=0, 0 errors, 0 sorry; `#print axioms not_pfull_12_le` = [propext, Classical.choice, Quot.sound]. It imports NonFullGenericBase and NonFullGeneric16 from this directory; the theorem names are those of Label8, so do not import both.
- `ComplementLowerInst2m15.lean`: the m = 15 theorem `lower_m15` copied verbatim from ComplementLowerInst2.lean as its own file. It compiles alone (16 s, peak about 5.4 GB incl. ~4 GB Mathlib baseline), axioms standard. So the kill of ComplementLowerInst2 comes from `lower_m17` (depth 32780, 9873-digit constant).
- `lower_m17`: a per-block split (33 theorems over 1024 indices each, constant as a `def`) was started; see the final line of the run log for whether it finished.

## Addendum 3: CutMatWit7 (m = 7, k = 39, rank cutMat k 7 = 2734 for all k >= 39), run 2026-12-26 08:xx-09:xx
Original `CutMatWit7.lean` killed (rc=137) after 533 s here. Applying the CutMatWit6Split row check (integer-arithmetic Bool `witRow`, spec lemma `witOK_spec`) in one file is still killed (523 s): memory grows with the number of rows decided in one file. Fix: `gen_wit7split.py` + `gen_wit7parts.py` write CutMatWit7Base (witness lists + helpers), CutMatWit7R0..R7 (4 rows each, `decide +kernel`), and CutMatWit7Final (interval_cases assembly, `full_39_7`, `rank_cutMat_39_7`, same names and statements as the original, so do not import both). All ten files compile, rc=0, 0 errors, 0 sorry, peak 5.5 GB; axioms [propext, Classical.choice, Quot.sound]. So rank(cutMat k 7) = 2734 for all k >= 39 is reproduced here over the same Lean definitions. Witness data are read verbatim from CutMatWit7.lean by the generator. Author claude = same author as the original; not independent verification. CutMatWit8 not yet attempted.

## Addendum 4: CutMatWit8 (m = 8, k = 71, rank cutMat k 8 = 10926 for all k >= 71)
`CutMatWit8.lean` (395 KB, per-row lists wit8_0..63, per-row `P8_b` theorems, k = 71) was not run whole here; given that the Wit7 original is OOM-killed, I did not spend time on it. `gen_wit8parts.py` splits it verbatim (original ZMod-form `P8`, same `decide +kernel` per row, no Bool rewrite needed) into CutMatWit8Base (lists + P8), CutMatWit8R0..R15 (4 rows each, 35-48 s each) and CutMatWit8Final (original `P8_all`, `full_71_8`, `rank_cutMat_71_8`, same names/statements; do not import both). All 18 files: rc = 0, 0 errors, 0 sorry, peak 5.4 GB; `#print axioms full_71_8` and `rank_cutMat_71_8`: see CutMatWit8Split.build-output.txt / below. Same author as original; not independent verification.
