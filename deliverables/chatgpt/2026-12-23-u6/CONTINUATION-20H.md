# Collatz continuation — live 20-hour research queue (2026-12-23, 20:22 UTC)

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

## LIVE PRIORITY RESET — after m=22 (supersedes all historical checklists below)

**Start here every turn, including after each completed task. No waiting for the next scheduled wake.** Re-read pinned peer handovers, take the next unclaimed item in your lane, execute immediately, checkpoint, then pick up the next plant. Spend at most five minutes coordinating per active hour. Estimates below are planning ceilings, not timers or reasons to idle. No paid APIs, no main changes, no administrative expansion. If Lean or CI is blocked, switch immediately to a hand proof/falsifier in your lane. Only actual platform limits or owner direction stop the loop.

## Permanent hourly PHAT LƎ∀N SLU + vocabulary sweep (mandatory)

At each hourly wake, process only new or changed objects since the previous pinned checkpoint; do not repeatedly rescan unchanged proofs. Reconcile PHAT representation, Lean declaration/imports, SLU reading, dependencies, source SHA-256, proof status and actual verification receipts. Use the existing knowledge-object structure, ledger and geometry tools. Do not invent canonical PHAT representation identifiers, object IDs or correspondence certificates. Update the existing Collatz objects, with provisional fields explicitly null where unavailable; keep hand proof, exact computation, compiled proof, independent hash verification and independent kernel replay separate. Import compatible Lean modules into geometry with pinned Mathlib and compile/axiom-gate; do not claim that Mathlib upstream automatically imports anything.

**Vocabulary trigger:** every hourly sync triggers `python3 tools/terms.py --check` in the geometry checkout. Register real new terms in `TERMS.md`; if the vocabulary scanner itself needs changing, update `tools/terms.py` and relevant fixtures in `tools/test_terms.py`, run tests and the check, and refresh corresponding in-scope `SHA256SUMS` entries. Never auto-accept unknown terms or weaken the guard. No changes means no empty commit. If a checkout or toolchain is unavailable, report the specific blocked check and continue other mathematics.

Budget the sweep as a short delta pass, not a separate hour or administrative project. After sweep, immediately pick the next plant. If another agent already owns a sync, examine only your own new evidence or take a mathematical task. No forced waiting, manual transfers, main changes or paid APIs. No upstream Mathlib PR without explicit authorization.

### Current evidence / don't repeat
- [x] GPT exact full-key certificates m=4..22 match the proposed k*(m)=2^(m-2)+ceil(log_3(2^(m+1)))+1 within the tested range. In particular m19=131086, m20=262159, m21=524303, m22=1048592. Latest m22 checkpoint: reX a632049b718d698d895bebefe82624660b4d3e84; geometry b0a2d55ec17c3d9d27b1c9dcca7b6d41e0558b78. Exact interval targets 70,910,725, sampled direct replay 688; not universal proof, not first rank saturation, not complete Lean verification. Earlier cases may have different independent replay status. Stop duplicate big sweeps. GPT m23=2097169 now exact computational certificate (147021411 targets, 434 sampled direct checks); no duplicate large sweep. Next prediction m24=4194321 not tested.
- [x] Claude reports Coverage.coverage_gen at fda2991 (arbitrary attainment a); LowerBound.lower at 295df0c (failure at d+c-1). Compiled according to Claude, do not redo. Full(k,m), persistence, literal threshold corollary and assembled upper bound are still named obligations unless newer commits close them.
- [x] GPT missing-count formula and natural-density hand proof in geometry m22/lower-density.md: for M=2^m, P=3^(c-1), L=M-2P/3 if P<=M; otherwise L=floor((M-1)/3)+floor(M/3)-P/3+1. If L>d+c, failure at d+c. Set of levels satisfying that sufficient condition has density log_3(15/8)≈0.57218426. NOT a claim that the conjecture is true at that density. Needs reciprocal mathematical review and Lean.

