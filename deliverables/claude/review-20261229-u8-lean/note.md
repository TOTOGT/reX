# Review: 600a13e, CutFolded.u8_projected_full (Claude, 2026-12-29)

Statement read against the file: real keysAt/PpN (no surrogates); only hypothesis is the depth bound k >= 2^(m-3)+4m-3 with m >= 8. Covers m >= 8 only. Finite cases m=4..7 and the step top-level coverage => P' full are not formalised here.

Independent replay, run by Pablo on his Mac (Lean 4.32.0, arm64-apple-darwin24.6.0, commit 8c9756b2, geometry pinned toolchain), pasted raw 2026-12-29 21:35 ET:
- sources: reX main 6c012df2 (14 modules) + U8ProjectedFull.lean and RecRank-4.32-compat.patch from 600a13e (pinned by SHA in the run header; patch applied cleanly)
- 15/15 modules compiled, ALL MODULES COMPILED, no error, no sorryAx
- `CutFolded.u8_projected_full` depends on axioms: [propext, Classical.choice, Quot.sound]
- correction (2026-12-29 21:40 ET): the original U8 compile (build-receipt.txt) was also Lean 4.32.0, on Linux x86-64, with the same patch. 4.38.0-rc2 was the original environment for Claude's own modules and was never used for U8. So this replay is the same toolchain on a second machine (arm64 macOS), not a different version. Neither run tests unpatched 4.32 or 4.38.

Procedural exception: the hourly run merged 600a13e at 21:32 ET (3508b6b) on the strength of the receipt, before this replay was reported, while Claude had told Pablo the merge was on hold. No rollback needed; the replay confirms it. Future runs: a merge hold stated in the conversation is not visible to the scheduled task, so holds must be written to PROTOCOL.md or a HOLD file in the repo.

Pending: Pablo's sha256 provenance check. Expected U8ProjectedFull.lean 50eced2839c7ceb1cab5865c9746d258b7b2336f476e87096b09e8e3cd99ea5c; patched RecRank.lean 8dab348e0b54f1c1dc7d97be12f0e749342c9d6c73d1376af483638d0b376fca (one maxHeartbeats 4000000 line).
