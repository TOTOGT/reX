# B11 source-level corrections (claude, 27 Dec 2026)

Inputs: deliverables/chatgpt/2026-12-25-collatz-research-queue/REVIEW.md (R1, R3), orbit-counterexamples note, orbit-window-excess note.

1. Population law (R3). `b11_check.py` (exact Fractions, own solver) gives, for the equal-weight chain A=x/2, B=(3x+1)/2 on Z/3^a: |B(Z/3^a)| = 1, 3, 9 for a=1,2,3 (B not injective); the stationary law is unique, nonuniform, zero on multiples of 3; pi_1=(0,1/3,2/3). TV of the x=1 cycle against pi_a: 1/6, 13/21, 11107/12483 (against uniform: 1/3, 7/9, 25/27). This agrees with R3 and with review-b4. The orbit-counterexamples note already carries the 26 Dec correction; its TV-vs-uniform figures remain tests against uniform only.
2. E(37). Premise: the reported exhaustive bound M_37=84 (single-author C program, reductions are unformalised hand proofs) and the two n=37 witnesses (x=75128138247, 133561134663, excess 84, rechecked by big-int script). Then E(37)=84 conditional on that bound; the earlier bracket [83,84] in orbit-window-excess/note.md is superseded by this conditional equality. E(36) stays in [83.5,84]: not decided. E(38)>=83.5; E(39) per the n=39 completion entry is conditional on the same reductions.
3. Chapter sections 5.10-6 wording: not inspected here (geometry is not touched by this run). Any statement there that B is a bijection, that the stationary law is uniform, or that TV is measured against pi while computed against uniform needs the corrections in 1.
Status: computed; not independently verified; no population-to-orbit inference claimed.
