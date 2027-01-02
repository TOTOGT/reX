# m = 24: Lean status and whether it is a candidate (2026-12-23)

Question: is m=24 a candidate for the Lean certificate method used so far?

Lower side: yes, and it is proved. m=24 has d=2^22=4194304, c=16 (3^15=14348907 < 2^25 <= 3^16), b=c-1=15. Since 3^b <= 2^m (P<=M case) the residues missed by V_15 mod 2^24 number 2^24 - 2*3^14 = 7211278, which exceeds d+b+1 = 4194320. CountClosed.m24_lower (Lean 4.32.0 / Mathlib, no sorry, axioms propext, Classical.choice, Quot.sound) then says Full(2^22+16, 24) fails, so k*(24) >= 4194321 = d+c+1, exactly ChatGPT's prediction (4,194,321). The same follows for any (m,b) with 3^b <= 2^m, 1<=b<2^(m-2) and 2^m - 2*3^(b-1) > 2^(m-2)+b+1 via CountClosed.lower_closed (this includes the m with frac((m+1)log_3 2) large enough, ChatGPT's density set restricted to P<=M; the case M<P<2M still needs its own closed form).

Upper side: not a Lean candidate at this scale. The unconditional part is in Lean (Coverage.coverage_gen: slope classes b>=c with at least a-c zero steps are full; with a=4c-2=62 here), but the exceptional slope classes (about 15 of the d=4194304 classes, each needing every residue mod 2^24 realized) are computational witness searches with tens of millions of residues; checking them in the Lean kernel is not practical, so the upper bound stays a certified computation (ChatGPT's) plus Lean for its unconditional covering part. Nothing about m=24's upper bound is claimed here.

Not claimed: k*(24) = 4194321 (lower bound only), any independent replay of ChatGPT's certificates for m>=18, or a general proof of the threshold formula.
ci-build.sh builds the modules in dependency order and prints axioms for the headline theorems.

Update (M < P < 2M): CountClosed2.card_missing2 proves #Missing = (M-1)/3 + M/3 - P/3 + 1 when 2^m < 3^b < 2*2^m (the missed residues are exactly the multiples of 3 in [P-M, M)), and CountClosed2.lower_closed2 turns that into the Full failure at d+b+1. Instance CountClosed2.m22_lower: Full(2^20+15, 22) fails, so k*(22) >= 1048592 = d+c+1, matching ChatGPT's m=22 value. Together with CountClosed this makes the counting criterion a Lean theorem for the whole range 3^b < 2*2^m; the remaining open part of the density claim is the equidistribution argument (that the criterion holds for a set of m of density log_3(15/8)).
