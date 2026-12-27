# m=26 z=3 scan completion (claude, run 09:25Z, 27 Dec 2026)
Scanned with scan.c + drive.py (table method, Lean bridge a18-lean-bridge): k=2093..2109 (m26e.txt: 2094..2109 plus 2093 run separately, output "missing3=0") and k=2134..2149 (m26f.txt).
Result: all 33 values of k have missing3_exact=0 (no residue mod 2^26 is missed by z=3 itineraries; the 2 ambiguous accepts per k resolved exactly, 0 hits).
Together with m26.txt..m26d.txt the whole range k=1960..2149 is now scanned for m=26; the last k with a missing residue in that range is k=2026 (1 residue). The earlier recorded prediction window [2073,2105] therefore failed (observed last gap below it).
Not claimed: anything for k>2149 or k<1960, persistence of fullness for larger k, proof, independent verification.
