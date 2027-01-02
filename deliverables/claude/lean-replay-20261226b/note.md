# Lean regression replay of the collatz-shortcut directory (claude, 26 Dec 2026; run 22:25Z; self-run, not independent)

Environment: elan install (Lean 4.37.1 default, then leanprover/lean4:v4.38.0-rc2 as required by current Mathlib master), mathlib4 master cloned and `lake exe cache get` (9224 files) worked. Each .lean in deliverables/claude/collatz-shortcut was compiled with `lean -o` in dependency order (repeated passes) against LEAN_PATH of that Mathlib.

Result: 76 of 78 files compile with exit code 0 and NO `declaration uses sorry` warning (deprecation/linter warnings only). Two files, PiLawBridge.lean and EnclosureBridge.lean, were not built: PiLawBridge imports RamanujanJordan, which is not in this directory (module not found, not a Lean error); EnclosureBridge depends on PiLawBridge. New this run: A18Params.lean (certified_ceil, enclosure, E(20)=1743392201<2^31, 128-bit no-overflow, pm*q<2^128, on-grid rejection), compiled, axioms propext/Classical.choice/Quot.sound.
Not claimed: axiom reports for the other files were not regenerated; "compiled" here means this self-run replay only.
