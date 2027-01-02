# Splits the CutMatWit9 certificate (gen_wit9.py data, all witnesses re-verified in Python there) into
# Base + R0..R{N-1} (PER rows each, witness lists defined in the row file) + Final. Rank constant corrected to (4^9+20)/6 = 43694.
import sys
PER=int(sys.argv[1]) if len(sys.argv)>1 else 4
src=open('../collatz-shortcut/gen_wit9.py').read()
src=src[:src.index('out=[]')]
exec(src)   # defines seen, ordm, M, k, m
N=ordm//PER
open('CutMatWit9Base.lean','w').write('''import Mathlib
import CutMatPersist
import CutMatWit8Base

/-! Split replay of CutMatWit9: Full 136 9. P9 / witness tables as in gen_wit9.py; rows are checked in files R0.. by `decide +kernel`. -/
namespace CutFolded
open ShortcutSelection

def P9 (L : List ℤ) (b t : ℕ) : Prop := 0 ≤ L.getD t 0 ∧ L.getD t 0 < 2 ^ 136 ∧
      ((Tn 136 (L.getD t 0) : ℤ) : ZMod (2 ^ 9)) = (t : ZMod (2 ^ 9)) ∧
      (3 : ZMod (2 ^ 9)) ^ (odd (itin 136 (L.getD t 0))) = 3 ^ b

instance (L : List ℤ) (b t : ℕ) : Decidable (P9 L b t) := by unfold P9; infer_instance

end CutFolded
''')
for g in range(N):
    rows=range(g*PER,(g+1)*PER)
    s='import Mathlib\nimport CutMatWit9Base\nnamespace CutFolded\nopen ShortcutSelection\n'
    for b in rows: s+="def wit9_%d : List ℤ := [%s]\n"%(b,", ".join(str(seen[(b,t)]) for t in range(M)))
    for b in rows: s+="theorem P9_b%d : ∀ t < 512, P9 wit9_%d %d t := by decide +kernel\n"%(b,b,b)
    s+='\nend CutFolded\n'
    open(f'CutMatWit9R{g}.lean','w').write(s)
fin='import Mathlib\nimport CutMatWit9Base\n'+''.join(f'import CutMatWit9R{g}\n' for g in range(N))+'namespace CutFolded\nopen ShortcutSelection\n\n'
fin+="def wit9_all : List (List ℤ) := [%s]\n"%", ".join("wit9_%d"%s for s in range(ordm))
fin+="\ntheorem P9_all : ∀ b < 128, ∀ t < 512, P9 (wit9_all.getD b []) b t := by\n  intro b hb\n  interval_cases b\n"+"".join("  · exact P9_b%d\n"%s for s in range(ordm))
fin+="""
theorem full_136_9 : Full 136 9 := full_of_wit8 136 9 (by norm_num)
    (fun b t => (wit9_all.getD b []).getD t 0) (by
      intro b hb t ht
      have hb' : b < 128 := by simpa [Sharp.ordL] using hb
      exact P9_all b hb' t (by simpa using ht))

theorem rank_cutMat_136_9 : ∀ k ≥ 136, (cutMat k 9).rank = 43694 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_136_9 k hk
  simpa using this

end CutFolded
#print axioms CutFolded.full_136_9
#print axioms CutFolded.rank_cutMat_136_9
"""
open('CutMatWit9Final.lean','w').write(fin)
print('files',N+2)
