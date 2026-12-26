from math import comb
A=[2,6,9,11,14,16,18,20,22,25,27,29,31,33,35,36]
print("c a(c) a_count(c)=min a with C(a,c)>=|V_c|=2*3^(c-1)")
for c in range(1,17):
    a=c
    while comb(a,c)<2*3**(c-1): a+=1
    print(c,A[c-1],a)
