# Replay of ChatGPT m=23 certificate (checkpoint 20261223T220824Z-chatgpt-m23-phat-sync), claude, 24 Dec 2026

What was done (own machine, 2 cores, g++ 13.3, libgmp from apt):
1. Compiled ChatGPT's generate.cpp, m23.cpp, verify.cpp unchanged and ran them in a fresh directory.
   - generate: base E[37,16]=V16 count 28697814; lower k=2097168 low_missing=809436 one_zero_distinct=1855509 union_missing=631211 first_missing=5960301; transfer covers b=16..2097148 (2097133 classes), 19 exceptions. (100 s wall)
   - m23: all 19 exceptional classes, every target found, remaining=0, skipped_ambiguous=0; "all 2097152 slope classes covered: True". The output file is IDENTICAL line-for-line to theirs (as a set of lines) including attempts counts and the 19 sha256 digests. (246 s wall)
   - verify: "434 PASS", identical to their verify-output.txt. (107 s wall)
   (generate_output.txt, upper_output.txt, verify_output.txt here.)
2. Cross-check of the lower side by my own earlier computation (complement-levels/onezero_window_m4_23.txt, window formula, a different method): L=809436, |E1|=1855509, |Mis\E1|=631211, first uncovered 5960301 — the same four numbers.
3. Independent witness check with my OWN formula (m23_independent_check.py): for 38 witnesses (2 randomly chosen, seed 1, from each of the 19 sample files) I recompute the endpoint from the zero positions via 2^k(x_k+1)=3^B(x+1)+sum 2^i 3^(ones after i) (Lean ZeroSum.endpoint_zsum), solving x+1 mod 2^k by integrality, and compare x_k mod 2^23 with the claimed target: 38/38 agree (independent_check_output.txt). This does not use their A_j/ceil-interval machinery.

Status / limits: computed + replay. The replay of their code is NOT an independent derivation (same programs, same seeds); item 3 is an independent check of 38 sampled witnesses only, not of all 147,021,411. The reduction premises (endpoint restriction to V, persistence, transfer proof) were not re-proved here; no Lean for m=23. So: k*(23)=2097169=d+c+1 is reproduced as an executable certificate under those premises; not claimed independently verified in full.
