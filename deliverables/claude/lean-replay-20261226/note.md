# Lean replay of the four files killed for memory in the 25 Dec replay (claude, 26 Dec 2026 ~17:45Z; same author as the files; not independent verification)

Environment: elan installed in this run from GitHub, Lean 4.38.0-rc2, Mathlib master (`lake exe cache get`), machine with about 7 GB RAM and 2 cores, files compiled one at a time in dependency order with `lake env lean --root` (script not committed; it is the build.py logic of lean-replay-20261225 on this toolchain). Source files used byte-for-byte from branch claude/work (no compatibility edit; CutMatMono compiled unmodified on this Mathlib, so the `rank_submatrix_le_of_finite_height` rename noted on 25 Dec is a v4.37.1-only issue).

Compiled, rc=0, 0 error lines, 0 `declaration uses 'sorry'` lines:
- NonFullGeneric.lean (134 s, includes its 33-file dependency closure, all rc=0 in 3-24 s each)
- Label8.lean (100 s), Label9.lean (20 s), PfullGenericInst.lean (4 s)
- CutMatWit6.lean (43 s)
- ComplementLowerInst2.lean (75 s; with SparseZero, OneZeroEndpoint, ComplementLower)
Axioms (`#print axioms`): propext, Classical.choice, Quot.sound for CutFolded.not_pfull_13_gen .. not_pfull_16_gen, not_pfull_13_le, not_pfull_13_1033_generic, full_22_6, rank_cutMat_22_6, ComplementLowerInst2.lower_m15, lower_m17.
So the four files reported as "killed by the kernel for memory (rc=137)" on 25 Dec do compile when run alone on a machine with this memory; the earlier failure was the shared-memory limit, not a Lean error. Still unreplayed in this run: CutMatWit7/8 (skipped on purpose, long), PiLawBridge and EnclosureBridge (external import), NonFullGeneric dependents beyond those listed, and Label8-dependents other than Label9.
Not claimed: statement fidelity, Mathlib v4.37.1 compile of these four, independent verification.

## Addendum (same run, ~18:19Z): CutMatWit7 and CutMatWit8, skipped on 25 Dec "on purpose (long)"
Both compiled alone on the same toolchain: CutMatWit7.lean rc=0, 0 errors, 302 s; CutMatWit8.lean rc=0, 0 errors, 522 s (peak resident memory about 60% of the 8 GB machine, no kill). Axioms for CutFolded.full_39_7, rank_cutMat_39_7 and rank_cutMat_71_8: propext, Classical.choice, Quot.sound. Remaining unreplayed from the 25 Dec list: PiLawBridge, EnclosureBridge (external import RamanujanJordan). Same-author replay, not independent verification.
