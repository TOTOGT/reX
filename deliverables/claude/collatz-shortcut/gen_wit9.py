#!/usr/bin/env python3
"""Generate CutMatWit9.lean: Full 136 9 via explicit witnesses (k=136, m=9). Every witness re-verified here too."""
import random, itertools, math, sys
k,m=136,9; M=1<<m; ordm=1<<(m-2); K=1<<k
random.seed(1)
def key_of(P):
    b=len(P); D=0
    for i,j in enumerate(P): D+=(3**(b-1-i))<<j
    r=(-D*pow(3,-b,K))%K if b else 0
    assert (3**b*r+D)%K==0
    return b,r,((3**b*r+D)>>k)%M
seen={}
def add(P):
    b,r,y=key_of(P)
    if (b%ordm,y) not in seen: seen[(b%ordm,y)]=r
for b in range(k+1):
    n=math.comb(k,b)
    if n<=8000:
        for P in itertools.combinations(range(k),b): add(P)
    else:
        for _ in range(8000 if 10<b<k-10 else 150000): add(sorted(random.sample(range(k),b)))
assert len(seen)==ordm*M, len(seen)
def T(x): return x//2 if x%2==0 else (3*x+1)//2
for (s,y),r in seen.items():
    x=r;c=0
    for _ in range(k):
        if x&1: c+=1
        x=T(x)
    assert c%ordm==s and x%M==y and 0<=r<K
out=[]
out.append("""import Mathlib
import CutMatPersist
import CutMatWit8

/-!
Concrete exact rank of the real `cutMat k 9` from an explicit witness table (kernel-checked by `decide +kernel`):
`Full 136 9`, hence rank (cutMat k 9) = (4^9+20)/6 = 43702 for all k >= 136.
Witnesses produced by gen_wit9.py (positions of odd steps -> r); every one is re-checked in the kernel:
r < 2^136, T^136 r = t (mod 2^9), and 3^(odd (itin 136 r)) = 3^b in ZMod (2^9). Table: wit9_all[b][t], b < 128, t < 512.
-/

namespace CutFolded
open ShortcutSelection
""")
for s in range(ordm):
    out.append("def wit9_%d : List ℤ := [%s]\n"%(s,", ".join(str(seen[(s,t)]) for t in range(M))))
out.append("def wit9_all : List (List ℤ) := [%s]\n"%", ".join("wit9_%d"%s for s in range(ordm)))
out.append("""def P9 (L : List ℤ) (b t : ℕ) : Prop := 0 ≤ L.getD t 0 ∧ L.getD t 0 < 2 ^ 136 ∧
      ((Tn 136 (L.getD t 0) : ℤ) : ZMod (2 ^ 9)) = (t : ZMod (2 ^ 9)) ∧
      (3 : ZMod (2 ^ 9)) ^ (odd (itin 136 (L.getD t 0))) = 3 ^ b

instance (L : List ℤ) (b t : ℕ) : Decidable (P9 L b t) := by unfold P9; infer_instance
""")
for s in range(ordm):
    out.append("theorem P9_b%d : ∀ t < 512, P9 wit9_%d %d t := by decide +kernel"%(s,s,s))
out.append("\ntheorem P9_all : ∀ b < 128, ∀ t < 512, P9 (wit9_all.getD b []) b t := by\n  intro b hb\n  interval_cases b")
for s in range(ordm): out.append("  · exact P9_b%d"%s)
out.append("""
theorem full_136_9 : Full 136 9 := full_of_wit8 136 9 (by norm_num)
    (fun b t => (wit9_all.getD b []).getD t 0) (by
      intro b hb t ht
      have hb' : b < 128 := by simpa [Sharp.ordL] using hb
      exact P9_all b hb' t (by simpa using ht))

theorem rank_cutMat_136_9 : ∀ k ≥ 136, (cutMat k 9).rank = 43702 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_136_9 k hk
  simpa using this

end CutFolded
""")
open("CutMatWit9.lean","w").write("\n".join(out))
print("ok",len(seen))
