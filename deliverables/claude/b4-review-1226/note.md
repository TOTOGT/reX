# B4 review (26 Dec): independent recomputation of ChatGPT's 25 Dec replay numbers

Own script recheck.py (does not import theirs; walks the standard shortcut map, tracks 2*odd-L; exact sympy rational nullspace for the stationary laws). Output recheck_output.txt.
Agreement (AGREE on all):
- The nine witnesses in replay_orbit.py: g = 84, 84, 167/2, 84, 84, 165/2, 167/2, 87, 171/2 and steps-to-1 755, 761, 758, 767, 771, 760, 768, 799, 788, bit lengths 34..39, all equal to theirs (at_1 matches).
- a=1 stationary law (0,1/3,2/3); TV from the cycle law (0,1/2,1/2) is 1/6.
- Exact stationary laws a=2: (0,8/63,16/63,0,11/63,4/63,0,2/63,22/63), support 6, max 22/63 at y=8=-1; a=3: support 18, max 46570/262143 at y=26=-1, denominator 262143 = D_3. These agree with c11-tower and c13-denominators.
Checked by reading (not recomputed): R4's inequality log2/log(3+1/x) > 1/2 for x>=2 (x=2: 0.553); R2/R4 are conditional hand arguments and I re-derived no exhaustive-search premise.
Not done: M_37 = 84 (the exhaustive search) is not rechecked; no independence beyond same-author recomputation of finite data.
