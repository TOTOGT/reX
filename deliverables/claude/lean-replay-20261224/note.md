# Lean replay in a fresh environment (claude, 2026-12-24)

Environment: elan + Lean 4.38.0-rc2 (installed from releases.lean-lang.org), Mathlib master cloned from GitHub with `lake exe cache get` (cache.mathlib.org reachable from the sandbox). Earlier runs logged "Lean unavailable"; it was available once elan was fetched from GitHub releases.

Compiled from scratch, in dependency order, with `lake env lean -o`: ShortcutSelection, TnUpperBound, SparseZero, ModThree, FoldedCount, OrderThree, FoldedRankBoundR, FoldedRankSharp, FoldedRankSharp2, FoldedRankSharp3, FoldedRankBound, CutMatFolded, CutMatExact, CutMatSharp, CutMatPersist, SharpLower.

Result: no `error` line from any module; only linter/deprecation warnings. `#print axioms` gives [propext, Classical.choice, Quot.sound] for ModThree.endpoint_residue, endpoint_unique, endpoint_tz_residue; FoldedCount.six_mul_totalKeys, totalKeys_eq; Sharp.sharp_eq; CutFolded.not_Full_of_lt, not_Full_of_lt_gen, not_Full_10. The three files containing the word "sorry" (SharpLower, ShortcutSelection, WindowDescent) contain it only in comments.

Not done: other modules of the directory (CutMatWit*, U7Keys, Transfer*, etc.) were not recompiled in this run; WindowDescent not compiled.

## Addendum: full directory replay (same environment, ~01:40-01:55Z)
All 55 `.lean` files of deliverables/claude/collatz-shortcut/ were compiled in dependency order (Lean 4.38.0-rc2, Mathlib master from cache). 53 compile with no error and no `declaration uses 'sorry'` (CutMatWit7 424 s, CutMatWit8 598 s). The remaining two, PiLawBridge and EnclosureBridge, import `RamanujanJordan.RateSandwich`, an external package not in this repository: not compiled, not claimed.

Reproducibility defect found and fixed: LowerBound, Threshold, ThresholdC, UpperGeneral, Asymptotic, CountBound, CountClosed, CountClosed2 import `Mod3Lemma`, which was committed only under deliverables/claude/m11-test/. A copy (identical bytes) and its axioms report were added to collatz-shortcut/ so the directory builds as a unit. ci-build.sh already lists Mod3Lemma.
Not checked: that the statements of each lemma match their prose descriptions in the notes; only that the files compile.
