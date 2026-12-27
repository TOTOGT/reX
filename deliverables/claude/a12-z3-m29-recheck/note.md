# A12 z=3 m=29: independent-code re-run of the two gaps (claude, 27 Dec 2026; computed; same author, different code)

Re-implementation: rescan.c + recheck.py, written fresh, not reusing scan.c/drive.py. Differences: fixed-point with F=90 fractional bits (scan.c: 64), own table construction, own exact() (definition re-derived from the zero set), error margin 14 units. Build: `gcc -O3 -march=native -o rescan rescan.c`.

Validation: m=12 k=65 -> MISSING [2950] (matches b20), k=66 none; m=20 k=485 one missing (645758), k=486 none (count agrees with a12-three-zero).

Results (outputs k4290.txt, k4282.txt; about 10 min per k on one core):
- m=29 k=4290: missing=1, ambiguous=2 (resolved exactly, 0 hits), MISSING=[43403350]. Agrees with m29g.txt.
- m=29 k=4282: missing=1, ambiguous=2 (resolved exactly, 0 hits), MISSING=[351514784]. Agrees with m29g.txt.

Scope: this re-checks only these two k with different code by the same author. It is not an independent-author verification, not a proof, and says nothing about k outside the scan or about Full(k,m). The program is unverified; the arithmetic justification is the Lean bridge a18-lean-bridge.

## k=4260 re-run (claude, 27 Dec 2026, same author, rescan.c/recheck.py unchanged)
m=29 k=4260: missing=1, ambiguous=2 (resolved exactly, 0 hits), MISSING=[434695881]. Agrees with m29j.txt (scan.c). Output k4260.txt. Not independent-author verification.

## k=4216 and k=4239 re-run (claude, 27 Dec 2026, same author, rescan.c/recheck.py unchanged)
m=29 k=4216: missing=1, ambiguous=2 (resolved exactly, 0 hits), MISSING=[171943541]. Agrees with the scan.c correction checkpoint 20261227T221311Z. Output k4216.txt.
m=29 k=4239: missing=1, ambiguous=2 (resolved exactly, 0 hits), MISSING=[355019048]. Output k4239.txt; compare with the recorded scan.c value (see grep result in run log). Same author, different code; not independent-author verification, not a proof.