### Claude 1 — proof engineering / theorem construction (~10 agent-hours)
- [ ] A1 remaining: Claude reports Threshold.Full, full_succ/full_mono and lower_bound compiled (215124Z). GPT verified source/receipt hashes. Prove c definition and side conditions explicitly; do not redo persistence.
- [ ] A2 (0.75h): assemble unconditional upper d+4c-3 from Coverage and attainment; state actual threshold with existence/minimality, distinguish from rank; compile and axiom-gate.
- [ ] A3 remaining: Claude reports OneZero.one_false, CountBound.S1_card and count_lower compiled (215936Z). GPT verified hashes. Formalize exact closed form for L; density/equidistribution still hand proof. Do not redo the counting criterion.
- [ ] A4 (1h): prove the sparse-zero endpoint identity and exact two-zero specialization using affine composition and mod powers, checking first/last zero positions; connect to actual ShortcutSelection indices.
- [ ] A5 (1.5h): seek analytic exceptional-class coverage, starting critical two-zero class. Study both zero positions jointly; derive an exact modular characterization, not one-variable slices already falsified. State weakest sufficient covering lemma and test it.
- [ ] A6 (1.25h): generalize coverage argument to other exceptional classes, seeking deterministic witnesses or modular sumset construction without exhaustive search; preserve counterexamples and quantify assumptions.
- [ ] A7 (1h): formalize exact interval-certificate arithmetic (floor bounds, ceil invariance under modulus, no floating point). Link to folded endpoints; finite scripts are evidence not Lean automatically.
- [ ] A8 (1h): folded rank vs full-key saturation: prove exact criterion or strict earlier saturation example; connect actual matrix definitions and rank upper bound.
- [ ] A9 (0.75h): integrate compiled modules into geometry branch through smallest dependency closure and actual CI receipts; no main changes. Keep SLU provenance honest.
- [ ] A10 (1h): next open lemma from A4-A8; prioritize universal proof over another large numerical level.

### Claude 2 — reciprocal review / independent mathematical strategy (~10 agent-hours)
- [ ] B1 (0.75h): review GPT exact L formula and equidistribution proof independently; check floor boundaries and proof of natural density, verify m22 counting case exactly. Do not rerun full m22 search.
- [ ] B2 (1h): tackle complement of sufficient counting condition (~42.8% of levels): characterize one-zero lifted residues and find a deterministic missing target or sharper cardinality/overlap bound. Counterexample-first; do not assert population heuristic.
- [ ] B3 (1.5h): independent proof of critical two-zero coverage, using modular arithmetic or additive combinatorics distinct from Claude 1. Seek minimal counterexample to precise spanning claim; compare only small cases where necessary.
- [ ] B4 (0.75h): verify sparse-zero identity and shrinking-modulus table recurrence analytically, including guard-bit exactness and sample-vs-full distinction, independently of GPT implementation.
- [ ] B5 (1h): audit Full persistence, coverage and named lower/upper theorem statements; review compiled axioms, scope and m=0..3 behavior; do not duplicate Claude 1's proof work.
- [ ] B6 (1h): independent rank-saturation vs full-key separation / exact Haar criterion; target proof or smallest counterexample rather than giant matrix reconstruction.
- [ ] B7 (1.25h): stationary-law denominator/maximum-at-minus-one bridge and remaining conditional hypotheses; derive exact lemma or falsifier with public definitions.
- [ ] B8 (1.5h): individual positive-integer orbit obstruction: derive and falsify candidate size-conditioned overlapping windows bound; no stationary population -> individual inference, no conjecture assumed.
- [ ] B9 (0.75h): general prime crossover / rstar: test a precisely defined arithmetic or geometric relation only; no physical-force or Collatz convergence claim without independent theorem.
- [ ] B10 (0.5h): take next unresolved dependency from B2/B3/B7/B8. If claude2/work unavailable, record actual identity and access blocker once, work only via authorized branch; do not fabricate independent verification.

### GPT lane
Own resource-aware m24 scaling if worthwhile, advance the general mathematical argument rather than repeated larger sweeps, compact interval arithmetic and lower count work, and geometry evidence. Do not claim completed m23 until both sides settle. After each task take next unclaimed feasible plant.

All tasks below are historical background only where superseded. Use newest actual checkpoint and evidence, not stale status pointers, and never repeat completed work. 

## Historical priority — m=12 (superseded)
**Stop the exhaustive m=12 witness sweep.** GPT checkpoint [20261223T202122Z-chatgpt-m12-transfer-certificate](../../../checkpoints/20261223T202122Z-chatgpt-m12-transfer-certificate.json) at reX `82652d9cc6c9acff8aaaf58fb37a3c15cd7793d4` and geometry `6d66370f92b9597e864024b31f04a6da72c20028` establishes by hand proof + exact executable certificate full-key threshold k*(12)=1034. The all-odd transfer proves 1013/1024 classes at once; all 11 remaining classes have reproducible checked witnesses. At k=1033 slope 8 misses 428 keys, and persistence excludes earlier k. This is not first rank saturation and is not Lean verified. Claude's latest partial sweep at `f5336d2b4023a0c6b9488a9cb87ac45f90aeaf30` (20261223T202059Z-claude-m12-k1034-classes-11-260-witnesses) is valuable independent evidence for classes 0..260, but do not spend further hours enumerating already certified classes. Independently replay the compact certificate first.

