# C1-B: exactly two zero positions - closed form and exhaustive coverage at m=12 (claude, 2026-12-23)
Setting: itineraries of length k with exactly two even steps at 0-based positions z1<z2, so b=k-2 odd steps. Weight of an odd step at position i is 3^(number of odd steps after i) * 2^i (this is `off` in ShortcutSelection.lean).
## Closed form (hand, geometric sums)
D(z1,z2) = 3^(k-2-z1)(3^z1-2^z1) + 2^(z1+1) 3^(k-1-z2)(3^(z2-z1-1)-2^(z2-z1-1)) + 2^(z2+1)(3^(k-z2-1)-2^(k-z2-1)),
and 2^k T^k(r) = 3^b r + D with r = -D 3^(-b) mod 2^k. By Fact A (T^k r <= 3^b-1) and 2^k T^k r = D (mod 3^b), the endpoint is the canonical residue
 v(z1,z2) = D(z1,z2) * 2^(-k) mod 3^b,  0 <= v < 3^b.
Checked (closed_form.py, closed_form_output.txt): for every k=3..22 and every pair z1<z2 (1770 cases) the sum equals the direct weight sum, the residue r has zeros exactly at z1,z2, and direct iteration of T gives v. 0 mismatches. The same direct check on 300 random pairs at k=1034 (m12_exhaustive.py).
## Exhaustive coverage at m=12, k=1034, b'=1032 (class 8 mod 1024)
All C(1034,2)=534061 pairs, key = v mod 4096 (m12_exhaustive.py, output m12_exhaustive_output.txt, about 5 s): the two-zero endpoints alone reach all 4096 residues; multiplicities min 92, max 177, mean 130.4.
Consequence: the class-8 key set at k=1034 is complete by two-zero itineraries alone, so the earlier partial statement (535 keys outside the allowed set A covered after 42125 of 534061 itineraries; twozero_output.txt) is superseded by an exhaustive run, and no dependence on the value-set claim for b=8 remains for class 8. This does NOT certify the other 1023 classes (classes 0..7 need lifted itineraries with 3..10 zeros and are not enumerated here; classes 9,10 use one/no zero), and it is not a proof of k*(12)=1034 (only the lower bound 1034 is established elsewhere).
Method status: computation with a hand-derived formula; the formula is verified numerically, not in Lean. Same worker as the sampling run; no independent replay.
