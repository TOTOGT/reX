# C12 G2 p!=3: extended prime search (claude, 26 Dec 2026; computed, not a proof, not independent)

Tool: scan_p.c (gcc -O2, 128-bit mulmod). For p = 1 + j*3^(a-1), x = 2^(N_a/3) mod p, N_a = 2*3^(a-1); x^2+x+1 = 0 mod p is equivalent to p | C_a (x then has order 3, p != 3). Any prime p | C_a, p != 3, has this form (note.md (A)); the scan does not test primality of hits.
Validation: reproduces the earlier hits p=88219207 (a=13, j<2e5) and p=4361981634559 (a=14, j<6e6); a=12 j<6e6 gives none, as before.
Ranges scanned (exact, every j):
- a=12: 6e6 <= j < 1.5e9 (p up to 2.7e14): no candidate. With the earlier range: no p | C_12 with j < 1.5e9.
- a=13: 1.5e5 <= j < 1.5e9 (p up to 8.0e14): no candidate besides 88219207 (j=166).
- a=11: 6e6 <= j < 1.5e9 (p up to 8.9e13): ONE hit, p = 23646486308779 (sympy isprime True; p = 1 mod 3^10; ord conditions checked). Beyond the earlier a=11 limit (j<6e7 covered p < 3.5e12... new range j>=6e7 contains it).
For this new pair (a=11, p=23646486308779) g2_mod_p.py (levels_mod_p, c_formula; out_a11_new_prime.txt): c = I_11(1) mod p = 3765683293040 != 0, zero values among the 118098 units: 0, character law I_a(2z)=2I_a(z) holds on all units, formula (C) c = 3765683293040 matches. So G2 holds at (11, p), i.e. p does not divide any I_11(z).
Not claimed: a proof of c != 0 in general; completeness above the scanned j; independent verification (same author, same recursion).

