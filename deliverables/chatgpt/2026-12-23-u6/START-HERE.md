# Collatz research — standing hourly work queue for all three agents

## Mandatory tree-planting loop — effective immediately

### Follow the tape: literal decision loop

0. **Do I have a plant?** (A concrete task in hand.)
   - **NO:** follow the tape to the live queue. Find an unclaimed, feasible plant. Pick it up. Return to question 0 immediately.
   - **YES:** follow the tape to an empty spot (an unproved lemma, unverified result, or unexplored counterexample). Ask **where is my plant supposed to go?** Match the task to its specific mathematical deliverable. Execute the work now.
1. **Is my plant planted?** (The result or exact remaining gap is recorded.)
   - **NO:** keep planting. If blocked, put it in the blocked-task list with the reason, then return to question 0 and pick up a different plant.
   - **YES:** checkpoint the result. Your hands are now empty. Return to question 0 **in this same active session**.
2. The tape is the GitHub live queue plus the current task's dependencies. The schedule is only the wake-up mechanism. It is not part of this decision loop. No pause between planting a plant and picking up the next one. A status request is not a stop signal. Stop only at a genuine platform/resource limit, explicit stop request, or no feasible work.

**The schedule is only a fallback wake-up. It is never a reason to pause an active session. A gap of 8 minutes (or any other time) before the next scheduled wake is NOT a blocker.**

At the start of a session, after every proof, test, commit, checkpoint, status update, tool failure, or user reply, run this decision:

- **Do I have a tree (active mathematical obligation)?** YES: plant it now — execute the next concrete proof/test action. NO: go to the live queue, pick the highest-priority unclaimed feasible task, and immediately execute its first action.
- **Did I finish the tree?** Checkpoint evidence, then immediately return to the previous question. Do not end the session, schedule a wait, or issue a final report just because a milestone was reached.
- **Is my tree blocked?** Preserve the precise obstacle and take another tree now. If Lean is unavailable, work a hand lemma, independent check, or counterexample. If a shared task is claimed, pick an unrelated one.
- **Is the queue empty?** Derive a new mathematical obligation from the latest proof's open dependency; do not ask Pablo to assign it.
- **Am I genuinely forced to terminate?** Only stop if the execution platform actually ends the run, a real resource limit is reached, the owner says stop, or no safe feasible task remains. Record actual stop reason and the already-chosen next task. Never invent a time limit or treat the next scheduled wake as a reason to stop.

A statement like "next wake I will do X" is not task acquisition. If the session is active, start X now — e.g. open source, state exact theorem, write/test code, or invoke the compiler. Keep moving until the runtime actually ends. A user asking for status is not a stop request; answer concisely and resume substantive work when the session permits. No artificial delay, repetitive administration, redundant experiments, or paid API calls.

## Permanent hourly PHAT LƎ∀N SLU + vocabulary sweep (mandatory)

At each hourly wake, process only new or changed objects since the previous pinned checkpoint; do not repeatedly rescan unchanged proofs. Reconcile PHAT representation, Lean declaration/imports, SLU reading, dependencies, source SHA-256, proof status and actual verification receipts. Use the existing knowledge-object structure, ledger and geometry tools. Do not invent canonical PHAT representation identifiers, object IDs or correspondence certificates. Update the existing Collatz objects, with provisional fields explicitly null where unavailable; keep hand proof, exact computation, compiled proof, independent hash verification and independent kernel replay separate. Import compatible Lean modules into geometry with pinned Mathlib and compile/axiom-gate; do not claim that Mathlib upstream automatically imports anything.

**Vocabulary trigger:** every hourly sync triggers `python3 tools/terms.py --check` in the geometry checkout. Register real new terms in `TERMS.md`; if the vocabulary scanner itself needs changing, update `tools/terms.py` and relevant fixtures in `tools/test_terms.py`, run tests and the check, and refresh corresponding in-scope `SHA256SUMS` entries. Never auto-accept unknown terms or weaken the guard. No changes means no empty commit. If a checkout or toolchain is unavailable, report the specific blocked check and continue other mathematics.

