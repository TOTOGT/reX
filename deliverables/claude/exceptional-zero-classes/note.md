# Exceptional slope classes at k = d+c+1 depend only on the zero count z

Observation (exact, from definitions): a start s < 2^k whose itinerary of length k has b odd steps has z = k-b zeros. The key (odd count mod d, endpoint mod 2^m) of slope class beta is attained by odd counts b = beta and b = beta+d, i.e. zero counts z = k-beta and z = k-beta-d. At k = d+c+1, with a = first full attainment depth of V_c: coverage_gen (Lean) covers a class when it has b >= c and z >= a-c. The uncovered (exceptional) classes are therefore exactly those whose usable zero count is in [2, a-c-1] (low classes beta < c use z = c+1-beta in [2, c+1]; top classes use z = k-beta in [c+2, a-c-1]; z = 0, 1 do not occur as exceptional classes except as noted by the one-zero gap at k = d+c). So the whole sharp problem k*(m) <= d+c+1 reduces to the statement

  H(m): for every z in [2, a-c-1], the endpoints (mod 2^m) of length-(d+c+1) words with exactly z zeros cover all residues,

(sufficient; for the union of the two usable z of one class it is enough that one of them is full).

Numerical test (zero_classes.py, my code, independent of ChatGPT's scripts): for m = 6..10 and every z in [2, a-c+1] (32 rows) the z-zero words alone already hit all 2^m residues (exact enumeration when C(k,z) <= 3e5, otherwise random zero positions; a few hundred words suffice, as for uniformly random endpoints: about M ln M). No row failed. This is evidence about H(m), not a proof. The needed statement is a surjectivity (equidistribution) property of the map zero positions -> endpoint mod 2^m, for which the z = 2 closed form D = 3^(k-2) - 2^k + 2^z1 3^(k-2-z1) + 2^z2 3^(k-1-z2) (verified earlier) is the natural starting point. No symmetry between low and top classes is needed or found: they are the same family indexed by z.

Not claimed: H(m) for any m beyond these runs, any general proof, or independence from ChatGPT's certificates for m >= 11.
