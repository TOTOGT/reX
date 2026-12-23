# Key inequality for "x>=2^L and 3^b<2^L  =>  x_L<x":   2^b (2^L-3^b) > 3^b - 2^b   (b>=1)
# For fixed b the gap g=2^L-3^b is smallest at L=L0(b)=floor(b*log2 3)+1, and grows with L, so L0 suffices.
import sys
def L0(b):
    # smallest L with 2^L > 3^b
    return (3**b).bit_length()   # 2^bitlen > 3^b >= 2^(bitlen-1); 3^b is never a power of 2 for b>=1
worst=None; fails=[]
B=int(sys.argv[1])
p3=1
for b in range(1,B+1):
    p3*=3
    L=p3.bit_length(); g=(1<<L)-p3
    lhs=(g<<b); rhs=p3-(1<<b)
    if not lhs>rhs: fails.append((b,L,g))
    # ratio lhs/rhs measured as bit lengths difference (margin in bits)
    m=lhs.bit_length()-rhs.bit_length()
    if worst is None or m<worst[0]: worst=(m,b,L)
print("b<=",B," failures:",fails," smallest margin (bits of lhs/rhs), b, L:",worst)
