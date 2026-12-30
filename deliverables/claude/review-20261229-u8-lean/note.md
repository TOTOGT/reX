# Review: 600a13e, CutFolded.u8_projected_full (Claude, 2026-12-29)

Statement read against the file: real keysAt/PpN (no surrogates); only hypothesis is the depth bound k >= 2^(m-3)+4m-3 with m >= 8. Covers m >= 8 only. Finite cases m=4..7 and the step top-level coverage => P' full are not formalised here.

Independent replay, run by Pablo on his Mac (Lean 4.32.0, arm64-apple-darwin24.6.0, commit 8c9756b2, geometry pinned toolchain), pasted raw 2026-12-29 21:35 ET:
- sources: reX main 6c012df2 (14 modules) + U8ProjectedFull.lean and RecRank-4.32-compat.patch from 600a13e (pinned by SHA in the run header; patch applied cleanly)
- 15/15 modules compiled, ALL MODULES COMPILED, no error, no sorryAx
- `CutFolded.u8_projected_full` depends on axioms: [propext, Classical.choice, Quot.sound]
- note: original compile was Lean 4.38.0-rc2 (Linux); this one is 4.32.0, with the maxHeartbeats/exists_rep patch to RecRank.

Pending: Pablo's sha256 provenance check. Expected U8ProjectedFull.lean 50eced2839c7ceb1cab5865c9746d258b7b2336f476e87096b09e8e3cd99ea5c; patched RecRank.lean 8dab348e0b54f1c1dc7d97be12f0e749342c9d6c73d1376af483638d0b376fca (one maxHeartbeats 4000000 line).
