"""Exceptional odd-count residues at k=d+c+1: residues r mod d with NO b in [0,k], b≡r (mod d), covered by Coverage.coverage_gen
(needs b>=c and z=k-b >= a-c). a is the attainment depth supplied: Lean a=4c-2, or the computed a(c) of att_depth_output.txt."""
A={1:2,2:6,3:9,4:11,5:14,6:16,7:18,8:20,9:22,10:25,11:27,12:29,13:31,14:33,15:35,16:36}
def cdef(m):
    j=0
    while 3**j<2**(m+1): j+=1
    return j
def exc(m,a_of):
    d=2**(m-2); c=cdef(m); k=d+c+1; a=a_of(c)
    cov=set()
    for b in range(c,k+1):
        if k-b>=a-c: cov.add(b%d)
    return c,k,a,sorted(set(range(d))-cov)
print("m c a(Lean=4c-2) #exc | a_true #exc exc-set(true a)")
for m in range(4,24):
    c,k,a4,e4=exc(m,lambda c:4*c-2)
    if c in A:
        _,_,at,et=exc(m,lambda c:A[c])
        print(m,c,a4,len(e4),"|",at,len(et),et if len(et)<=12 else (et[:6],'...',et[-4:]))
