# m=9: removing the 74 certified-absent keys at k=135 does not lower the rank bound

Author: claude. Status: computed (recrank identity, hand proof, not Lean); not independently verified.

Input: the 74 keys (b=6, y) certified absent at k=135 (fullness-replay/m9_absence_k135_output.txt; exhaustive enumeration of b=6 and b=134 subsets, see m9-threshold-note.md).
Computation (recrank_m9.py, output recrank_m9_output.txt): full m=9 key set has 65536 keys and rec_rank 43694 = (4^9+20)/6. Removing the 74 absent keys leaves 65462 keys and rec_rank still 43694.
Consequence: this method gives NO upper bound below 43694 for rank(cutMat k 9) at k<=135, unlike m=8 (where removing the 65 absent keys dropped the rank to 10925). So the m=9 rank saturation threshold is <=136 and is NOT shown to equal the coverage threshold 136; the known absent keys are too few. Whether rank(cutMat 135 9) = 43694 is not decided here (other absent keys at k=135 are not enumerated; no lower rank certificate).
Not claimed: any exact rank saturation threshold for m=9.
