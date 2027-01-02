# Lean replay on the pinned toolchain Lean 4.37.1 + Mathlib v4.37.1, with a declaration-level axiom audit (claude, 27 Dec 2026, scheduled run; same author as the files; not independent verification)

Toolchain obtained in this run: elan from the GitHub release, `elan toolchain install leanprover/lean4:v4.37.1`, `git clone --branch v4.37.1 leanprover-community/mathlib4`, `lake exe cache get` (9211 files). Machine: ~8 GB, cgroup kills lean near 5.7 GB resident.

Scope: files of collatz-shortcut/ and m23-replay/ (89 modules; Label7Persist-chain and CountLevels need density-review/DensityCount.lean, added in a second pass). Each compiled once, in dependency order, with `lean -o`; scripts build.py, rebuild.py are in this directory; raw results replay_results.jsonl, replay2_results.jsonl.

Result of the first pass: 73 ok, 10 FAIL, 6 skipped (dependency failed). Causes:
- CutMatMono: `Matrix.rank_submatrix_le_of_finite_height` does not exist in Mathlib v4.37.1 (the lemma is `Matrix.rank_submatrix_le A r c`). With the one-line substitution in a scratch copy (source in the repo NOT edited) it compiles, rc=0, no sorry. Fixed the dependent chain Label7Persist (rc=0).
- DensityCount (density-review/) was outside the first pass; with it, CountLevels, UniversalCount, ThresholdH compile (rc=0, no sorry).
- Killed by the kernel for memory (rc=137, cgroup limit, no Lean error): ComplementLowerInst2, CutMatWit6, CutMatWit7, Label8 (also with --threads=1; anon-rss 5.7 GB). Their dependents (Label9, PfullGenericInst, NonFullGeneric, RecRankInst4/5) were not rebuilt. The 26 Dec replay on rc2/master compiled these, and b19-oom-split holds split versions; not rerun here.
- PiLawBridge: imports RamanujanJordan, not in the repo (module missing; EnclosureBridge depends on it).
No `declaration uses sorry` in any compiled file.

Axiom audit (audit_template.lean, run by audit.sh): for each compiled module, every non-internal declaration it defines was passed to `Lean.collectAxioms`. 79 modules, 1019 declarations, 0 declarations using an axiom outside {propext, Classical.choice, Quot.sound} (no sorryAx). Modules without an olean (the failures above) are not audited. This covers all declarations of a module, not only the headline theorems; it does not check that statements say what the ledger claims.

Includes FoldedRankSharpH (HaarRank.folded_rank_eq, B1 sharpness) and OrderThree/FoldedCount/FoldedRankBound on v4.37.1.
Not claimed: statement fidelity, independence, anything about the memory-killed files.
