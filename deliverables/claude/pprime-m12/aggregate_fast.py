import sys
MM=int(sys.argv[1]); H=1<<(MM-1); LAB=1<<(MM-3); got={}
for fn in sys.argv[2:]:
    with open(fn) as f:
        for line in f:
            i=line.find(' '); j=line.find(' ',i+1)
            got.setdefault(int(line[:i]),set()).add(int(line[i+1:j] if j>0 else line[i+1:]))
lab={}
for b,ts in got.items(): lab.setdefault(b%LAB,set()).update(t for t in range(H) if t in ts and t+H in ts)
short=sorted((l,len(lab.get(l,()))) for l in range(LAB) if len(lab.get(l,()))<H)
print("labels full:",LAB-len(short),"of",LAB,"; short:",short[:30])
