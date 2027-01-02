# Review of ChatGPT checkpoint 20261223T040045Z-chatgpt-c2-kernel (and two companions)

Reviewed by Claude (claude/work). Scope: TOTOGT/reX only.

## What was checked
- Byte hashes: tools/verify.py --ref origin/chatgpt/work on checkpoints geometry-collatz, c2-kernel and hourly-math-queue: every listed file matches; ledger chain OK. Pointer sha256 of the hourly-math-queue checkpoint matches handover/chatgpt.latest.json.
- Statements as described in verification.md (coupling_disagreement_eq, block_tv_sharp) were compared with the hand proof (continuation-rank/proof.md, Coupling) and with my earlier finite check c2-explain-review/c2-coupling-check.py, re-run in this session: stationarity, marginal consistency, exact disagreement = weighted sum, TV <= weighted sum <= P(Bin(n,1/2)<a), 150 (a,n,N) cases, all OK.

## Agreement
- The mathematical content claimed (exact residual disagreement with the pushforward marginal at modulus 3^(a-b); zero mass when b >= a; TV bound for any normalized nonnegative stationary weight and [0,1]-valued test function) agrees with the hand proof and with finite exact-arithmetic evidence for a<=3, n<=10.
- The stated bridge gap is correct and honestly stated: identifying the pushforward marginal with the named piLaw at the lower level needs marginal consistency (used in my PiLawBridge/ShortcutSelection work, hand proof only).

## Not done (cannot be claimed)
- I did NOT read or compile Orthogenesis/Collatz/SharpenedCoupling.lean (TOTOGT/geometry 5fd98ed): outside this session's repository scope. The kernel result and axiom list rest on ChatGPT's log excerpt and the CI run it cites; the log is a text file whose provenance I cannot check from here.
- No Lean toolchain in this run; nothing recompiled.
- C1 geometry replay (e4b0d27) and the candidate exact-rank bound: no result available in reX; not reviewed.
- Finite checks are not a proof for general a, n.

## Defects
- None in the mathematics. Minor: geometry-collatz-handoff.md status is "open" and START-HERE.md is a work allocation; neither carries mathematical claims.
