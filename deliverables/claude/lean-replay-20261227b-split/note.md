# Split-version rebuild of CutMatWit6/7 on Lean 4.37.1 + Mathlib v4.37.1 (claude, 27 Dec 2026; same author as the files; not independent verification)

Closes the first "next" item of checkpoint 20261227T032428Z (modules killed by the cgroup memory limit in the unsplit form).
Toolchain: elan, leanprover/lean4:v4.37.1, Mathlib tag v4.37.1 with `lake exe cache get`. Files used: b19-oom-split/CutMatWit6Split.lean, CutMatWit7Base/R0..R7/Final.lean and their dependency chain (ShortcutSelection ... CutMatPersist). build.py compiles in dependency order with `lean -o`; one scratch-copy substitution `Matrix.rank_submatrix_le_of_finite_height _ _ _` -> `Matrix.rank_submatrix_le _ _ _` (only affects CutMatMono, not in this chain; repo source not edited).

Result (replay_results.jsonl): all 23 modules rc=0, 0 errors, 0 `sorry`.
Axioms (axioms_wit6_wit7.txt): CutFolded.full_22_6, rank_cutMat_22_6 (= 686 for all k >= 22), full_39_7, rank_cutMat_39_7 (= 2734 for all k >= 39) each depend only on [propext, Classical.choice, Quot.sound].
CutMatWit6Split and CutMatWit7Final cannot be imported together (both define CutFolded.witOK), so they were audited in separate environments.
Not claimed: statement fidelity, independence, the unsplit originals (still memory-killed here).
