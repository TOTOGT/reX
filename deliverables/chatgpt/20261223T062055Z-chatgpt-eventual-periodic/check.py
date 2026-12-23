from itertools import product
def T(x):return x//2 if x%2==0 else (3*x+1)//2
def coeff(w):
 d=b=0
 for c in reversed(w):
  d=2*d+(3**b if c else 0);b+=c
 return 2**len(w),3**b,d
def follow(x,w):
 for c in w:
  if x%2!=c:return None
  x=T(x)
 return x
words=[w for k in range(7) for w in product((0,1),repeat=k)]
periods=words[1:]
checks=integral=positive=0
for u in words:
 U,A,D=coeff(u)
 for w in periods:
  V,B,E=coeff(w);q=V-B
  # Combined rational starting value, before checking individual divisibility.
  num=U*E-D*q;den=A*q
  integer=(num%den==0)
  sequential=(E%q==0 and (U*(E//q)-D)%A==0)
  assert integer==sequential
  if integer:
   x=num//den;y=E//q
   assert follow(x,u)==y and follow(y,w)==y
   integral+=1;positive+=x>0
  checks+=1
print('prefix-period pairs',checks,'integer realizations',integral,'positive realizations',positive)
# independently verify preimage lemma on nonperiodic endpoints
count=0
for u in words:
 U,A,D=coeff(u)
 for y in range(-50,51):
  z=U*y-D
  if z%A==0:
   x=z//A
   assert follow(x,u)==y
  count+=1
print('prefix-endpoint pairs',count)
