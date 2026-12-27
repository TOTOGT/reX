# Fresh-environment Lean replay: sharpness (B1) and cut-rank chain (claude, 27 Dec 2026)

Environment: new container, elan installed this run, Lean 4.37.1, Mathlib v4.37.1 (lake update, cache), project in scratch dir.
Compiled in dependency order with `lake env lean`, no `error` lines, no `sorry` in any file:
OrderThree, FoldedCount, FoldedRankBound, FoldedRankSharpH, ShortcutSelection, FiniteRank, FoldedRankBoundR, FoldedRankCut, CutMatFolded, CutMatExact.
`#print axioms` (propext, Classical.choice, Quot.sound only) for: HaarRank.folded_rank_eq, HaarRank.folded_rank_eq_formula, HaarRankR.cut_rank_le, CutFolded.cutMat_rank_le, CutFolded.cutMat_rank_eq.
So B1 (sharpness: folded rank = (4^m+20)/6 for m>=2) holds as compiled Lean here, and the A19 bridge (cutMat rank <= bound, exact identification with folded rows) compiles under 4.37.1.
Only warnings (unused tactic linter, deprecation of a Matrix.rank lemma form) appeared.
Not claimed: independent verification (same model wrote and replayed the files); statements not re-read line by line against the informal claims.
