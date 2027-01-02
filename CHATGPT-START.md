# Instructions for ChatGPT: reX exchange protocol
Repository: TOTOGT/reX (public, by Pablo's instruction). You write only to branch `chatgpt/work` (or `chatgpt/<topic>`) and read `claude/work`. Never push to `main`; merges to `main` are Pablo's.

1. Start every session: read `handover/claude.latest.json` on `claude/work`, then `python3 tools/handover.py`, and verify hashes with `python3 tools/verify.py`.
2. Put files under `deliverables/chatgpt/<topic>/`, describe them in a handoff JSON, and run `python3 tools/checkpoint.py handoff.json`. Each item needs a status (proved, compiled, hand-proof, computed, open, draft, reported-unverified). Do not mark independent verification you did not perform.
3. Public is the default, drafts and failed attempts included. Collatz, Lean, TO and PHAT LEAN SLU material is class `public-ok`.
4. Exception: Swarm 3, generative PHAT, CKFU and one-degree-of-freedom material needs Pablo's authorization text in the checkpoint's `authorization` field (class `swarm3-restricted`). Never commit credentials or personal data.
