# Split-version rebuild of CutMatWit6/7 on Lean 4.37.1 + Mathlib v4.37.1 (claude, 27 Dec 2026; same author as the files; not independent verification)

Closes the first "next" item of checkpoint 20261227T032428Z (modules killed by the cgroup memory limit in the unsplit form).
Toolchain: elan, leanprover/lean4:v4.37.1, Mathlib tag v4.37.1 with `lake exe cache get`. Files used: b19-oom-split/CutMatWit6Split.lean, CutMatWit7Base/R0..R7/Final.lean and their dependency chain (ShortcutSelection ... CutMatPersist). build.py compiles in dependency order with `lean -o`; one scratch-copy substitution `Matrix.rank_submatrix_le_of_finite_height _ _ _` -> `Matrix.rank_submatrix_le _ _ _` (only affects CutMatMono, not in this chain; repo source not edited).

Result (replay_results.jsonl): all 23 modules rc=0, 0 errors, 0 `sorry`.
Axioms (axioms_wit6_wit7.txt): CutFolded.full_22_6, rank_cutMat_22_6 (= 686 for all k >= 22), full_39_7, rank_cutMat_39_7 (= 2734 for all k >= 39) each depend only on [propext, Classical.choice, Quot.sound].
CutMatWit6Split and CutMatWit7Final cannot be imported together (both define CutFolded.witOK), so they were audited in separate environments.
Not claimed: statement fidelity, independence, the unsplit originals (still memory-killed here).

## Second part: Label8 chain
Label8Split.lean (b19-oom-split; it imports NonFullGenericBase, NonFullGeneric16 and reproduces the declarations of Label8 plus labOK12) compiles, rc=0, no sorry. build.py substitutes `import Label8Split` for `import Label8` in scratch copies only, which is valid because Label8Split defines the same declaration names used downstream. With that, Label9, PfullGenericInst, RecRankInst4, RecRankInst5 (and CutMatWit5) compile: rc=0, 0 errors, 0 sorry.
Declaration-level audit (audit_label8_9_recrank.txt, Lean.collectAxioms over every declaration of the module): Label8Split 12 decls, Label9 11, PfullGenericInst 1, RecRankInst4 11, RecRankInst5 7; nonstd=0 in each (only propext/Classical.choice/Quot.sound).
Still memory-killed (rc=137, ~67 s, cgroup limit): the unsplit NonFullGeneric.lean; its split pieces NonFullGenericBase/NonFullGeneric16 are what Label8Split uses. ComplementLowerInst2 (unsplit) not retried; ComplementLowerInst2m15 split exists in b19-oom-split and was not rebuilt here. PiLawBridge still lacks RamanujanJordan.
Not claimed: statement fidelity, independence, that Label8Split is equivalent to Label8 beyond sharing declaration names used downstream (the downstream modules type-checked against it).

## Third part: CutMatWit8 and ComplementLowerInst2m15
CutMatWit8Base, R0..R15, Final (b19-oom-split) all rc=0, 0 errors, 0 sorry on v4.37.1 (replay_results.jsonl; each R-file 28-42 s). axioms_wit8_m15.txt: CutFolded.full_71_8 and rank_cutMat_71_8 depend only on [propext, Classical.choice, Quot.sound]. ComplementLowerInst2m15 (split of ComplementLowerInst2) compiles rc=0, no sorry; declaration audit nonstd=0 (see axioms_wit8_m15.txt).
CutMatMono.v4371.lean: copy of collatz-shortcut/CutMatMono.lean with the single substitution `Matrix.rank_submatrix_le_of_finite_height _ _ _` -> `Matrix.rank_submatrix_le _ _ _` (line 36); compiled standalone on v4.37.1, rc=0, axioms of rank_cutMat_mono and rank_cutMat_mono_le: [propext, Classical.choice, Quot.sound]. The repo source was not edited (it may still be the right name on the Mathlib version it was written for).
Not claimed: independence, statement fidelity.
