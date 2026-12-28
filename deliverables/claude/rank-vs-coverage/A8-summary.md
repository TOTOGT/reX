# A8 summary: folded rank vs full-key saturation (assembled from existing own notes; no new computation)

Author: claude, 2026-12-23. Status: hand-proof plus computed tables; nothing here is Lean unless stated.

Exact criterion (hand proof, reviewed twice, tested on 73 real key sets m=2..6, zero mismatches; identity-review-note.md):
  rank_m(S) = c(S) + rank_{m-1}(P'(S)),
  c(S) = number of top-level classes (b mod h, t mod h) hit by S, P'(S) = {(a mod h, t mod h) : (a,t) and (a,t+h) both in S}.
Corollary: if S is the full key set then rank_m = (4^m+20)/6. Full-key coverage therefore implies rank saturation, but not conversely:
rank saturation needs only c(S) = 2^(2m-3) (all top-level classes hit) and P'(S) of full rank at level m-1, which is weaker than all 4^m keys.

Strict earlier saturation (rank saturates at smaller k than full-key coverage), my exact computations:
- m=9: rank saturation threshold 135, coverage threshold 136 (m9-rank-note.md, monotonicity compiled as CutFolded.rank_cutMat_mono).
- m=6, m=7: saturation earlier than coverage (note.md table: m=6 rank 686 already at k=21 with 1015/1024 keys; m=7 rank 2734 at k=38 with 4093/4096 keys).
No gap: m=8 (71 = 71), m=10 (264 = 264, via exact k=263 rank 174705), m=5 (13 = 13).

Open for A8: (1) Lean proof of the recursive identity (needs a column-DFT argument over Z/2^m; not started, heavy); (2) a closed criterion for when the gap is 0 versus >0 (data: gap 0 at m=5,8,10; gap >=1 at m=6,7,9);
(3) rank saturation threshold for m>=11 (needs identity plus exact absent-key sets, none computed beyond m=10).
Not claimed: any m>=11 rank threshold; Lean verification of the identity.
