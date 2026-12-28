import sys,os,tempfile
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from drive import run
m=int(sys.argv[1]); hi=int(sys.argv[2]); lo=int(sys.argv[3]); par=int(sys.argv[4])
exe=os.path.join(os.path.dirname(os.path.abspath(__file__)),"scan"); d=tempfile.mkdtemp()
for k in range(hi,lo-1,-1):
    if k%2!=par: continue
    print(run(k,m,exe,d),flush=True)
