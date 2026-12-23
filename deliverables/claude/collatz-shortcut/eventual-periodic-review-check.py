# Independent check of the eventually-periodic realizability criterion.
# Direction: start from integers x, read their parity words, compare with the criterion.
from itertools import product
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def itin(x,n):
    w=[]
    for _ in range(n): w.append(x%2); x=T(x)
    return tuple(w)
def coeff(w):  # 2^k T^k(x) = 3^b x + off(w) on the cylinder; computed by composing the maps
    num,den,off=1,1,0   # T^j x = (num*x+off)/den ... track as fractions via ints
    # use exact rational composition: value = (a*x+c)/2^j
    a,c,j=1,0,0
    for bit in w:
        if bit: a,c=3*a,3*c+2**j   # (3v+1)/2 with v=(a x+c)/2^j
        j+=1
    return 2**len(w),a,c
def pred(u,w):
    U,A,D=coeff(u);V,B,E=coeff(w);q=V-B
    num=U*E-D*q;den=A*q
    return num//den if num%den==0 else None
R=range(-3000,3001)
bad=0;found=0;pairs=0
for lu in range(0,6):
  for lw in range(1,6):
    for u in product((0,1),repeat=lu):
      for w in product((0,1),repeat=lw):
        pairs+=1
        K=-(-40//len(w)); target=u+w*K
        sols=[x for x in R if itin(x,len(target))==target]
        p=pred(u,w)
        if p is not None and -3000<=p<=3000:
            found+=1
            if p not in sols: bad+=1
        # every integer in range matching K periods must equal the predicted value
        for x in sols:
            if p!=x: bad+=1
print("pairs",pairs,"criterion hits in window",found,"disagreements",bad)
