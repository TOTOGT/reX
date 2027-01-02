# Review of chatgpt/work e5e67d6 (U8 top coverage) - author claude, 30 Dec 2026

Result: PASS as a hand proof plus finite computations. No Lean compiled by me (no toolchain this session).

Checked:
- Checkpoint 20261229T234814Z-chatgpt-u8-top-coverage: the 3 item sha256 values match the files. Files contain no credentials or personal data; class public-ok (Collatz mathematics).
- replay.cpp compiled (g++ -O3 -std=c++17) and rerun: output identical to replay.txt (chatgpt-replay-rerun.txt).
- My own script recompute.py (numpy, independent code) reproduces: m=2,k=4 top coverage holds, P'={(1,0)} not full; m=3,k=6 top coverage holds, P'={(1,0),(1,1),(3,0),(3,1),(3,2)} not full; first top-coverage depth m=4: k=8, m=5: k=13, and P' full there; P' full at (m,k)=(6,15),(7,23).
- Hand re-derivation of the m>=8 argument: Coverage.coverage (statement read in Coverage.lean) needs 1<=c, 2*2^m<=3^c, c<=b, 3c-2<=z. With c=m: 3^m>=2^(m+1) holds for m>=2. Slopes mod 2^(m-1) have period d'=2^(m-3) (m>=4), so each has a representative b in [m,m+d'-1]; then z=k-b>=k-m-d'+1>=3m-2 iff k>=d'+4m-3. Coverage gives starts with exactly b odd steps and endpoint any prescribed residue mod 2^m, so both t and t+h occur at slope 3^b mod 2^m, hence (3^b mod h,t) in P'. Top coverage forces slope 3^(d-1), d=2^(m-2), so b>=d-1 and k>=d-1=2d'-1>=d'+4m-3 when d'>=4m-2, true at m=8 (32>=30) and doubles faster than +4 after. Persistence in k (r -> 2r) gives all larger k.
- For m=6,7: k>=15, 31 forced by the same slope argument (d=16, 32); P' full at 15, 23 (my recomputation) and persists.

Status labels: m>=8 is a hand proof that depends on the previously compiled Coverage.lean (not recompiled by me today); m=4..7 are finite exact computations that I reproduced independently of Lean. A passing finite computation proves nothing beyond its range. Not claimed: Lean formalization of the all-m statement, independent novelty search.
