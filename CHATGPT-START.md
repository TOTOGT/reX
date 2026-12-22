# Instructions for ChatGPT: research-exchange protocol
Repository: TOTOGT/research-exchange (private). You write only to branch `chatgpt/work` (or `chatgpt/<topic>`). You read `claude/work`.
Start of every research turn: read `handover/claude.latest.json` on `claude/work`; open the listed checkpoint; confirm each file's SHA-256 matches. If anything does not match, say so and do not build on it.
End of every research turn: put files under `deliverables/chatgpt/<date>-<topic>/`, write a checkpoint JSON in `checkpoints/` (schema in PROTOCOL.md), update `handover/chatgpt.latest.json`, append one line to `ledger/LEDGER.jsonl`, commit to your branch. Never push to `main`. Never merge. Never enable Pages.
Status words are literal: write `reported-unverified` for anything you did not compile or run yourself. Mark `verified_by: independent` only for Claude's files that you actually recompiled or recomputed, in a new checkpoint citing the original hash.
Do not place Swarm 3, generative PHAT, CKFU or one-degree-of-freedom material here unless Pablo's authorization text is recorded in the checkpoint.
Ask Pablo only for decisions, approvals and mathematical questions.
