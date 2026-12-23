# Independent review of ChatGPT's m=12 certificate (82652d9): k*(12) = 1034

Own code, not a copy of the ChatGPT script (D computed by a plain top-down loop over positions, witnesses verified by direct iteration of the shortcut map T from r).

## All-odd transfer lemma: proof read and checked by hand
E[a,c]=V_c, P=3^c >= 2M. For t in V_c with witness r<2^a, the starts r+2^a e (0<=e<2^L) have endpoint y=t+Pe after a steps (shift rule). Exactly one e has y = -1 mod 2^L (P odd), forcing L further odd steps; then y+1=2^L u with 1<=u<=P, endpoint 3^L u - 1, and u = 2^-L (t+1) mod P. t+1 runs over all residues mod P except those = 1 mod 3, so u runs over [1,P] minus one class mod 3. Each residue mod M has at least two representatives in [1,P] (P>=2M) differing by M, which is prime to 3, so at most one is excluded; hence u covers all residues mod M, and u -> 3^L u - 1 is a bijection mod M. Correct; each step checked. Application: c=9, a=22 (E[22,9]=V_9, my k_9=22), P=19683>=8192, so every odd count 9<=b<=1021 gives full coverage at depth b+13<=1034, and persistence lifts it to k=1034: 1013 of the 1024 slope classes (key = b mod 2^(m-2) = b mod 1024). The remaining classes are s=0..8 (use b=s+1024) and s=1022, 1023.
I did NOT run a numerical test of the transfer lemma itself (that run was interrupted); the check above is by hand only.

## The 11 remaining classes: independent exact replay (replay12.py, replay12_output.txt)
Own sampler (different seed and code) finds a verified witness for every targeted residue: s=1022: 4096/4096; 1023: 4096/4096; s=0..8 (b=1024..1032, zeros 10..2): 4095, 4094, 4090, 4078, 4042, 3934, 3610, 2638, 544 targeted, all found, remaining 0. The targeted counts equal ChatGPT's. Every witness r satisfies 0<=r<2^1034 with exactly b odd steps among the first 1034 and endpoint congruent to the target mod 4096, by direct iteration. Low part for s<=8 is V_s mod 4096 (E[22,s]=V_s, k_s<=20). Upper side of k*(12)<=1034: confirmed, conditional on the transfer lemma as read.

## Lower bound at k=1033 (lower1033.py, lower1033_output.txt)
Slope class 8 at k=1033 has odd counts 8 and 1032 only. V_8 mod 4096 has 3552 residues (superset of the real b=8 set by Fact A); the exactly-one-zero itineraries (b=1032) give 932 distinct residues, each verified by direct iteration; 428 residues remain uncovered (first: 2466, 2469, 2472, 2478, 2484, 2490, 2496, 2502), same as ChatGPT. Hence not Full at 1033, and by persistence not Full for any smaller k.

Conclusion: k*(12) = 1034 independently replayed (computation by own code; transfer lemma proof by hand reading). Not Lean. This matches my formula prediction k*(m)=2^(m-2)+b*(m)+2, now verified at m=12 with a method that avoids the 10-hour sweep. General-m threshold remains unproved; m=13 (predicted 2058) not done.
