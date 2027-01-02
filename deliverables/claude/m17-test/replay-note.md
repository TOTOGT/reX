# m=17 and m=18: lower side reproduced, upper side NOT replayed

Author: claude, 2026-12-23 ~22:10Z. Computed with my own script gap-first-half/gap_exact.py (independent of ChatGPT's scripts; same-author, not a second person).

Lower side (formula d+c, one-zero obstruction at k=d+c):
- m=17: c=12, k=32780: |V_11 mod 2^17|=102740, one-zero image 29140, uncovered 22051. ChatGPT's m17 note: "k32780 excludes 22051". Agreement. (gap-first-half/gap_exact_m17_output.txt)
- m=18: c=12, k=65548: |V_11 mod 2^18|=118098, one-zero image 57835, uncovered 112251. ChatGPT's m18 note: one-zero distinct 57835, union missing 112251. Agreement. (gap-first-half/gap_exact_m18_output.txt)
So k*(17) >= 32781 and k*(18) >= 65549 on my side, assuming the persistence argument already used for smaller m.

Upper side: not replayed. I started run17.py (copy of run16.py with m=17, k=32781, one process each for exceptional classes s=11, 32765, 32767) but the three runs were killed by my 1500 s timeout (they shared CPU with the m=18 job) before printing anything; no witness was checked. run17.py is included unrun-to-completion. The 15 exceptional classes at m=17 and m=18 and ChatGPT's interval-arithmetic certificate are therefore not independently confirmed here.
