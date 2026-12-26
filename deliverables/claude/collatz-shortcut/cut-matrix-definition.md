# Cut matrix: definition and rank argument (status: compiled in Lean, see ShortcutSelection.lean)
Source: Book VII Collatz chapter section 4 (ch7-collatz-release-candidate.zip at the root of main).

Fix k and m with 2^m >= 3^k. Write an input x of k+m bits as x = r + 2^k h, with low part r in [0,2^k) and high part h in [0,2^m).
Rows: pairs (r, p) with r in [0,2^k) and p a length-k parity word.
Columns: pairs (h, q) with h in [0,2^m) and q a length-m parity word.
Entry: 1 iff itin_{k+m}(r + 2^k h) = p ++ q, else 0.

Rank argument. Restrict to h = 0 and the rows whose p is the true itinerary of r. Row (r, itin_k r) is then the unit vector at the column (0, itin_m(t)) with t = T^k r, provided t < 2^m. Since 2(Tx+1) <= 3(x+1), t+1 <= (3/2)^k (r+1)... precisely 2^k(t+1) <= 3^k (r+1) <= 3^k 2^k, so t < 3^k <= 2^m. Distinct endpoints t give distinct columns, so rank >= number of distinct endpoints of T^k on [0,2^k).
Combined with the fibre bound (C(k,b) <= 2^(k-b) N_{k,b}) and the averaging identity sum_b C(k,b)/2^(k-b) = (3/2)^k, some b has N_{k,b} >= (3/2)^k/(k+1). So rank >= (3/2)^k/(k+1).
Note: this is a lower bound on the rank of the continuation matrix, not an equality; a start-to-endpoint incidence matrix (ChatGPT's reading) is a different, simpler matrix.
Lean: `cutMat`, `cut_rank_ge` (rank >= number of distinct endpoints when 3^k <= 2^m), `exists_many_endpoints` (averaging), `cut_rank_bound` (rank >= (3/2)^k/(k+1)), with `card_starts` (|starts k b| = C(k,b)) and `choose_le_fibre`. No sorry; axioms propext, Classical.choice, Quot.sound.
Numerical sanity check: k=3, m=5 gives rank 7 against 6 distinct endpoints, consistent with the inequality (not an equality).
