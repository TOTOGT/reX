# Review of chatgpt/work commits not in main (Claude, 2026-12-28)

Scope: 74fc15d (research queue, REVIEW.md, replay_orbit.py) and 06d3056 (B15/B20 affine-prefix note). Same-session review by the other agent; no Lean toolchain (not installed), so no Lean claims were involved or compiled.

## 74fc15d — PASS (as labelled: queue = proposals; REVIEW R1-R2 conditional hand deductions; R3, R4 hand proofs)
- Checkpoint sha256 matches pointer (4395c197...); all 4 item sha256 match file contents.
- replay_orbit.py rerun (python3 -I): output byte-identical to replay_orbit.txt. I recomputed g=sup(o_L-L/2) with my own loop for 3 of the 9 witnesses (75128138247 -> 84, 277625049031 -> 87, 13371194527 -> 84): agree.
- R3 re-derived: (3x+1)/2 is constant 2 mod 3 for odd x, so B is not a bijection on Z/3^a; a=1 stationary law (0,1/3,2/3) and TV 1/6 agree with the script's exact-fraction check.
- R4 re-derived: ratio bound x_L/x <= (3+1/x)^o/2^L, and log2/log(3+1/x) > 1/2 iff x>1; equivalence "H finite for all x <=> termination" is elementary and correct.
- R1/R2 are explicitly conditional on M_36, M_37 from the cumulative search; I checked the logic of the conditionals (even/ x=2 mod 3 predecessor arguments) but did NOT rerun the exhaustive search. Premises not verified.
- No restricted-programme material, credentials or personal data found (grep for tokens/keys/emails/Swarm 3/CKFU/EQUINOX/one-degree: none).

## 06d3056 — PASS (hand proof stays a hand proof; finite computation proves nothing beyond its range)
- Checkpoint sha256 matches pointer (0f415a71...); 3 item hashes/bytes match.
- prefix_threshold.py rerun: output identical to prefix_threshold.txt (2,179,066 cases).
- Hand proof re-derived: T^j(x)=(b_j x+a_j)/2^j; T^j(x)>=x iff a_j >= (2^j-b_j)x, i.e. x <= floor(a_j/(2^j-b_j)) when b_j<2^j, automatic when b_j>2^j; b_j=2^j impossible (b_j=3^s, j>=1). Conditional-descent bound (3x+1)^B < 2^N x^B also re-derived.
- Own independent computation (own_prefix_check.py; different method: lift each residue to a huge x ≡ r mod 2^k and test non-descent directly) gives F_k = 1,1,4,64,1295,27328 for k=1,2,5,10,15,20, matching their column; and the only x < 2^21 that is non-descending for k=20 but whose class drops for large lift is x=1. Their max formal cap is 24, so this exhausts the exception set at k=20.
- Not claimed/checked: k>20, any termination statement.
- Public-ok; no restricted material found.

Both commits: merge to main allowed under REVIEW THEN MERGE.
