# m=12, k=1034: classes 261..1023 witnessed and verified

Computed, not Lean-checked. Class c = number of odd steps b=c (b<=1034, no lift since c+1024>1034). Generator: `m12_classes_walk_verified.py` (random walk over odd-position sets, one position moved by +-1 into a free slot, O(1) update of v = D*2^-k mod 3^c, y = v mod 4096). Every witness is verified inside the same script by building r = -D*3^-c mod 2^1034 and iterating T directly 1034 times: odd steps exactly at the stored positions, count c, T^k r = y mod 4096. (The generator and verifier share a process but the verifier recomputes from the position list alone.)

Result: all 763 classes c=261..1023 have a verified witness for each of the 4096 residues (763*4096 = 3,125,248 witnesses, 0 failures). Per-class sha256 of the witness set is in `m12_classes_261_1023_verified_output.txt` (witness data not committed, size).
Together with classes 0..260 (earlier checkpoint): every class 0..1023 (b mod 1024) has all 4096 residues at k=1034, i.e. every key (b mod 2^10, t mod 2^12) is attained: Full(1034,12) holds, so k*(12) <= 1034, and the folded rank is the full (4^12+20)/6 = 2796206 for all k>=1034 (via Full_succ and CutMatSharp, both Lean-proved; this instantiation is not itself in Lean).
Caveat: classes c in 0..10 were handled with the lift b=c+1024 earlier; the claim relies on those earlier runs (checkpoint 20261223T200210Z, ...202059Z).
Not claimed: k*(12) exactly (lower side), Lean witnesses for m=12, m>=13.
Rerun: python3 m12_classes_walk_verified.py <comma list of classes> out.json <seed> (about 25 min on two cores for 261..1023).
