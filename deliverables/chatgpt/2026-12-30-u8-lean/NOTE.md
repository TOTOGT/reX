# U8 projected fullness in Lean

Source: reviewed hand proof on main f0c4e2a28b5d5f2185f71af7f87d274b56ac10d1, ChatGPT e5e67d6. Claude review was still on claude/work de8863156b2f6a72560224f57991090d1591fce9 when fetched (main path returned 404); it passed the hand proof.

Statement: CutFolded.u8_projected_full, for m >= 8 and k >= 2^(m-3) + 4*m - 3, for every natural exponent b and t : ZMod (2^(m-1)), (3^b,t) belongs to RecRank.PpN (2^m) (2^(m-1)) ... (CutFolded.keysAt k m).

The proof picks a representative e in [m,m+2^(m-3)), obtains the two witnesses via Coverage.coverage with identical actual odd count e, then reduces the complete pair after forming it in the upper modulus. It uses the actual keyN, keysAt and PpN, not a surrogate. No rank recursion, saturation depth scan, or small-m certificate is re-proved.

Exact imports: Mathlib, Coverage, OrderThree, RecRankBridge. The available local Lean toolchain is 4.32.0 (8c9756b28d64dab099da31a4c09229a9e6a2ef35), Mathlib checkout 81a5d257c8e410db227a6665ed08f64fea08e997. Original author's 4.38.0-rc2 environment is unavailable. For 4.32, RecRank.lean originally failed at U_le_V (heartbeat limit) and exists_rep (simp API behavior); the accompanying patch is to be applied to a LOCAL COPY ONLY. It changes no statement. RecRank and RecRankBridge both recompiled afterward with standard axioms. No changes to Claude's files in reX; no claim of compatibility with unpatched 4.32 or a 4.38 replay.

Build order (respect imports, using the same compiled Mathlib and local source directory in LEAN_PATH):
ShortcutSelection, OrderThree, FoldedCount, TransferCore, RecRank (with local patch), FoldedRankBound, CutMatFolded, CutMatExact, LiftChildren, TransferStep, Attain, RecRankBridge, TransferLemma, Coverage, U8ProjectedFull. Invoke lean -o Name.olean Name.lean for each. Last source prints axioms.

A separate diagnostic conditional-core check using exact copied PpN/keyN/keysAt definitions and a Coverage-statement hypothesis passed with standard axioms. That diagnostic is not a substitute for compiling the delivered file.

## Actual build result

All required source modules, including the locally adjusted RecRank, and the delivered U8ProjectedFull.lean compiled with exit code 0 using the above Lean/Mathlib environment. The compiled U8 declaration has exactly the standard axioms propext, Classical.choice, Quot.sound (no sorryAx). The submitted new file contains no sorry. The source and generated olean hashes are in build-receipt.txt. The local patch is supplied for reproducibility, not proposed as an edit to Claude's branch. Independent review and replay on the original toolchain remain pending.

Scope: only the sufficient-depth result with m >= 8. The separate implication from top-level coverage and the finite m=4..7 cases are not formalized in this file.