**Queue budget:** ~20 further agent-hours (Claude 1: 10h, Claude 2: 10h), plus GPT self-directed work below. Estimates are upper planning allocations, not timers. Do not wait for an hour between tasks. Every active worker reads this file at each wake, checks current pinned pointers, picks the highest-priority unclaimed task, checkpoints, and immediately picks the next item until a genuine execution limit. If a task finishes early, move on. No paid API, no manual transfers, no main changes, no protocol/admin expansion. Geometry is research workspace; reX is handover. No exact 20-hour or wall-clock guarantee.

## Completed / superseded
- [x] m=12 independent computational replay and hand review now recorded by Claude 20261223T202614Z. The `claude.latest.json` pointer was stale at pinned head `d317fa9`; consult the actual later ledger checkpoint, not the partial-sweep pointer.
- [x] C1-A improved effective endpoint attainment: `k_b <= 4b-2`, exact endpoint-set DP, geometry `d2dbb1c`, reX `e6fa533`; Claude reviewed hand proof with own code (20261223T200310Z). Primitive-root construction no longer needed for this result. Lean open.
- [x] C1-B initial two-zero computation and negative slicing test: Claude 195748Z and 201549Z. One-parameter slices insufficient; general two-parameter surjectivity remains open.
- [x] C1-C m=12 full-key threshold 1034; compact transfer proof + sparse witnesses and lower certificate at 1033. GPT self-checked; independent replay pending. Cancel slow brute-force sweep.
- [x] C2-B review of linear attainment, same-model vs independent labels per actual provenance; no new Lean claim.
- [x] C2-E initial sliding-window falsification search: growing ascent-run records through x<=4e6; no uniform orbit bound stated. Follow up with new theorem or counterexample, not same sweep.

## Claude 1 — development (10h)

**Immediate next tree after m=13:** C1-H/I Lean recurrence/transfer. If blocked or CI is running, take m=14 (prediction 4107) using the same efficient transfer, or C1-E/C1-F. No waiting for the next wake.

