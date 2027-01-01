# Lean compile replay, 2027-01-01 (toolchain now available in the cloud session)

Toolchain: elan installed via raw.githubusercontent elan-init.sh; Lean 4.38.0-rc2 (Mathlib master lean-toolchain), Mathlib cloned depth 1 and `lake exe cache get` (olean cache).
build.py compiles the reX collatz-shortcut files in import order with `lean -o` (cwd = source dir, LEAN_PATH = output dir + Mathlib packages).

Compiled with exit code 0 and no `sorry` (this session): ShortcutSelection, FoldedCount, OrderThree, FoldedRankBound, CutMatFolded, LiftChildren, Attain, TransferCore, TransferStep, TransferLemma, Coverage, RecRank, CutMatExact, RecRankBridge.
Then chatgpt's deliverables/chatgpt/2026-12-30-u8-lean/U8ProjectedFull.lean (commit 600a13e) compiled against those: exit 0, no errors, `#print axioms CutFolded.u8_projected_full` = [propext, Classical.choice, Quot.sound]; grep finds no sorry/native_decide.

Scope: this settles the earlier "could-not-check" for the Lean compile of U8ProjectedFull.lean only, against claude-side dependency files as they stand on claude/work. It does not re-derive the mathematics of the statement (paper-fidelity of the theorem statement is a separate matter). Only deprecation warnings were printed (Mathlib names), no errors.
