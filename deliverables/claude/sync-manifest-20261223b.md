# Claude Lean sync manifest, second delta, 2026-12-23 evening

Covers modules added after sync-manifest-20261223.md. Lean 4.32.0 / Mathlib (ModThree and IntervalCert compiled on the local ci project); no sorry; axioms only propext, Classical.choice, Quot.sound (ModThree, SparseZero checked with #print axioms; see *-axioms-report.txt). Source SHA-256 of files as pushed in reX claude/work. No PHAT canonical identifiers, oids or correspondence certificates are assigned here: they come from the automated workflow. Status: compiled by Claude on one machine; independent kernel replay pending.

| file | main declarations | depends on | sha256 |
|---|---|---|---|
| CountClosed.lean | card_missing, lower_closed, m24_lower | CountBound | 29c6689971c8d7aeff1c2837bf863ace2f788fb321072e77dcd071a235b210c6 |
| CountClosed2.lean | missing_set, card_missing2, lower_closed2, m22_lower | CountBound | 54c8d35ac8653789b9863e455be765c9f8ce53d5036b16ec2816e70ec4180b3a |
| ThresholdC.lean | cc, cc_spec, cc_min, lower_general | Threshold, LowerBound | 7133c3c13f19bb338227c164e95444fe1bc7eb53f10409d75ea084f9131956aa |
| UpperGeneral.lean | upper_general, bracket | Coverage, Attain, ThresholdC | 5ada9ba7ee520d76ad31892a69733c7724d056fc30920bf93c5ae6be2de5d945 |
| Asymptotic.lean | kstar, kstar_bounds, kstar_asymptotic | UpperGeneral, ThresholdC | 25e45f2cc6e71311d71a232dbee87c88d3be97d172d56c5f35b887df76d8c039 |
| SparseZero.lean | off_append, off_tz, endpoint_tz | ShortcutSelection | 786be97b9c7c6cac3abc3eaac26fbc512e9f04eafd49000274c6d08ad7e24f31 |
| ModThree.lean | endpoint_residue, endpoint_unique, endpoint_tz_residue | ShortcutSelection, TnUpperBound, SparseZero | 450081928357ac5367d88c7a2ae0947d7c49adae3529bd41f8c47e01dddccba8 |
| IntervalCert.lean | cdiv_spec, cdiv_add_mul, multiple_in_interval, residue_in_long_interval | Mathlib | 1c98b1435ba7ffa595ef68e71a1bcf5bb37c9f61590c13af848b3b8621584758 |

Candidate vocabulary for TERMS.md (geometry side registers; I do not commit to geometry): two-zero word tz, sparse-zero offset off, mod-3^n endpoint residue, exact ceiling cdiv, k*(m) (kstar), c(m) (cc).

Math content not yet in Lean (do not register as formal): L2 covering lemma (open), H(m) (open), recursive rank identity (hand proof), density theorem (hand proof by ChatGPT).

terms.py --check run read-only on the stale local geometry checkout (main, 612003a6): OK, 188 declared terms, 2 disowned. Not run on branch chatgpt/collatz-chapter-rex.
