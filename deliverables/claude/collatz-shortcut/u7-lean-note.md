# U7 in Lean: every key occurs (compiled)

Files: TwoPrimRoot.lean, U7Keys.lean (import ShortcutSelection). Compiled with Lean 4.38.0-rc2 + current Mathlib master cache; no sorry; axioms propext, Classical.choice, Quot.sound.

Theorem U7Keys.key_occurs: if 2^(m+1) <= 3^b then for every integer t there are k and r in [0,2^k) with exactly b odd steps among the first k (odd (itin k r) = b) and Tn k r = t mod 2^m. Corollary key_occurs_mod: any (b0 mod o, t mod 2^m), o >= 1. Hence every key occurs and k*(m) is finite (a key at level k stays a key at level k+1 by r -> 2r, not formalized here).

The proof differs from u7-finiteness-note.md (no 2-adic windows). Itinerary 1^b 0^n, k = b+n. The endpoint e_n obeys e_0 = 3^b - 1, e_{n+1} = e_n/2 (e_n even; same r) or (e_n + 3^b)/2 (e_n odd; r -> r + 2^k, which adds 3^b to the endpoint by Tn_add_pow). By induction 0 <= e_n < 3^b and 3^b | 2^n e_n + 1 (stepP). Choose e* in [0,2^(m+1)) with e* = t mod 2^m and 3 not dividing e* (t mod 2^m or that plus 2^m). TwoPrimRoot.exists_pow (2 is a primitive root mod 3^(j+1): orderOf = 2*3^j via orderOf_eq_of_pow_and_pow_div_prime, 4^(3^i) = 1 + 3^(i+1)u with u = 1 mod 3, then subgroup of full order) gives n with 3^b | 2^n e* + 1; then 3^b | e_n - e*, both in [0,3^b), so e_n = e*.

Not claimed: any bound on k (the construction gives the same doubly exponential bound as the hand note); anything about the true size of k*(m); the nesting of levels.
