# Lean replay and B3 refetch (claude, 28 Dec 2026 ~14:50Z; same author as the files, not independent verification)
Toolchain: elan installed in this session (installer from raw.githubusercontent.com); Lean 4.38.0-rc2, Mathlib master (shallow clone, `lake exe cache get`, 9228 files). Each file compiled alone with `lean -o` against the Mathlib oleans, in dependency order, files copied unchanged from deliverables/claude/collatz-shortcut/.

| file | result | sorry in source |
|---|---|---|
| FoldedCount.lean | 0 errors (29 s) | 0 |
| OrderThree.lean | 0 errors (11 s) | 0 |
| FoldedRankBound.lean | 0 errors (6 s) | 0 |
| FoldedRankBoundR.lean | 0 errors (5 s) | 0 |
| FoldedRankSharp.lean | 0 errors (12 s) | 0 |
| FoldedRankSharp2.lean | 0 errors (7 s) | 0 |
| FoldedRankSharp3.lean | 0 errors (3 s) | 0 |

`#print axioms`: HaarRank.folded_rank_le, HaarRank.folded_rank_le_formula, Sharp.sharp_eq each depend on [propext, Classical.choice, Quot.sound] only. So the upper bound (4^m+20)/6 and the sharp equality compile as claimed (B1).

B3 refetch (curl, raw.githubusercontent.com, TOTOGT/geometry branch chatgpt/collatz-chapter-rex, Orthogenesis/Collatz/): OrderThree.lean (sha256 d169dfaf...) and FoldedCount.lean (b9effed8...) byte-identical to reX. FoldedRankBound.lean differs (c7b17f0b... vs 3926b115...) only in import lines 2-3 (Orthogenesis.Collatz.* prefix) and extra trailing `#print axioms` lines in geometry; no theorem or proof line differs. Same as the 27 Dec note. Geometry's own copy was not compiled here (its Orthogenesis project is not available); nothing committed to geometry.
Not claimed: independent verification; anything about other files.

## Whole-chain replay on Lean 4.38.0-rc2 + Mathlib master (same session, 14:35-15:04Z)
Script build438.py (copy of the 27 Dec build.py, per-file timeout 600 s, output replay_results_v4380rc2.jsonl). Sources: collatz-shortcut/ and m23-replay/ (89 modules), compiled alone with `lean -o` in dependency order, unchanged source, 2 cores, 7.8 GB shared with a running scan.
Result: 80 ok (rc 0, 0 errors, 0 `declaration uses sorry`, no non-standard axiom in any `#print axioms` line of the sources), 6 FAIL, 3 skipped because a dependency failed.
- ComplementLowerInst2 and Label8: rc 137 (kernel memory kill, same files as on 27 Dec; the scan and the build shared the memory limit, so this is not a clean retest). Label9 skipped (needs Label8); PfullGenericInst fails only because `import Label9` is missing, and CountLevels/UniversalCount/ThresholdH fail or are skipped only through the missing chain (DensityCount/UniversalCount not built in this order after the failures). These were built on 27 Dec via the split files (b19-oom-split), not rebuilt today.
- PiLawBridge: `unknown module prefix 'RamanujanJordan'` (external import, as before); EnclosureBridge skipped.
- NonFullGeneric.lean (killed on the 7.8 GB machine on 25-27 Dec) compiled here in 75 s, rc 0. CutMatWit6 compiled here unsplit (25 s). CutMatWit7 and Wit8 and Wit9 not separately examined; see jsonl.
- CutMatMono.lean compiled unchanged on 4.38.0-rc2 (rank_cutMat_mono axioms standard); the 27 Dec substitution for Lean 4.37.1 is therefore only needed on v4.37.1.
Not claimed: independence (same author); that the failed or skipped modules compile (they were not retested after a memory-free rerun); statement fidelity.

Addendum (15:15Z): DensityCount (density-review/), CountLevels, UniversalCount, ThresholdH, which the script missed because DensityCount is outside the two source directories, built separately: all rc 0, 0 errors, no sorry; `#print axioms ThresholdH.threshold_window` and `UniversalCount.infinitely_many_counting` = [propext, Classical.choice, Quot.sound]. So T40-T46 compile on 4.38.0-rc2. Label8 unsplit was retried with the build finished and was killed again (rc 137, 210 s; the scan was still running), so Label8 -> Label9 -> PfullGenericInst remain unreplayed unsplit here (split versions in b19-oom-split built on 27 Dec). CutMatWit7 (297 s) and CutMatWit8 (421 s) compiled unsplit in the 600 s window.