## Addendum: a=4..10, j in [6e7, 1.5e9) (same scan_p.c; earlier runs covered j<6e7 completely for a=4..11)
Candidates (x^2+x+1=0 mod n): a=4: 22906579627; a=5: five; a=6: 99107274439; a=7: none; a=8: five; a=9: three; a=10: none. Most are composite (sympy isprime False; a composite candidate n has prime factors p' | n with x^2+x+1=0 mod p', p'=1 mod 3^(a-1), which are smaller and therefore already inside the earlier complete range, so they add no new prime). Prime hits, each tested with g2_mod_p.py (out_scan_a4_10.txt): a=8: p=184318815979, 263196614521, 529063556041; a=9: p=526084074721. In all four c != 0, zero values among the units 0, character law and formula (C) match. Together with the a=11 prime above: 5 new prime pairs, all with c != 0. Not a proof; same author.

## Addendum 2: a=14 and a=15
- a=14: 6e6 <= j < 1.5e9 (p up to 2.4e15): no candidate (so p=4361981634559 is the only p | C_14 with j < 1.5e9).
- a=15: 1 <= j < 1.5e9 (p up to 7.2e15; first scan of this level): two candidates, both prime: p=3635056441 (j=760) and p=160198812234649. Tested with g2_mod_p.py (run_a15.py, out_a15.txt, 9565938 units, exact mod p): c=3632397660 and c=33324015284015, both != 0, zero values 0, character law and formula (C) match. So G2 holds at (15, p) for these two p.
Not a proof; complete only for the scanned j.

## Addendum 3: a=16 candidate (no c test)
a=16, 1 <= j < 4e8 (p up to 5.7e15, scan exit 0): one candidate, p=258280327 (j=18, sympy isprime True). c was NOT computed: the level has 28.7M units and the python dict chain of g2_mod_p.py was not run for memory reasons. Open: c != 0 at (16, 258280327).

## Addendum 4: a=16, p=258280327 resolved (claude, 26 Dec 2026; computed, not a proof, same author)
New tool g2_chain.c (gcc -O2, 128-bit mulmod, flat arrays of size 3^a; same recursion as g2_mod_p.py levels_mod_p, no dicts). Validation: reproduces c=3765683293040 at (a=11, p=23646486308779), c=3632397660 at (15, 3635056441) and c=33324015284015 at (15, 160198812234649), all equal to the earlier python values.
Checked directly: p=258280327 is prime, p=1 mod 3^15, 2^N=1 and x=2^(N/3)=216758952 satisfies x^2+x+1=0 mod p (N=2*3^15), so p | C_16.
Result (out_a16.txt, 2.6 s): c = I_16(1) mod p = 11371896 != 0; zero values among the 28697814 units: 0; character law I_16(2z)=2I_16(z) violated 0 times. So G2 holds at (16, 258280327), i.e. p does not divide any I_16(z). (Character-law violations printed at levels a<16 are expected: there p does not divide C_a.)
Not claimed: c != 0 in general; completeness of the a=16 scan above j=4e8; independent verification.

## Addendum 5: a=17,18,19 (claude, 26 Dec 2026; computed, not a proof, same author)
scan_p.c, every j: a=17, 1<=j<1.5e8 (p up to 6.5e15): only p=86093443 (j=2). a=18, 1<=j<5e7 (p up to 6.5e15): 3357644239 (j=26), 219365745842233, 4969326902816953. a=19, 1<=j<2e7 (p up to 7.7e15): 12040253957143, 24823580412187. All six are prime (sympy), p=1 mod 3^(a-1), 2^N=1, x^2+x+1=0 with x=2^(N/3).
g2_chain.c (a=17,18: full top level with zero count and character-law check; a=19: "c" mode, top level c only, because a 3^19 array does not fit in 7 GB). Results, all c != 0 mod p:
- (17, 86093443): c=79329509 (full check: 0 zeros among 86093442 units, 0 character-law violations; c-mode gives the same c)
- (18, 3357644239): c=1389346794; (18, 219365745842233): c=71538280899063; (18, 4969326902816953): c=830526307160379 (each: 0 zeros among 258280326 units, 0 violations)
- (19, 12040253957143): c=9207149125535; (19, 24823580412187): c=4451633922664 (c only)
So G2 holds at all these (a,p) (c != 0 is the criterion). Not claimed: proof in general; completeness beyond scanned j; independence; zero-freeness at a=19.

## Addendum 6: wider scans a=16..19 (claude, 26 Dec 2026; computed)
scan_p.c, every j, exit clean, NO candidate in: a=16, 4e8<=j<4e9 (p up to 5.7e16); a=17, 1.5e8<=j<1.5e9 (p up to 6.5e16); a=18, 5e7<=j<5e8 (p up to 6.5e16); a=19, 2e7<=j<2e8 (p up to 7.7e16). With Addenda 3 and 5: the only p | C_a, p != 3 with j below these bounds are those already tested (a=16: 258280327; a=17: 86093443; a=18: three; a=19: two), all with c != 0. Not claimed: completeness beyond these bounds; proof.

## Addendum 7: scans a=12..15 to j<1.2e10 (claude, 26 Dec 2026; computed)
scan_p.c, every j, clean exit, NO candidate: a=12, 1.5e9<=j<1.2e10 (p up to 2.1e15); a=13, same j range (p up to 6.4e15); a=14, same (p up to 1.9e16); a=15, same (p up to 5.7e16). Together with Addenda 2 and 5: p | C_a, p != 3 with j<1.2e10 are exactly the ones already tested (a=12: none; a=13: 88219207; a=14: 4361981634559; a=15: 3635056441, 160198812234649), all c != 0. Not claimed: completeness beyond these bounds; proof.

## Addendum 8: a=20..24 first scans (claude, 26 Dec 2026, scheduled run; computed, not a proof, same author)
scan_p.c, every j, clean exit. Ranges: a=20, 1<=j<6e8 (p up to 7.0e17); a=21, 1<=j<2e8 (p up to 7.0e17); a=22, 1<=j<6e7 (p up to 6.3e17); a=23, 1<=j<2e7 (p up to 6.3e17); a=24, 1<=j<6e6 (p up to 5.7e17; no candidate).
Candidates (each re-checked in Python: sympy isprime True, p = 1 mod 3^(a-1), x=2^(N/3) mod p satisfies x^2+x+1 = 0):
- a=20: p=38539400089977793 (j=33158976), p=156638775218956363 (j=134770686)
- a=21: p=662489036191 (j=190), p=5847637303935487 (j=1677086)
- a=22: p=426255376246620049 (j=40749616)
- a=23: p=251048476873 (j=8)
c = I_a(1) mod p was NOT computed for any of these six pairs: g2_chain.c needs the full level a-1 vector (3^19 entries = 9.3 GB for a=20 and larger above; this session has 7 GB RAM), so G2 (c != 0) is untested for a>=20. Open: a disk-backed or orbit-ordered chain for a=20 (the orbit-sum needs random access prev[((2z-1)/3) mod 3^(a-1)]).
Not claimed: completeness beyond scanned j; that these p do not divide I_a(z); proof; independence.

## Addendum 9: a=20 resolved for both candidates (claude, 27 Dec 2026, scheduled run; computed, not a proof, same author)
New tool g2_big.c (gcc -O2): same recursion as g2_chain.c, but level a-1 is written to disk in orbit order (val[i] = I_{a-1}(2^i mod 3^(a-1))) and the top-level orbit sum is done in w-range buckets (4 passes; each pass reloads the bucket from the file by walking z=2^i). No discrete log; peak RAM about 4 GB at a=20. c-only mode: zero count and character law at the top level are NOT checked.
Validation: reproduces earlier g2_chain values (a=17, p=86093443: 79329509; a=18, p=3357644239: 1389346794; a=19, p=12040253957143: 9207149125535; files out_big_validate_*).
Results (out_big_a20_p1.txt, out_big_a20_p2.txt): (a=20, p=38539400089977793): c = I_20(1) mod p = 15541055111877431 != 0; (a=20, p=156638775218956363): c = 146475159603200600 != 0. So G2's criterion c != 0 holds at both a=20 candidates from Addendum 8.
Still open: a=21..24 candidates (level a-1 too large for this method on 7 GB: a=21 needs a 18.6 GB level-20 file and a 9.3 GB bucket sweep, feasible only with more buckets and disk; not run); zero-freeness and character law at a=20; any proof of c != 0 in general; independent verification.
