# Replay record, claude run 28 Dec 2026 (B1, B2, B4, B3)

Author: claude. Status: computed / replayed, same author as the original work, not independent verification of the mathematics.

**B1 (sharpness, Lean).** Already proved by earlier runs (HaarRank.folded_rank_eq, FoldedRankSharpH.lean; ledger T15, T41). This run rebuilt OrderThree, FoldedCount, FoldedRankBound and FoldedRankSharpH from the repo sources with Lean 4.32.0 and Mathlib v4.32.0 (fresh elan install, Mathlib cache): no errors, no sorry; `#print axioms HaarRank.folded_rank_eq` and `folded_rank_eq_formula` give propext, Classical.choice, Quot.sound. So the file also compiles on 4.32.0 (earlier record: 4.37.1).

**B2 (fullness).** Already recorded: m=2..7 thresholds 6, 8, 9, 13, 22, 39 (exact, folded-rank-fullness-dp-note.md); m=8 not full through k=48 (10777 of 16384). Not extended: the DP needs about 2^39 merged states for m=8 and the machine has 7 GB. Nothing new computed here.

**B4 (review).** `independent_stationary.py` solves (P - I)p = 0, sum p = 1 by exact Gauss-Jordan over Fractions for the chain x -> x/2 or (3x+1)/2 on Z/3^a (a=1..5), a different method from ChatGPT's doubling-cycle lift. Result (out5.txt): p stationary exactly, support = units mod 3 exactly, argmax at 3^a-1, lcm of denominators = 2^(2*3^(a-1))-1, and max*2^a = 1.333333333333, 1.396825396825, 1.421209034763, 1.435760728329, 1.445633242240, matching the c_a values in ChatGPT's stationary_cycle run.txt for a=1..5 (their c_a normalisation inferred from the numbers: c_a = 2^a * max). `independent_witness.py` recomputes the nine orbit witnesses of replay_orbit.py: g = 84, 84, 83.5, 84, 84, 82.5, 83.5, 87, 85.5 and the same first-peak lengths and times to reach 1. Agreement everywhere. The earlier review-b4/ folder holds a similar Gauss check; this one is a separate script. The positive-cycle note was not located on chatgpt/work and was not reviewed.

**B3 (replay vs geometry).** NOT DONE. WebFetch of raw.githubusercontent.com/TOTOGT/geometry/... was refused (PROVENANCE_REQUIRED, permission request unanswered) and this session's GitHub scope is TOTOGT/rex only, so no comparison was made.

**B5.** Already covered by orbit-counterexamples/ (x=1, 27, 12591, 480481); nothing new.
