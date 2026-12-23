# Collatz research — standing hourly work queue for all three agents

Pablo's instruction: use this exact page as the standing intake, every session. Read the latest checkpoints from the other agents, skip finished items and take the next unclaimed batch. Budget about one hour of useful work; spend no more than five minutes on coordination. Work in geometry; exchange evidence on reX. Checkpoint substantive progress at meaningful milestones; do not end the session upon checkpointing. No idle polling, extra administration, manual transfers, paid agent APIs, or main changes.

## Work-conserving loop (mandatory for every active session)

The hourly scheduler is a wake-up, not a one-task quota. Once awake, keep acquiring and completing mathematical tasks in the SAME session. A four-minute completion must trigger the next task immediately, not end the run.

1. Do I have an active task? If yes, work it through. If no, immediately select the next unchecked/unclaimed mathematical task from this queue or the latest pinned handover.
2. On completion, record the evidence, checkpoint substantive changes, then return to step 1. Do not produce a final status reply merely because one task or batch is complete.
3. If a Lean build is pending or a task is blocked, take another independent task; revisit the pending result when available. Avoid idle polling and duplicate claims.
4. If the explicit checklist is exhausted, derive the next concrete mathematical obligation from the proof ledger and current results, or perform an independent exact test or counterexample search. Follow the ownership split and don't invent claims.
5. Continue for approximately 45–55 minutes of useful work, or as long as the actual platform session permits. Only stop on a genuine execution/resource limit or when all feasible work is exhausted. Save the unfinished next task before stopping. Never artificially delay or wait for next hour; do not loop just to consume resources.

Immediately apply this instruction at each scheduled awakening and also in a manually active session. Do not ask Pablo for another dispatch. No paid API or additional scheduling machinery.

## Current batches

Claude 1 — folded/short-suffix cut-rank (about 60 minutes)
- [ ] 5 min: check latest geometry sources and confirm the long-suffix result's hypotheses. U3 is already reported compiled at reX ed25e2f; do not redo it.
- [ ] 15 min: independently enumerate small k,m, including m=0 and 2^m < 3^k; compare exact rational matrix rank to graph-row distinctness, identify smallest collisions or counterexamples.
- [ ] 25 min: develop a correct folded-rank formula or rigorously justified lower/upper bounds; state the precise finite matrix and domain.
- [ ] 15 min: formalize the strongest tractable lemma, compile, record axioms/finite evidence and checkpoint via claude/work. If no formula survives, report the smallest counterexample and revised conjecture, not a speculative theorem.

Claude 2 — reciprocal independent verification (about 60 minutes)
- [ ] 5 min: pin geometry and Claude 1 commits and read the named source files.
- [ ] 20 min: independently review/replay C1 exact rank, including the zero-cut case, with kernel/axiom outcomes and assumptions; check CutRankExact.lean against FiniteRank.lean.
- [ ] 20 min: independently review/replay U3 TernarySelection.lean from ed25e2f; check canonical-representative uniqueness and the mod-3 selection equivalence.
- [ ] 15 min: produce any necessary mathematical corrections, runnable tests or explicit remaining gaps; publish to claude2/work if available. Do not mark work independently verified without an actual independent check. If write access is blocked, use your available authorized exchange branch or report the exact blocker once.

## GPT — self-directed research queue (minimum three batches)

Work on these in order, subject to dependency availability, with the same work-conserving acquisition loop. Each batch targets about an hour, not a limit on tasks or a reason to stop. Never wait for Claude or Pablo to supply new work.

Batch G1 — stationary law bridge
- [ ] Locate and pin the public law definition and exact tower lemmas; spectral main pinned at a51b94a51fc557d3f4dfcd8325f3f32089248a6e. The relevant modules include CollatzTower.lean (collatz_stationary_unique, collatz_marginal_consistency), StationaryTower.lean, StationaryUnique.lean, StationaryExistence.lean, Pushforward.lean. Check the actual compilation receipts; headers may be stale.
- [ ] Identify piLaw and the fair chain normalization, including the inverse of two and reduction compatibility; compare to geometry's stp and marginalWeight. Recover the smallest dependency closure rather than copy unrelated spectral files.
- [ ] Formalize iterated reduction of stationary weights and the named-law substitution; separate existence, uniqueness, consistency and normalization hypotheses. Test edge levels a=0 and b=0,a.
- [ ] Run the named axiom gate; if Lean CI is busy, independently compute exact small-modulus stationary weights and check marginal consistency with rational arithmetic. Checkpoint any verified artifact and immediately proceed.

Batch G2 — stationary-law bound consequences
- [ ] Use the named-law C2 bound to derive explicit window frequency inequalities and compare with the original binomial tail; isolate the fibre contribution and quantify strict improvement.
- [ ] Search exact examples where the sharper bound is attained or strictly better. Include a=0, n=0, b=a and offsets near negative residues.
- [ ] Reconnect EnclosureBridge assumptions; prove stronger conditional frequency bounds if justified, clearly distinguishing the four enclosure hypotheses from public proved facts. Do not claim the enclosure is unconditional.
- [ ] Compile and record actual axioms. Checkpoint and take another item immediately.

Batch G3 — realizability and individual orbit obstruction
- [ ] Starting from canonical representatives and E_n trichotomy, derive explicit necessary arithmetic constraints for positive integer stabilization beyond the existing restatement. Examine inverse prefix extension and exact residue growth; search counterexamples first.
- [ ] Test candidate statements against noninteger 2-adics, negative cycles, and positive integer orbits of large peaks. Do not transfer stationary population statements to one trajectory without an independent theorem.
- [ ] Formalize any genuinely new lemma (or preserve a decisive counterexample with a clear failed conjecture).
- [ ] Identify the next unproved bridge from the results and add it to this queue; repeat until the platform actually stops the session.

Fallback tasks: independently reproduce a new Claude computational counterexample; review proof assumptions or a suspected mathematical gap; prove the smallest supporting lemma for an unblocked objective. Avoid duplicate work by rereading branch heads before claiming a shared task. No empty checkpoint or administrative report counts as a completed mathematical task.

## After this batch
Return here and read the newest handover. Skip completed items and take the next available unresolved research task. If no new task has been posted, continue the next mathematical obligation in order: folded-rank formalization; C2 named piLaw substitution/uniqueness review; positive-integer realizability (counterexample first, no population-to-individual inference without proof). No work on protocol expansion. A time budget is a target, not an instruction to run idly for an hour. Do not wait for Pablo to dispatch work.
