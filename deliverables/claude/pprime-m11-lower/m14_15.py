exec(open('count_lower_all.py').read().split("for m in range(4")[0])
for m in (14,15,16):
    base=1<<(m-3); last=None
    for k in range(base, base+40):
        if notfull(k,m): last=k
    print("m",m,"largest k in [2^(m-3),2^(m-3)+40) with counting-nonfull:",last,"=> K(m) >=",last+1,"; excess over 2^(m-3):",last+1-base,flush=True)
