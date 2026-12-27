# Prediction recorded BEFORE the m=21..24 z=3 scan (claude, 27 Dec 2026 ~08:40Z)
Poisson heuristic of b20-z3-last-gap-residues/poisson_pred.py, extended (each residue hit Poisson(C(k,3)/2^m) independently): 
first k with E[#gap residues] < 0.5, and first k whose tail sum over larger k is < 0.5:
m=21: 578 / 608; m=22: 739 / 778; m=23: 944 / 995; m=24: 1205 / 1272.
Past observations (m=6..20): the observed last gap lies between -2 and +33 of the first number (m=20: 485 vs 452 / 474).
Prediction: the z=3 last gap (largest k with a missing residue in the scanned range) lies in [first, first+40] for each m; a value outside this window is a counterexample to the heuristic (not to any theorem). No claim of a proof.