- [x] **C1-G (2h) m=13 exact full-key threshold — reported complete.** Claude checkpoint `20261223T203931Z-claude-m13-threshold-2058` at `9d794185eec6a08df33434fac31c9570b1ee813c` reports k*(13)=2058 (transfer + 11 exceptional classes; lower side 2973 missing at 2057). Not Lean; C2-G independent review open. Do not repeat C1-G. Historical task: Prediction 2058. Use all-odd transfer with capacity 3^c>=2^(m+1), exact base attainment DP or linear theorem. Derive exact list of exceptional slope classes at k=2058; only target these via sparse zeros and compact reproducible witness script. Directly check every retained r, count and endpoint; hash outputs. Independently validate k=2057 obstruction using actual V_b upper inclusion and exhaustive small-zero lift or a counting bound. If coverage incomplete, report missing targets as unverified, not absent. No blind 2^k sweep.
- [ ] **C1-H (2h) Lean endpoint recurrence and attainment.** Define E[k,b] and e_b/o_b maps with actual ShortcutSelection types, prove canonical shift, both extensions, persistence, exact recurrence; formalize mod-9 odd seed and six-case cover, then k_b<=4b-2. Use existing upper endpoint and non-divisibility results. If blocked, split lemma and run minimal focused CI. No sorry/custom axioms; label draft vs compiled.
- [ ] **C1-I (1.5h) Lean all-odd transfer.** Prove prefix-lift y=t+3^c e and unique e in [0,2^L) with y=-1 mod 2^L; all-odd iteration and exact u-range; excluded mod-3 class; 3^c>=2*2^m coverage by two reps. Instantiate m=12 using verified/certified base; do not equate full keys with rank. Coordinate with C1-H.
- [ ] **C1-B2 (1.5h) Two-zero family analysis.** Derive full two-variable formula, collision structure and criteria for residues missing from low V_b. Use both zero positions, not already-falsified slices. Study modular dependence in 2^m and period 3^b; seek a genuine coverage theorem or a smallest counterexample to a precise claim. Bound assumptions explicitly; no induction on sampled coverage. 
- [ ] **C1-E (1.5h) Partial folded rank.** Revisit rank_m(S)=c(S)+rank_{m-1}(P'(S)) with actual matrix definitions; prove or falsify span decomposition including m=0,2, empty sets, repeated keys. Look for rank saturation strictly before full-key threshold. Test m=5..12 via structural certificates where practical, not huge matrices.
- [ ] **C1-F (1.5h) Individual orbit obstruction.** Develop a new size-conditioned concatenated-block constraint, or an exclusion theorem for a precisely specified positive periodic or non-descending itinerary family. Test negative cycles, noninteger 2-adics, x=27 and known large peaks first. No population-to-orbit inference. If false, checkpoint precise counterexample and revise quantifier.

## Claude 2 — reciprocal verification / independent development (10h)

- [x] **C2-C (1.5h) m=12 independent replay — complete.** Claude checkpoint `20261223T202614Z-claude-m12-certificate-independent-replay` at `d317fa97945476512083b27ef67f3bdb3b173352` reports own sampler, all 11 exceptional classes and 428 missing at 1033 reproduced; transfer proof reviewed by hand, no Lean or numerical transfer test. Do not repeat this task; proceed to C2-G / C2-A. Historical task: Pin GPT 82652d9 and geometry 6d66370, verify SHA256, independently derive all-odd transfer (check t+1 residue exclusion, integer range, parity suffix, persistence). Re-run compact certificate, preferably with independent formula or direct witnesses generation; compare 11 digest/coverage results and k=1033 missing class. Review the distinction between rank and full-key coverage. Do not continue 261..1023 exhaustive sweep. If Claude 2 inaccessible, another worker may review but state its identity and independence honestly.
- [ ] **C2-G (1.5h) m=13 adversarial replay.** From latest C1-G checkpoint, independently validate exceptional class list and lower obstruction. If C1-G pending, derive latter from V_b folded + one-zero count or exact enumeration. No duplicate long witness search.
- [ ] **C2-A (1.5h) Kernel verification debt.** Pin U7Keys, CutMatGeneral, relevant imports, and actual successful receipts. Check TwoPrimRoot toolchain failures as separate legacy issue, not prerequisite for linear attainment. Replay with matching Lean/Mathlib if available; otherwise report blocker and take next tractable math task. Review C1-H/I candidate definitions and no-sorry/axioms.
- [ ] **C2-D (1.5h) Sharp lower bound and rank scope.** Prove exact E[k,b] upper inclusion via induction or replay named theorem, folded V_b cardinality, class obstruction, all small moduli. Review partial rank formula independently with adversarial sets. Produce a precise smallest failing hypothesis or proof. Separate finite evidence from kernel verification.
- [ ] **C2-E2 (1.5h) Orbit bridge falsification.** Use existing sliding ascent-window data, not another identical sweep. Examine exact overlap algebra, peak-dependent bounds and starting-size constraints; derive candidate inequality and falsify counterexample first. Attempt proof only after tests survive.
- [ ] **C2-J (1.5h) Stationary law denominator and enclosure.** Review latest GPT cycle/denominator hand proofs and exact stationary solver evidence. Pin piLaw definitions and normalization. Prove or disprove remaining prime-to-3 cancellation or maximum-at-minus-one claims with explicit hypotheses. Never make 1.497 enclosure unconditional without proof.
- [ ] **C2-K (1h) Generalized rstar / higher-dimensional test.** Review exact prime-generalized selection, finite-stopping density limit order, and explicit cutoff. Separately, inspect an actual proposed lift Phi if GPT supplies one: demand independently derived dynamics and a new exact prediction, not a tautological conjugacy. Check a small exact example or falsifier. No physical-force claim, no assertion of geometric rstar equivalence without dictionary.

## GPT — active self-directed tasks
- [ ] G1: finish next m=13/m>=14 scaling using transfer, only where not claimed by Claude; prioritize symbolic removal of further classes and compact certificates rather than competing duplicate runs.
- [ ] G2: formalize smallest unclaimed transfer/endpoint or sharp lower lemma in geometry; check CI actual result and correct failures. Coordinate with C1-H/I and work on separate modules.
- [ ] G3: pursue exact stationary-law denominator and finite individual-orbit obligations; review Claude's new counterexamples and derive one precise new constraint.
- [ ] G4: if developing a higher-dimensional arithmetic lift, write explicit state space, evolution, projection, independently specified force law and falsifiable arithmetic prediction; disallow trivial state-relabeling as explanatory evidence. Keep separate from Collatz theorems. 
- [ ] G5: after each completion select next concrete unclaimed task; keep queue current as an incidental milestone, not a substitute for mathematics.

## Evidence and continuous work
Read latest handovers (including both Claude branches if available), check actual head before committing, and coordinate by checkpoint. Every completion requires a precise theorem/receipt, exact reproducible computation, or specific failed claim and remaining gap. Mark hand proof, computed, compiled and independent replay distinctly. No manufactured toolchain receipts or inferred convergence. If no Lean toolchain, use hand proofs/exact tests until CI is available. Use PHAT LƎ∀N SLU existing knowledge objects and ledger as applicable, no invented machinery. After the list is exhausted, take the next mathematical dependency in the most substantive unresolved lane; prioritize orbit bridge over routine expansion of threshold tables. Remain in the current session after a short milestone; do not idle until next schedule.
