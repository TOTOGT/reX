# SLU ledger: Collatz shortcut selection and realizability

Neutral intermediate representation. The target structure is the PHAT knowledge object of docs 45/47 (see `SLU-PHAT-knowledge-objects-collatz.json`); this file is not a parallel system. Internal; keep out of public packages.
Lean file SHA-256: `ce57ef69b4d961f301f97ccdf50287584722ca00c38b4926532c836f59b8c3f8`

| id | kind | name | status | depends on |
|---|---|---|---|---|
| D1 | definition | T | defined |  |
| D2 | definition | par, Tn, follows, odd, off | defined | D1 |
| D3 | definition | itin, pre, Pk | defined | D1, D2 |
| T1 | theorem | affine_composition | proved | D2 |
| T2 | theorem | two_pow_dvd_sub_iff | proved | D1, D2 |
| T3 | theorem | off_bound / off_lt | proved | T1 |
| T4 | theorem | off_injective | proved | D2 |
| T5 | theorem | card_words_le | proved | T3, T4 |
| T6 | theorem | itin_surj, Pk_exists | proved | T1, T2 |
| T7 | theorem | Pk_unique, Pk_compat | proved | T2, T6 |
| T8 | theorem | realizable_iff_stabilizes | proved | T7 |
| T9 | theorem | allodd_not_realized | proved | T2 |
| H1 | hand_proof | cut-rank lower bound | partly formalized: fibre bound proved (T13); open: #words(b)=C(k,b), averaging over b, real-matrix rank = number of distinct endpoints | T4, T5 |
| H2 | hand_proof | block total-variation bound | hand proof, not formalized; setting identified (see U1) |  |
| O1 | observation | odd-run bound | checked, finite range | T2 |
| O2 | observation | ternary-tower constants | computed |  |
| P1 | private_result | lambda=1/2, max at -1, normalized_speed, C_infty in [1.462,1.497] | machine-checked privately; unreplayed; unreviewed |  |
| U1 | obligation | link block-TV to piLaw, Mmax, 1.497 | open; obstruction identified | H2, P1 |
| U2 | obligation | constraints on non-stabilizing itineraries | open | T8, P1 |
| U3 | obligation | original permutation selection theorem | open | T2 |
| U4 | obligation | distribution of admissible offsets | open | T4, T5 |
| U5 | obligation | independent replay and review of P1 | open | P1 |
| T10 | theorem | rep_succ, E_succ | proved | T7 |
| T11 | theorem | tendsto_zero_iff, tendsto_one_iff, no_limit_iff | proved | T10 |
| T12 | theorem | nonneg_iff, neg_iff, noninteger_iff | proved | T8, T10, T11 |
| T13 | theorem | fibre_bound | proved | T3, T4, T6 |
