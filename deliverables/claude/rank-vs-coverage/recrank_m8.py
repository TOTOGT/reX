#!/usr/bin/env python3
"""Upper bound for rank(cutMat 70 8): remove the 65 certified-absent keys (class a = 3^5 mod 256) from the full key set."""
from recrank import rec_rank, allkeys
absent = [3,6,9,15,18,21,24,27,30,33,36,39,45,54,63,66,69,72,75,78,81,84,87,90,96,99,108,111,114,120,126,132,135,138,141,156,159,162,165,168,174,177,180,186,189,192,198,201,210,213,216,222,225,231,234,237,240,244,245,250,251,252,253,254,255]
assert len(absent) == 65
a5 = pow(3, 5, 256)
K = allkeys(8)
print("full m=8:", len(K), rec_rank(K, 8), "target", (4**8 + 20) // 6)
S = [k for k in K if not (k[0] == a5 and k[1] in set(absent))]
print("minus 65 absent:", len(S), "recursive rank", rec_rank(S, 8))
