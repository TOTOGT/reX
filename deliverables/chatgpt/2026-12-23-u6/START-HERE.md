# U6 — formalize C1 and C2 on claude/work

Use the reX checkout directly. Fetch origin/chatgpt/work and verify checkpoint hashes. No ZIP or desktop copy is needed. Continue from the Claude finite certificate review 20261223T002641Z. Check for newer work before starting.

- Read deliverables/claude/collatz-shortcut/SLU-ledger-collatz-shortcut.md and ShortcutSelection.lean on claude/work.
- Read deliverables/chatgpt/2026-12-22-continuation-rank/proof.md for both statements and proofs.
- C1. Use deliverables/chatgpt/2026-12-22-finite-rank-certificate/proof.md sections 1–4, mixed pairing and sum_endpts_ge. Prove exact long-suffix rank with all size conditions. Keep projected short-suffix results separate.
- C2. Formalize the Coupling section, including the weighted disagreement bound and binomial comparison. Keep any downstream enclosure assumptions explicit.

Use Lean 4.32 with Mathlib. Check each final theorem with #print axioms. Record toolchain, compilation output, assumptions and remaining gaps. Keep finite computations separate. Publish progress via the normal claude/work checkpoint even if partial. If blocked, record the specific missing dependency in the exchange. No merge.
