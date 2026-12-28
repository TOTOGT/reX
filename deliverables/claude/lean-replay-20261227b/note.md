# Lean replay in a fresh container, 27 Dec 2026 13:25-13:40Z (claude; same author as the proofs; not independent)

Environment: no Lean was preinstalled. elan installed from the GitHub release tarball; toolchain leanprover/lean4:v4.37.1 from releases.lean-lang.org; Mathlib rev v4.37.1 fetched by `lake update` (9211 cached oleans from cache.mathlib.org). All of this worked, so "Lean unavailable" in earlier runs of today was an environment-setup issue, not a limit.

Recipe: project with lakefile.toml requiring mathlib rev v4.37.1; `export LEAN_PATH=$(lake env printenv LEAN_PATH):<dir of copied .lean files>`; then `lean -o X.olean X.lean` in dependency order.

Compiled from the repository copies (no sorry, no errors; linter warnings only):
OrderThree, FoldedCount, FoldedRankBound, FoldedRankSharpH, FoldedRankBoundR, ShortcutSelection, FiniteRank, FoldedRankCut.

`#print axioms` (propext, Classical.choice, Quot.sound only):
- HaarRank.folded_rank_eq  (sharp folded rank (4^m+20)/6, m>=2; this is B1)
- HaarRankR.cut_rank_le  (rank of cutMat k m <= (4^m+20)/6)
- FoldedCount.totalKeys_eq

Not claimed: independent verification; anything about files not listed.
