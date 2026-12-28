# Independent check of the m=8, k=70 top-level class count (own Python, from absent70_output.txt)

Inputs: the 94 residues t mod 256 absent from class b=5 among the 12,103,014 five-odd-step itineraries (absent70.cpp), and the endpoints of the 70 itineraries with 69 odd steps (own Python: r built bit by bit from the itinerary, T^70 iterated on the integer, odd count asserted = 69).
Result: the 69-odd-step itineraries give 65 distinct residues mod 256, 29 of them among the 94; the absent set in class 5 is the 65 keys listed in m8-replay-note.md.
Top-level classes (b mod 64, t mod 128) with BOTH t and t+128 absent: exactly one, (5, 126) (keys t=126 and t=254). All other absent keys have their partner key present.
So at k=70 exactly one top-level class is hit by no r < 2^70, which agrees with the count used in the m=8 prediction (rank 10925 at k=70 if the empirical law holds). This checks only the count of missing top-level classes in class 5, using the key coverage of the other classes taken from the hourly task's witness count (16319 of 16384 keys present at k=70). The rank itself and the law are not tested here.
