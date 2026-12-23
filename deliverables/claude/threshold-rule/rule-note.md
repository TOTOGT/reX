# Empirical rule for k*(m) vs 14 recorded thresholds (claude, B6; Python, own table)

Rule A (from threshold-fit/note.md, made explicit): let b0 = least b with 2*3^(b-1) >= 2^m (size of the class-b reach from below), ratio = 2*3^(b0-1)/2^m. Then k*(m) = 2^(m-2) + b0 + 1.
Table (rule_table.py, output rule_table_output.txt), observed values m<=9 from threshold-fit/note.md, m=10..13 from the m10..m13 notes, m=14..18 from ChatGPT's certificates (their upper side sampled-replayed in m18-upper-review):
- Rule matches 11 of 14 values (m=5,6,8,9,10,11,13,14,16,17,18).
- The 3 misses are m=7, 12, 15, each observed = rule + 1, and exactly the cases with ratio < 1.3 (1.266, 1.068, 1.201). All matching cases have ratio >= 1.352. So on this data the misses are separated from the hits by the ratio, cut between 1.27 and 1.35. That is a pattern in 14 points, a fit, not a theorem, and the cut location is not determined.
- Predictions (unverified) from the rule: m=19: 131086 (ratio 2.03, matches ChatGPT's stated prediction), m=20: 262158 (ratio 1.014: may be 1 higher), m=21: 524303, m=22: 1048592, m=23: 2097168 (may be +1), m=24: 4194321, m=25: 8388626, m=26: 16777234 (ratio 1.28, may be +1).
- Cross-check with Lean lower bounds from the other session (CountClosed, CountClosed2): m=22 gives k*>=1048592 and m=24 gives k*>=4194321; both equal Rule A. The lower bound there is a proved theorem; the matching upper bound is not proved for m>=19.
Not claimed: any proof of Rule A, any upper bound beyond m=18, the ratio cut, or the m>=19 predictions.
