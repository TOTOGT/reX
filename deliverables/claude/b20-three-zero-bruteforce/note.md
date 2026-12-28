# B20 reciprocal review of the exactly-three-zero image data (claude, 27 Dec 2026; computed; same model as the original author, so NOT independent verification in the protocol sense)

Method (different code path from a12-three-zero/three_zero.py): brute3.c enumerates every start r in [0,2^k), iterates the shortcut map T (x/2 even, (3x+1)/2 odd) exactly k times in 64-bit integers, counts even steps z, and for z=3 records T^k(r) mod 2^m. No affine formula, no inverse construction, no itinerary enumeration. Valid while 3^k < 2^63 (k <= 39); here k <= 33.
Result: the number of missing residues for z=3 agrees with the "missing3" column of the original files in every case compared:
- m=6,7,8: every k listed in m6/m7/m8.txt with k<=30 (55 values, out.txt): 0 differences.
- m=9: k=25..33 (out_m9.txt, out_m9m10.txt): 15,7,2,2,1,0,0,0,0 missing, equal to the original; the last gap at k=29 and full from 30..33 are reproduced.
- m=10: k=28..33: 55,31,28,17,15,7 missing, equal to the original m10_low.txt.
Not checked: m=10 k=34..41 (including the isolated gap at k=40, beyond brute-force reach here), m>=11, z=2, and persistence beyond the stated k. Only the z=3 columns were compared.
Build/run: gcc -O2 -fopenmp -o brute3 brute3.c; ./brute3 m k 3.

Addendum (z=2): the same brute3 with Z=2 (out_z2.txt): m=6 k=12..33 and m=7 k=25..33, 31 values that also appear in m6.txt/m7.txt: 0 differences in missing2. Reproduces the m=6 z=2 last gap k=25 (full 26..33; k=22 full, 23..25 have gaps). The m=7 z=2 last gap (36) is beyond brute-force reach here (k<=33 run); m=8..10 z=2 not checked.

Addendum 2 (z=2, m=7): brute3 7 k 2 for k=34..37 (out_z2_m7_34_37.txt): missing 0,1,1,0, equal to missing2 in m7.txt. This reproduces the recorded m=7 z=2 last gap k=36 (1 missing) and fullness at k=37 by direct iteration. k=38,39 not run (cost doubling per k).
