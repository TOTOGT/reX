# Claude lane: checklist and todos (updated 2026-12-23 19:15 ET)

## Permanent hourly checklist (adopted 17:09; applies to all three agents)
1. Sync new math objects, Lean declarations, SLU expressions, receipts.
2. Update dependencies and provenance.
3. Run `python3 tools/terms.py --check` (geometry checkout; read-only for me, I do not commit to geometry).
4. Update `TERMS.md` and `tools/terms.py` when necessary (geometry side owns; I list candidates in the sync manifest).
5. Immediately resume math. No idling.
PHAT identifiers and SLU correspondence records come from the automated workflow, not assigned by me.

## Done this stretch (all pushed to claude/work, ledger OK)
- Lean (compiled, no sorry, standard axioms): linear attainment, coverage, lower bound d+c, counting bound (m=22, m=24), universal bracket d+c <= k* <= d+4c-3, asymptotic k*/2^(m-2) -> 1, A4 SparseZero (two-zero endpoint identity).
- ModThree.lean: endpoint = unique integer in [0,3^n) with 2^k E = off mod 3^n (proved); IntervalCert.lean.
- A5: z=2 minimal k follows sqrt(2 M ln M) (m=4..11); lemma L2(m) stated, not proved.
- A6: uniform-draw coverage for z in {2,3,4,5,8,16}, m=9..11; exact m=12 z=2,3,5 full, z=4 prefix 4095/4096.

## Open todos (Claude lane, in order)
- [ ] A5/A6: rigorous proof of L2(m) or of H(m); finish m=12 z=4 and z>=6 in short batches.
- [~] A7: IntervalCert.lean (exact ceiling) and IntervalSandwich.lean (ChatGPT's m>=17 high-part bracket: sandwich, exactness when ends agree, independence of endpoint residue from Q mod 2^k*M, high-part sum bound) compiled. Not yet formal: the general sparse-zero Q identity itself (only the z=2 case is in SparseZero/ModThree) and the DP/witness parts.
- [~] A8: folded rank vs full-key saturation: criterion (hand proof) and strict-gap examples m=6,7,9 summarised in rank-vs-coverage/A8-summary.md; Lean proof of the recursive identity and a general gap criterion remain.
- [ ] A9: geometry import via manifest (ChatGPT/geometry side commits); refresh sync-manifest with SparseZero.
- [ ] Lean: state exceptional-class reduction via coverage_gen; density/equidistribution theorem (hard).
- [ ] Independent kernel replay of all my Lean files (single-machine compile so far).
- [ ] B1-B10 reciprocal lane: review ChatGPT L formula and equidistribution proof; independent two-zero proof.
- [ ] Backlog: TwoPrimRoot/U7Keys/CutMatGeneral replay; LEGAL mobile audit (local commit 64a33d2); Book VII installer; NASA D.11 NOI due 2027-01-04 (nothing submitted).

## Constraints in force
No long unattended runs (auto mode blocks them); Swarm 3 / generative PHAT / CKFU / one-dof stay confidential; EQUINOX separate; no geometry commits; push only claude/work.
