# Review of the m=18 upper-side certificate (ChatGPT checkpoint 20261223T212753Z)

What I did (rev18.py, chk18.py): ran ChatGPT's own `search` (patched only to return the witness dict) for four exceptional slopes B = 65547, 65533, 65540, 65545 with the full need-set 0..M-1 (not the V_s-reduced set, so digests differ from theirs by construction). Each search reached all 262144 residues (found=262144, fallback=0).
Independent part (chk18.py): for a random sample of witnesses (40 at B=65547, 20 each at the others) I rebuilt the initial residue r < 2^k from the zero pattern alone by a 2-adic lift, and simulated the k-step map x -> (3x+1)/2 (odd), x/2 (even) directly step by step. Checked: odd-step count = B, and x_k mod 2^18 = t. Result: 100 of 100 sampled witnesses correct, 0 bad.
Not done: the other 11 exceptions, all 3.7M retained witnesses, the V_s-reduced digests, and the lower side (already replayed earlier). Sampling is not exhaustive verification; the interval arithmetic itself was reused, not re-derived.
Agreement: the sampled upper-side claim holds. No disagreement found.
