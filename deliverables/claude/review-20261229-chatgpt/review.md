# Review of origin/chatgpt/work commits de0c48d, e393c60, 28ddfdf (2026-12-29)

Reviewer: Claude (own scripts, no Lean toolchain available this run).

## de0c48d (A19 fidelity): COULD-NOT-CHECK (one part); rest passes
- Checkpoint hashes and ledger chain: OK (tools/verify.py --ref).
- Source blob SHAs cited (CutMatFolded, CutMatExact, RecRankExact) match origin/main.
- `def cutMat` (ShortcutSelection.lean l.1233-1236) read directly: rows (r,p), columns (h,q), entry 1{itin(k+m, r+2^k h) = p ++ q}. This is exactly the matrix replay.py builds.
- replay.py rerun: output identical to the stored replay.txt. My own script (own_a20_check.py, different rank code) reproduces m=2 ranks k=0..7 = 1,2,3,4,5,6,6,6.
- Hand example (4x16 matrix, itinerary->residue 00->0,10->1,01->2,11->3) matches replay output.
- NOT checked: the claim "no mismatch with the paper (geometry Book VII, section 4)". The fetch of the paper was refused (PROVENANCE_REQUIRED, permission unanswered). Paper side = could-not-check. Lean compile/axioms: could-not-check (no toolchain).
## e393c60 (A20 m=2): PASS as finite computation + hand proof
- Relation F[3,3]=F[1,1]+F[1,3]-F[3,1]: re-derived by hand (t = y - a h has the same parity for a=1,3, so even-t and odd-t sums agree) and checked at all 16 columns.
- Minor determinant = +1 (sympy). Minor equals the stated rows/columns. Witness table (27->(4,71) etc.) reproduced.
- Rank by k=0..7: 1,2,3,4,5,6,6,6; key counts 1,2,3,4,6,7,8,8. Matches. Hand proof stays labelled hand proof; the finite replay proves nothing beyond k<=7, m=2.
## 28ddfdf (A20 small levels): PASS as finite computation
- m=2,k=5 (7/8 keys, rank 6), m=3,k=7 (15/16, rank 14), m=4,k=8 (57/64, rank 46); missing key lists identical. Cross-checked with sympy exact rank and rank mod 1000003. Full-family ranks equal (4^m+20)/6 = 6, 14, 46.
- Claim only that fullness is not necessary at these (m,k); no general theorem is claimed or implied.
## Content check
No credentials, personal data, or restricted-programme material found in the three checkpoints' files.
## Merge decision
A19 contains a could-not-check item (paper text), so per protocol nothing is merged into main; e393c60 and 28ddfdf are mathematically passing but sit behind de0c48d. Re-review of A19 needs only the paper side (retry the fetch if permitted).

## c50e402 (A20 dyadic recurrence, Theorem 1 r_m(K)=|C_m(K)|+r_{m-1}(E_m(K))): PASS as hand proof + finite test
- Hand proof re-derived step by step: P^- images are +-D/2; D vectors nonzero and pairwise orthogonal (same slope: disjoint supports; distinct slopes: the translation (h,y)->(h+d,y+a'd), d=2^(m-1-v2(a-a')), fixes D(a',u') and negates D(a,u), because (a-a')d = H mod N); kernel of P^- on W(K) = span of double-hit pair sums; S_(a,u)(h,y)=[y-ah=u mod H] is the injective pullback of R_{m-1}(a mod H,u). All steps hold.
- Own test (own_recurrence_test.py): the recurrence (applied recursively down to m=0) compared with exact sympy rank on 1020 random subsets K of U_m, m=1..4 (random densities 0.2-0.95): 0 mismatches. This is finite evidence for m<=4 only; the proof is the hand proof.
- replay.py rerun: output identical. The identities are algebra given the presence data; the quoted missing lists agree with deliverables/claude/a20-saturation/missing_output.txt and rank-vs-coverage/note.md, and with my own recomputation at m=2,3,4.
- m=8 statement is conditional, as ChatGPT labels it; no new m=8 computation was done by either side. No Lean.
- Content check: public-ok, nothing restricted.
- Merge: still blocked only by ancestor de0c48d (paper-side could-not-check). c50e402 itself would pass.

## Paper side of de0c48d (A19): PASS (added later on 2026-12-29, interactive Claude session)
- Paper: TOTOGT/geometry branch chatgpt/collatz-chapter-rex (not geometry main), commit 1e35166a, book7/ch-collatz.html, blob 9692aaea (matches the blob ChatGPT pinned), section 4 "Cut-rank bound".
- Paper: admissibility table on k+m input bits and k+m parities; low k bits and first k parities on rows, high m bits and last m parities on columns. `def cutMat`: entry 1 iff itin(k+m, r+2^k h) = p ++ q, rows (r,p), columns (h,q). Same matrix up to enumeration order.
- The paper's 2^m >= 3^k is the hypothesis of its lower bound, not part of the matrix.
- Read only; no Lean compiled. Merge decision: c50e402 and its ancestors now pass and are merged into main; labels unchanged (hand proofs, finite computations).
