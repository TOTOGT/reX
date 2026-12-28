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
