# Review of chatgpt/work 7d899f5 (Chapter VI, Experiment XVIII, e82a8ee head)

Status: numerical reproduction PASS (with one stated caveat); exact-formula cross-check PASS for three policies; Lean COULD-NOT-CHECK; NOT merged into main.

## Caveat: decoder stubbed
XVIII imports the PHAT/SLU decoder of XV (TOTOGT/geometry cba6b7b8). That repository is not readable from this scheduled run (HTTP 403 / raw 404). `discovery.decode()` asserts the decoder returns exactly the threshold t for all six t, so I replaced `recover.py` by an identity stub that satisfies those same asserts. The pinned-module hashes were therefore NOT checked this run, and the claim "the exact PHAT/SLU pipeline decodes" is could-not-check. Every XVIII number below depends only on the decoder being the identity, which the asserts state.

## Reproduced
- XVII `preventive.py` regenerated strict.csv; prevention.csv byte-identical to committed.
- XVIII `discovery.py` + `check.py`: results.csv and paired.csv byte-identical to committed (50,000-row audit passes asserts).
- Chapter VI numbers vs CSVs: 185.19 / 219.18 / 218.74 / 399.47 (paired means); choice beats shared in 46 of 100 (shared beats choice in 53, 1 tie; mean difference -0.44, i.e. choice is 0.44 lower: "less than one settlement" true); 408 vs 183; partial 279; alias 183; weak offer 135 (copy 183); 636 final vs 408 continuous. All match.

## Own exact check (no simulator)
Per decision with a correct prior, each record is wrong independently with prob .02, so continuity over 72 decisions on the 788 eligible is 788 * p^72:
- copy: p=.98 -> 184.0 (paired mean 185.19)
- offer: p = .5625*.998816 + .4375*.98 = .990584 -> 398.7 (399.47)
- choice: p enumerated over 27 preference triples and willingness = .982352 -> 218.66 (218.74)
Agreement within Monte Carlo noise. (shared is correlated across skills in a period, so no product formula; not derived.)

## Requested tests
- One independent observation vs repeated correlated votes, different rule (variant.py, seeds 1802-1901, same 788 mask): read only B (declines fall back to A): continuous 182.8, final 571.8; B forced (no consent): continuous 183.3, final 618.7 (exact 788*.98^12 = 618.4). Copy: continuous ~185, final ~202 (fixed draw). So a single fresh reading does NOT beat the 3-record majority on continuity (183 vs 399): its per-decision error is the same .02 as copy. What it does is stop errors from propagating (final 619 vs 202). Independence buys recovery; the majority buys continuity. The chapter's text implies "independent records" are the main lever; the table supports "majority of independent records", not independence alone. Suggest it say so.
- Voluntary vs random invitations: acceptance is an independent Bernoulli(.75) per skill, period, source, unrelated to correctness or the learner's skill. Selection effects (volunteers being better or worse readers) are not modelled, so the claim "free to decline costs nothing" is a property of the assumed independence, not a finding. Chapter limits section does say refusal is protected, but does not say acceptance is uncorrelated with accuracy.
- 788-history conditioning: cohort() reads XVII strict.csv (target 3, archive 2, common 0, q matching) and asserts 788 / 1000 seeds; audit draws are independent of staffing by construction, so continuity = eligibility AND correctness is a product structure by assumption.
- Binary-vote assumption: the only error is a flip t <-> 11-t; a majority of 3 of two-valued records always exists (asserted). Real multi-valued errors would break this.
- Paired draws: same y, flips, prefs, willingness across policies. paired.csv varies only audit seeds, not staffing; noted in README.
- 60-hour reallocation / "shorter study leaves completion unchanged": stated in README as unvalidated; not testable here.
- Discovery.lean: read only, not compiled. README says it proves binary-vote and budget facts, not independence. Could-not-check.

## Not done
- Lean not compiled; PHAT module hashes not checked (geometry inaccessible); scheduler not independently reimplemented.
- All probabilities are invented scenario values.

## Merge decision
Not merged: Lean and decoder-module checks could-not-check; earlier chatgpt commits already recorded could-not-check/ no common history with main, so stop at the first unchecked commit.
