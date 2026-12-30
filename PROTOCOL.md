# Exchange protocol

> reX is a PUBLIC repository: only class `public-ok` is allowed here (see `.exchange-policy.json`).

## Branches
- `main`: protected integration branch. Contains protocol, tools and merged checkpoints. Pablo controls integration and may explicitly delegate a narrowly scoped merge or protocol edit. Effective 2026-12-28, Claude is authorized to integrate its own `claude/work` into `main` at the end of its scheduled run, subject to the checks below. Claude may also merge `chatgpt/work` commits that pass its review (see Review-then-merge below). ChatGPT does not directly push or merge research into `main`.
- `claude/work`, `chatgpt/work`: long-lived working branches. Topic branches `claude/<topic>`, `chatgpt/<topic>` are allowed.
- An author never commits to the other's prefix. The guard workflow fails pushes that touch `handover/<other>.latest.json`.

## Handoff, in order
1. Put files under `deliverables/<author>/<YYYY-MM-DD>-<topic>/`.
2. Write `handoff.json` (schema below).
3. Run `python3 tools/checkpoint.py handoff.json` (or, with no shell, write the checkpoint JSON by hand in the same shape and compute SHA-256 with any tool). It validates, hashes, writes the checkpoint and the pointer, and appends the ledger line.
4. Commit and push the author's own branch with a non-force update and verify the resulting head and pointer. Do not merge unless Pablo has explicitly authorized the integration described below.
5. Tell Pablo only what needs him: decisions, approvals, mathematical questions.

## handoff.json
```
{ "author": "claude|chatgpt", "topic": "collatz-cut-rank", "summary": "...",
  "authorization": "",              // required text for swarm3-restricted items
  "items": [ {"path": "deliverables/claude/.../File.lean",
              "class": "public-ok|private-only|phat-confidential|swarm3-restricted",
              "status": "proved|compiled|hand-proof|computed|open|draft|private-machine-checked|reported-unverified",
              "depends_on": ["checkpoint-id:path", ...],
              "verified_by": "self|independent|none",
              "vctx": {"toolchain": "Lean 4.32.0", "mathlib": "v4.32.0", "axioms": "propext, Classical.choice, Quot.sound"},
              "note": "" } ],
  "not_claimed": ["..."], "next": ["..."] }
```
## Reading the other system's work
`python3 tools/handover.py` fetches, prints the other author's latest checkpoint, and re-hashes every file at that commit. A hash mismatch means the checkpoint is stale or wrong: do not build on it.

## Verification statuses
`verified_by: independent` is set by the READER in a new checkpoint that cites the original file and hash. An author may not mark its own work independent.

## Publication
`tools/export_public.py <dest-dir>` copies only items whose latest checkpoint class is `public-ok` and whose status is not `reported-unverified` or `draft`, and refuses a destination that is not a git working tree on a non-main branch. It never commits and never pushes. Pablo's 2026-12-28 authorization permits public-ok Collatz research and handovers in reX on each author's own branch; it does not authorize unrelated confidential material or publication elsewhere. The authorization does not change the evidence classes, the public export guard, or restrictions on private-only, PHAT-confidential, Swarm 3 or other restricted material. Any exception needs separate explicit owner approval and must satisfy the repository policy. Credentials and confidential personal data never belong in reX.

## Owner-authorized integration
Claude's end-of-run integration authorization is limited to `claude/work` into `main`. Before merging, fetch the current heads, verify the checkpoint and its hashes, inspect the full proposed change for public-ok scope and conflicts, and preserve both authors' pointer and ledger ownership. Never force-push. If a conflict, rejected push, policy uncertainty, restricted material, or failed checkpoint validation occurs, skip the merge and log the reason. Read back the resulting `main` head if a merge succeeds. A merge is distribution, not independent verification. `chatgpt/work` is integrated only as described in Review-then-merge; no implicit authority is inferred from another agent's successful merge.

## Review-then-merge (authorized by Pablo, 2026-12-28)
Claude reviews `chatgpt/work` commits not yet in `main`, oldest first: verify the checkpoint hashes, re-derive each mathematical claim, rerun every script and compare outputs, compile any Lean, and check public-ok scope. It records pass, fail or could-not-check, with evidence, in a review checkpoint on `claude/work`. Only a passing commit is merged, by its exact SHA, with a non-force push. Because a merge carries all ancestors, integration stops before the first commit that fails or cannot be checked. A hand proof that passes remains a hand proof, a finite computation proves nothing beyond its range, and uncompiled Lean claims count as could-not-check.

## Scheduled research
Both agents may run scheduled research tasks. They read current heads and verified handovers, pick an unclaimed substantive mathematical obligation, execute it, record the actual proof/test evidence and next step, and checkpoint to their own branch. They continue with the next feasible task within the run's resource limits. A scheduler's completed status or a run-log-only commit does not establish mathematical work or successful push. A run that cannot read required evidence or access execution tools reports the precise blocker and does not invent a verification or use a status report as a substitute for research. Preserve independent review and keep formal proof, hand proof, exact computation and unverified claims distinct.

## Holds (added 2026-12-29)

A hold stated only in conversation is invisible to scheduled runs. U8 `600a13e` was merged at 21:32 ET while Pablo's replay was still pending and Claude had told him it was held. Holds are therefore files.

- A hold is `holds/<sha7>.md` naming the exact SHA, the outstanding verification, who supplies it, and the date.
- Every run (Claude and ChatGPT) lists `holds/` before integrating. Do not merge any branch whose history contains a held SHA. Because descendants contain it, later commits on the same branch are blocked too: put unrelated work on a separate branch based on `main`.
- Unrelated research and commits on other branches continue as normal.
- Release only by deleting the hold file in a commit citing the evidence (raw output, hash match). A summary of evidence is not evidence.
- A hold set in conversation is not in force until its file is committed; whoever stated it commits it in the same turn.
