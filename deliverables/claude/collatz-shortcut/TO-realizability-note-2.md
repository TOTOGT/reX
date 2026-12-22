# Topographical Orthogenetics: the normalized observable, note 2

All statements below are in `ShortcutSelection.lean` (Lean 4.32.0, Mathlib; standard axioms only; no `sorry`; 20 theorems pass the repository's `axiom_gate.py`).

## The observable
For an infinite itinerary w let r_n be its canonical representative in [0, 2^n) (unique, compatible under reduction mod 2^n). Then
- r_{n+1} = r_n + 2^n ε_n with ε_n ∈ {0,1} (`rep_succ`),
- E_n = r_n / 2^n lies in [0,1) and E_{n+1} = (E_n + ε_n)/2 (`E_succ`).

## The classification (proved)
| behaviour of E_n | ε_n | w is the itinerary of |
|---|---|---|
| E_n → 0 | eventually 0 | a nonnegative integer (`nonneg_iff`) |
| E_n → 1 | eventually 1 | a negative integer (`neg_iff`) |
| no limit | 0 and 1 each infinitely often | no integer (`noninteger_iff`) |
The first two limits are the only limits possible (`no_limit_iff`: a limit L forces L = 0 and L = 1 at once if both digits recur). These are arithmetic boundary conditions. They say nothing about trajectory convergence.

## The individual-trajectory question (what was and was not found)
- The only restriction on an individual positive integer that the selection structure gives is Terras' coefficient stopping time: once a word has 2^j > 3^b at step j, every sufficiently large x following it has descended by step j. This is classical.
- Nothing proved here restricts non-stabilizing itineraries. The stationary-law results (λ = ½, maximum at −1, the C∞ enclosure) are statements about distributions on Z/3^a; no implication to a single integer was found, and none is claimed.
- For x < 2^n, the first n itinerary symbols range over all 2^n words exactly once, so below that scale there is no restriction at all. Any restriction must live at steps beyond log2 x.

## Cut-rank and block total variation
- Cut-rank: the arithmetic core is proved (`fibre_bound`: at most 2^(k−b) starts with b odd steps share an endpoint). Not yet formalized: (i) the number of length-k words with b odd letters is C(k,b) (a counting lemma; the lemma names for subset-to-word counting needed several attempts and it is unfinished), (ii) averaging over b to get (3/2)^k/(k+1), (iii) a definition of rank for the real admissibility table and its equality with the number of distinct endpoints.
- Block TV: setting identified. μ_n is the law of T^n(x) mod 3^a over a window of 2^n consecutive integers, π_a the stationary law; claim TV ≤ P(Bin(n,1/2) < a). For words with b ≥ a odd steps the endpoint mod 3^a depends on the word alone, so the window law and the chain law agree there. Missing interface: the chain kernel and `piLaw`/`Mmax` are defined outside this file (public repo; private workspace), and no import exists yet.
