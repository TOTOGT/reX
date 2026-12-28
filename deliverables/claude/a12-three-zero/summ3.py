import re,sys,math
for m in sys.argv[1:]:
    rows=[tuple(map(int,re.findall(r'k=(\d+) missing3=(\d+)',l)[0])) for l in open(f'm{m}_z3.txt') if 'missing3' in l]
    bad=[k for k,x in rows if x]; lk=max(bad) if bad else None
    print(f"m={m} scanned k={rows[0][0]}..{rows[-1][0]} last gap k={lk} missing={dict(rows).get(lk)} C(k,3)/M={math.comb(lk,3)/2**int(m):.2f} full-below={sum(1 for k,x in rows if x==0 and k<lk)}" if lk else f"m={m} no gap in scan")
