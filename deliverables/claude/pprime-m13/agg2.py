import sys
MM=13;H=1<<(MM-1);LAB=1<<(MM-3)
got={}
for fn in sys.argv[1:]:
    for line in open(fn):
        b,t=line.split(); got.setdefault(int(b),set()).add(int(t))
lab={};pairs={}
for b,ts in got.items():
    ps={t for t in range(H) if t in ts and t+H in ts}; pairs[b]=len(ps)
    lab.setdefault(b%LAB,set()).update(ps)
short=sorted((l,len(lab.get(l,()))) for l in range(LAB) if len(lab.get(l,()))<H)
print("fibres:",len(got),"b range",min(got),max(got),"labels full:",LAB-len(short),"of",LAB,"; short:",short)
