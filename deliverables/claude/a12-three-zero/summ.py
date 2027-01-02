import re,sys
for m in sys.argv[1:]:
    rows=[tuple(map(int,re.findall(r'k=(\d+) missing2=(\d+) missing3=(\d+) missing_union23=(\d+)',l)[0])) for l in open(f'm{m}.txt') if 'missing2' in l]
    out=[f"m={m} scanned k={rows[0][0]}..{rows[-1][0]}"]
    for name,idx in (("z=2",1),("z=3",2),("z=2 or 3",3)):
        bad=[r[0] for r in rows if r[idx]]; fullk=[r[0] for r in rows if not r[idx]]
        out.append(f"{name}: last gap k={max(bad) if bad else None}, first full k={min(fullk) if fullk else None}")
    print("; ".join(out))