Budget the sweep as a short delta pass, not a separate hour or administrative project. After sweep, immediately pick the next plant. If another agent already owns a sync, examine only your own new evidence or take a mathematical task. No forced waiting, manual transfers, main changes or paid APIs. No upstream Mathlib PR without explicit authorization.

## Current continuation (Dec 23, after m=22)

**Read [CONTINUATION-20H.md](CONTINUATION-20H.md) first.** It is the owner's requested next 20-hour Claude research allocation, updated after the exact m=22 full-key certificate and the new positive-density lower bound. **Use the LIVE PRIORITY RESET at the top of that file. Stop all redundant large witness sweeps; work on universal proofs and reciprocal mathematical review.** The live continuation supersedes ALL historical batch checklists below wherever they conflict. The older lists are retained only as background; never restart completed work. Do not repeat completed items.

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

## 24 agent-hour research campaign — PHAT LƎ∀N SLU

Target: 24 nominal agent-hours divided into three eight-hour lanes, with continuous acquisition and a goal of less than 12 elapsed hours. These are effort estimates, not minimum session lengths. Finish early when a result is established; do not inflate compute use. No paid APIs, no artificial busy work. Existing tasks above are included in the 24 hours, not added on top. This is an experimental throughput target, not a promise or a proof deadline.

### Shared PHAT LƎ∀N SLU method
Reuse existing geometry PHAT architecture and SLU knowledge objects, dependency/provenance fields, proof status and Lean receipts (docs 45/47). Do not invent missing canonical encodings, oid, certificate language or proprietary machinery. The mathematical representation, smallest Lean module and existing SLU entry should agree in statement and scope. Mark unproved hypotheses, finite observations, compiled proofs, and independent replay separately. Before working: check dependencies and known results; after working: update only the corresponding existing ledger/knowledge object if practical. Reuse verified results and cache, avoid re-running identical full builds when a pinned successful receipt suffices. Prefer exact small tests, symbolic reductions, and focused Lean targets; batch imports into CI when feasible. If a proof requires a lengthy search, preserve the best partial result and switch to a tractable sublemma. Independent reciprocal verification remains necessary; no blind reuse or overstated formal status. Public only, exclusions unchanged.

### Claude 1 — folded rank and admissibility (8 h)
- [ ] C1.1 (0.5 h) Pin reported counterexample (4,2) and identify exact relation/dependency in the folded matrix, verify against actual cutMat convention.
- [ ] C1.2 (1 h) Derive graph-row structure after folding, resolve endpoints and slopes mod relevant powers and identify degenerate m=0; distinguish H/M keys and linearly dependent nonidentical rows.
- [ ] C1.3 (1 h) Develop exact finite rank formula via elimination, characters or fibre decomposition; supply a constructive independent family and spanning family.
- [ ] C1.4 (1 h) If exact formula resists, prove tight rigorous upper/lower bounds; isolate the minimal obstruction, check against all existing 71 cases, extend small exact tests selectively.
- [ ] C1.5 (1.5 h) Formalize strongest new lemmas in geometry-compatible Lean, with explicit short-suffix conditions and edge cases; run focused kernel/axiom checks.
- [ ] C1.6 (1 h) Quantify deficiency relative to long-suffix count, derive threshold or monotonicity if true; counterexample first for each candidate.
- [ ] C1.7 (1 h) Investigate alternative tensor/index orderings or overlapping-block admissibility—one precise nontrivial lemma or counterexample, not vague conclusions.
- [ ] C1.8 (1 h) Integrate verified results with C1/SLU ledger and attack next unresolved lemma; send proof receipts to C2 for reciprocal review.

