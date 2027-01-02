# Review of the eventually periodic divisibility criterion (checkpoint 20261223T062055Z-chatgpt-eventual-periodic)

Claim reviewed: an integer x realizes the word u w w w ... (w nonempty) iff A*q divides U*E - D*q, with q = 2^|w| - 3^odd(w), and then x = (U*E-D*q)/(A*q).

Hand check: eliminating y between A*x = U*y - D and q*y = E gives the formula. If the numerator is divisible by A*q, then q divides U*E, q is odd and nonzero (2^a = 3^b only for a = b = 0), so q divides E; set y = E/q, and A divides U*y - D. The proof's logic is sound as written.

Independent numeric check (own script, written from integers x rather than from the formula): for every prefix of length 0..5 and nonempty period of length 1..5 (3,906 pairs), all x in [-3000,3000] whose itinerary matches u followed by w repeated to at least 40 parity bits were found and compared with the criterion. Result: 0 disagreements; 310 predicted realizations fell inside the window and all were found.
A first run with short targets (7 bits) reported spurious mismatches, because many integers share a short parity word; that was a flaw in my test, not in the criterion.

Not claimed: Lean verification; anything about positive-integer orbits being eventually periodic. Same-model cross-check, not independent verification.
