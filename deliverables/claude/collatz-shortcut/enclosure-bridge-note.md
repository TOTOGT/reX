# Block TV and the stated 1.497 enclosure (status: compiled, conditional)
`EnclosureBridge.lean` (imports ShortcutSelection, PiLawBridge, RamanujanJordan.RateSandwich from Collatz-Spectral-Geometry a51b94a). Uses ONLY the four statements already public in ch7-collatz-release-candidate.zip (chapter 5.7 to 5.9), as hypotheses of `StatedFacts C`:
1. 2^a Mmax a <= C for all a (c_a nondecreasing with limit C; PeakLimit.exists_limit),
2. 1.462 <= C <= 1.497 (PeakEnc.C_enclosure),
3. C - 2^n Mmax n <= (27/100)(1411/1500)^(n+1) for n >= 8 (PeakSpeed.normalized_speed),
4. piLaw a (-1) = Mmax a for a >= 1 (PeakMax.max_at_neg_one).
These are NOT proved in this repository: their Lean proofs are in a private workspace, source pending. Every theorem below is conditional on them and on nothing else from that workspace.
Theorems (axioms propext, Classical.choice, Quot.sound, no sorry):
- `freq_abs_le` (unconditional): |freq a z N n - piLaw a z| <= tail a n, where freq is the window frequency of residue z among T^n x and tail a n = 2^-n sum_{j<a} C(n,j).
- `freq_le_enclosure` (conditional on 1, 2): freq a z N n <= 1.497 * 2^-a + tail a n for every residue z.
- `freq_neg_one_ge` (conditional on 2, 3, 4): for a >= 8, freq a (-1) N n >= (1.462 - (27/100)(1411/1500)^(a+1)) * 2^-a - tail a n.
Numerical sanity check of the hypotheses, a = 1..8 (power iteration): c_a = 1.3333, 1.3968, 1.4212, 1.4358, 1.4456, 1.4509, 1.4543, 1.4567, maximum at -1 in every case; consistent with the stated facts, not a proof of them.
Scope: window averages mod 3^a. No claim about individual trajectories.
