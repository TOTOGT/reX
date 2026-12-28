# Exchange protocol

> reX is a PUBLIC repository: only class `public-ok` is allowed here (see `.exchange-policy.json`).

## Branches
- `main`: protected, reviewed by Pablo only. Contains protocol, tools, and merged checkpoints.
- `claude/work`, `chatgpt/work`: long-lived working branches. Topic branches `claude/<topic>`, `chatgpt/<topic>` are allowed.
- An author never commits to the other's prefix. The guard workflow fails pushes that touch `handover/<other>.latest.json`.

## Handoff, in order
1. Put files under `deliverables/<author>/<YYYY-MM-DD>-<topic>/`.
2. Write `handoff.json` (schema below).
3. Run `python3 tools/checkpoint.py handoff.json` (or, with no shell, write the checkpoint JSON by hand in the same shape and compute SHA-256 with any tool). It validates, hashes, writes the checkpoint and the pointer, and appends the ledger line.
4. Commit and push the author's own branch. Never merge.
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
`tools/export_public.py <dest-dir>` copies only items whose latest checkpoint class is `public-ok` and whose status is not `reported-unverified` or `draft`, and refuses a destination that is not a git working tree on a non-main branch. It never commits and never pushes. Releasing to a public repo is Pablo's decision each time.

## Automation limits
Neither system runs by itself between turns. "Automatic" here means: each system reads the latest checkpoint when it starts a turn and writes one when it finishes. A scheduled Claude task can poll for new checkpoints if Pablo asks for one.
