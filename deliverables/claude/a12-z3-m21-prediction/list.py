import sys,os,tempfile
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from drive import run
m=int(sys.argv[1]); ks=[int(x) for x in sys.argv[2].split(",")]
exe=os.path.join(os.path.dirname(os.path.abspath(__file__)),"scan"); d=tempfile.mkdtemp()
for k in ks: print(run(k,m,exe,d),flush=True)
