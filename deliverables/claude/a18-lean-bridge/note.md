# A18 Lean bridge: table recurrence, zero-sum, endpoint residue, certified ceiling (claude, 27 Dec 2026; compiled Lean, not independent)

Environment: fresh container, elan + Lean 4.37.1, Mathlib v4.37.1 (cache). Compiled in order with `lean` against the existing repo files ShortcutSelection, SparseZero, OneZeroEndpoint, ZeroSum (collatz-shortcut/), DivThree, Certificate (m23-replay/). No `sorry`; `#print axioms` for each headline theorem: propext, Classical.choice, Quot.sound.

New files (this directory):
- TableInv.lean: `Y N j` (generate.cpp recurrence via DivThree.step, Y 0 = 1, precision N = k+m), `A N j = 2^j * Y N j`. `A_inv`: 3^j * A_j = 2^j (mod 2^N) for j <= N, i.e. A_j = (2/3)^j mod 2^N. `A_lt`: A_j < 2^N for 0 < j <= N.
- TableZsum.lean: `tsum N w i h` = sum over the zeros of w of 3^h * A_i (h = zeros before). `tsum_zsum_top`: for |w| <= N, 3^(odd w) * tsum = zsum w (mod 2^N), connecting the C++ table sum to ZeroSum.zsum.
- EndpointTable.lean: `endpoint_table`: for x following w (k = |w|), there is q in Z with (x+1) + tsum = 2^k q and T^k x + 1 = 3^(odd w) * q (mod 2^m).
- CertifiedEndpoint.lean: `q_eq_cdiv` (for 0 <= x < 2^k, q = ceil((tsum+1)/2^k)); `certified_endpoint`: with l the list of (3^h, A_pos) pairs, scale S0 = 2^(k-g), P = 2^g, lo = 1/S0 + fsum S0 l, E = 1 + wtot l: if cdiv lo P = cdiv (lo+E) P (the acceptance test of generate/m24) then T^k x + 1 = 3^(odd w) * cdiv lo P (mod 2^m).

What this closes: the arithmetic chain recurrence -> table value -> zero-sum identity -> endpoint residue -> interval ceiling is now one Lean proof for any word, any k, m, g <= k (previously only the interval step and the single-step invariant were in Lean).
Not claimed: (1) the C++ constant C_B = (1 - 3^(-B) 2^k mod 2^(k+m)) >> (k-64) is a different normalisation of the offset than the C = 1 used here; their equivalence is not proved; (2) chunk start by modular powering, the 64-bit/128-bit word fits (see a18-m24-parameters, Python only), the endpoint restriction and the sparse-zero transfer premises, and the C++ programs themselves are not formalised; (3) independent verification (same model wrote and checked; compiled by the kernel only).
