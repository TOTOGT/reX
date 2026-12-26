# Conditional arithmetic only: uses Gouillon Cor. 2.3 constants AS REPORTED by a fetch agent (not checked against the PDF).
# Needs |b log2 3 - L| > 2^(1-b) for all b>=b0.  |Lambda| = log2 * |L - b log2 3|, Lambda = L log2 - b log3.
from math import log
def thr(D,lA1,lA2):
    for logb in [10*k for k in range(1,400)]:
        h=max(logb+3.1,1000/D,512+256/D+142*log(D))
        C=7200*(3.409+1.705/D+0.946*log(D))*D**4*h*lA1*lA2   # log|Lambda| >= -C
        # need |L-b log2 3| > 2^(1-b):  log(|Lambda|/log2) > (1-b)log2  <=  -C-log(log2) > (1-b) log 2
        # check at b = e^(logb) worst within [e^(logb-10), e^logb] using h at upper end:
        b=2.718281828**(logb-10)
        if -C-log(log(2)) > (1-b)*log(2): return logb-10, C
    return None
for D in (1,4):
    print("D=",D, thr(D, max(log(2),1/D,log(2)/D), max(log(3),1/D,log(3)/D)))
