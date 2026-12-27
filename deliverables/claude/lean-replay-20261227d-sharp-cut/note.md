# Fresh-environment Lean replay: sharpness (B1) and cut-rank chain (claude, 27 Dec 2026)

Environment: new container, elan installed this run, Lean 4.37.1, Mathlib v4.37.1 (lake update, cache), project in scratch dir.
Compiled in dependency order with `lake env lean`, no `error` lines, no `sorry` in any file:
OrderThree, FoldedCount, FoldedRankBound, FoldedRankSharpH, ShortcutSelection, FiniteRank, FoldedRankBoundR, FoldedRankCut, CutMatFolded, CutMatExact.
`#print axioms` (propext, Classical.choice, Quot.sound only) for: HaarRank.folded_rank_eq, HaarRank.folded_rank_eq_formula, HaarRankR.cut_rank_le, CutFolded.cutMat_rank_le, CutFolded.cutMat_rank_eq.
So B1 (sharpness: folded rank = (4^m+20)/6 for m>=2) holds as compiled Lean here, and the A19 bridge (cutMat rank <= bound, exact identification with folded rows) compiles under 4.37.1.
Only warnings (unused tactic linter, deprecation of a Matrix.rank lemma form) appeared.
Not claimed: independent verification (same model wrote and replayed the files); statements not re-read line by line against the informal claims.

## Broader replay (same environment, Lean 4.37.1 / Mathlib v4.37.1)
Additionally compiled with zero errors (see replay_pass1.txt, replay_pass2.txt for per-file results): UniversalCount closure (T40/T45: universal_counting_le, H_or_next, counting_levels_density3 print only propext, Classical.choice, Quot.sound), UpperFull, Sandwich, ThresholdH, ConnectC, Certificate, Coverage, Transfer*, WindowDescent, SparseZero, OneZeroEndpoint, ZeroSum, FoldedRankSharp/2/3, CutMatSharp, CutMatPersist, RecRank, RecRankBridge, RecRankExact, PfullGeneric and others listed in the pass files.
Findings that are NOT math failures:
- CutMatMono.lean: `Matrix.rank_submatrix_le_of_finite_height` no longer exists in Mathlib v4.37.1; replacing it by `Matrix.rank_submatrix_le` makes the file compile (CutMatMono_v4371.lean here). The repository copy still targets the older Mathlib.
- PiLawBridge, EnclosureBridge: import the external package RamanujanJordan, not available in this session; not compiled.
- Label8, NonFullGeneric: killed by the kernel for memory (rc=137) in this session's memory limit; Label9 depends on Label8 so failed on import. Not compiled here, no verdict. CutMatWit5-8, ComplementLowerInst/2, CountClosed/2, PfullGenericInst were skipped as heavy (CutMatWit6/7 and ComplementLowerInst2 were OOM-killed in pass 1).
- `sorry` grep hits in WindowDescent and SharpLower are comment text only.