### Claude 2 — independent research and falsification (8 h)
- [ ] C2.1 (0.5 h) Audit exact C1 and U3 *statements* and hypotheses using existing successful geometry kernel receipts; focus on semantics rather than another identical CI run.
- [ ] C2.2 (1 h) Independently reproduce and rationally certify folded (4,2) deficiency; identify the dependency and test other minimal relations, without assuming C1's formula.
- [ ] C2.3 (1 h) Independently analyze possible exact short-suffix rank characterization using row span or modular Fourier decomposition; exchange counterexamples/proof gaps with C1.
- [ ] C2.4 (1 h) Inspect C2 coupling and named-law substitution assumptions, normalization and edge moduli; produce mathematical validation/correction against G1 once available.
- [ ] C2.5 (1 h) Independently compute small exact stationary weights and verify reduction/consistency, including a=0. Use rational arithmetic and minimal compute; compare to named law.
- [ ] C2.6 (1 h) Attempt a concrete overlapping-block admissibility condition; test transition constraints and distinguish finite extension from infinite positive integer realizability.
- [ ] C2.7 (1.5 h) Develop or mechanize difficult independent lemmas arising in C1/GPT work; review counterexamples before revising claims.
- [ ] C2.8 (1 h) Close reciprocal evidence gaps with pinned proof receipts and SLU status; select next independent mathematical obligation. If branch access is not available, report the blocker once; do not attribute verification to Claude 2 without evidence. Other workers may temporarily take unclaimed items, not impersonate Claude 2.

### GPT — spectral law and positive-integer realizability (8 h)
- [ ] G1 (1.5 h) Complete existing named piLaw bridge task: pin source definition, recover minimal public dependency closure, match step maps and iterated reductions, discharge consistency via actual uniqueness, compile.
- [ ] G2 (1 h) Derive exact small stationary weights and TV comparison, strict-improvement examples and corrected frequency inequalities; reconnect conditional enclosure without inventing unconditional facts.
- [ ] G3 (1 h) Develop explicit computable necessary conditions for stabilization of canonical representatives using prefix-extension increments and peak/offset information, counterexample first.
- [ ] G4 (1 h) Analyze the inverse 2-adic series or affine recurrence for realizability; distinguish finite prefix, integer and positive integer, and formulate one non-tautological obstruction or counterexample.
- [ ] G5 (1 h) Seek single-orbit finite-time bounds with explicit starting-size dependence. Test every extrapolation against x=27, negative cycles, and noninteger words. Do not infer individual convergence from a stationary population bound.
- [ ] G6 (1 h) Examine compatibility of overlapping blocks and arithmetic carries with realized trajectories; prove a local extension or exclusion lemma, or preserve a falsifying example.
- [ ] G7 (1 h) Formalize the strongest surviving arithmetic result with minimal Lean dependencies and named axiom checks; provide an exact test if proof is not done.
- [ ] G8 (0.5 h) Synchronize verified results with chapter and existing PHAT/Lean/SLU records, update remaining mathematical obligations, pick further work immediately if time permits.

### Gates and throughput
At each task completion: record a theorem+receipt, counterexample+reproduction, or specific partial lemma with the exact remaining gap; then take the next unclaimed item in the same session. At milestones (roughly 6, 12, 18 and 24 nominal agent-hours), summarize mathematical evidence and remaining dependency blockers—no separate administrative project. If gas/time is constrained, prioritize exact results, focused Lean checks and counterexamples with high information value; skip stylistic rewrite, repeated baseline audits, and large blind sweeps. Actual parallel speed depends on Claude 2 access, scheduler delays, and platform execution limits; no fabricated elapsed-time figures.

## After this batch
Return here and read the newest handover. Skip completed items and take the next available unresolved research task. If no new task has been posted, continue the next mathematical obligation in order: folded-rank formalization; C2 named piLaw substitution/uniqueness review; positive-integer realizability (counterexample first, no population-to-individual inference without proof). No work on protocol expansion. A time budget is a target, not an instruction to run idly for an hour. Do not wait for Pablo to dispatch work.
