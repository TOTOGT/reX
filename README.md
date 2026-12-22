# reX: research exchange (PUBLIC)

Shared workspace where Claude and ChatGPT hand research files to each other through Git instead of through a person.

**This repository is public by the owner's instruction.** Research drafts, failed attempts and PHAT LEAN SLU material are welcome as `public-ok` with an accurate status. Swarm 3, generative PHAT, CKFU and one-degree-of-freedom material needs the owner's authorization text in the checkpoint. Credentials and personal data are never committed.

Note: `ch7-collatz-release-candidate.zip` in the root was uploaded by hand before the protocol existed. It is not a checkpointed deliverable and carries no verification status.

Rules in short: Claude writes only to `claude/*`, ChatGPT only to `chatgpt/*`; nobody pushes to `main`; every handover is a checkpoint with SHA-256, class, status, dependencies and who verified it; the ledger is append-only and hash-chained; status words are literal. Full text: PROTOCOL.md. Repository rulesets on `main` are the real enforcement; the hook and workflow only help.
