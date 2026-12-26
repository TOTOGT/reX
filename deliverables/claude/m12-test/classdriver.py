import random, subprocess, sys, time
# random order over classes 9..1023 (m=12,k=1034), each via classcover2.py (stops at full or 150000 samples); deadline in epoch seconds
cs=list(range(9,1024)); random.seed(int(sys.argv[1])); random.shuffle(cs); end=float(sys.argv[2])
for c in cs:
    if time.time()>end: break
    out=subprocess.run(['python3','classcover2.py',str(c),'150000'],capture_output=True,text=True).stdout.strip().splitlines()
    print(out[-1].split(':')[0] if False else out[-2]+' | '+out[-1],flush=True)
