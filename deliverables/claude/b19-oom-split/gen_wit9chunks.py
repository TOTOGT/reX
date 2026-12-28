# Re-split of the CutMatWit9 certificate (see gen_wit9parts.py): one witness-definition file D{b} per row b<128,
# and 4 theorem files C{b}_{j} per row (t in [128j,128j+128)), because one 512-t `decide +kernel` row needs >7 GB.
# Reads defs from the CutMatWit9R{b}.lean files produced by `python3 gen_wit9parts.py 1`.
import re
base=open('CutMatWit9Base.lean').read()
if 'chunks4' not in base:
    base=base.replace('end CutFolded\n','''theorem chunks4 (Q : ℕ → Prop) (h0 : ∀ t < 128, Q t) (h1 : ∀ t < 128, Q (t + 128 * 1))
    (h2 : ∀ t < 128, Q (t + 128 * 2)) (h3 : ∀ t < 128, Q (t + 128 * 3)) : ∀ t < 512, Q t := by
  intro t ht
  have : t / 128 < 4 := by omega
  have e : t = t % 128 + 128 * (t / 128) := by omega
  have hr : t % 128 < 128 := Nat.mod_lt _ (by norm_num)
  interval_cases h : t / 128
  · rw [e]; simpa using h0 _ hr
  · rw [e]; exact h1 _ hr
  · rw [e]; exact h2 _ hr
  · rw [e]; exact h3 _ hr

end CutFolded
''',1)
    open('CutMatWit9Base.lean','w').write(base)
for b in range(128):
    s=open(f'CutMatWit9R{b}.lean').read()
    d=[l for l in s.split('\n') if l.startswith('def wit9_')]
    assert len(d)==1
    open(f'CutMatWit9D{b}.lean','w').write('import Mathlib\nimport CutMatWit9Base\nnamespace CutFolded\nopen ShortcutSelection\n'+d[0]+'\nend CutFolded\n')
    for j in range(4):
        open(f'CutMatWit9C{b}_{j}.lean','w').write(f'import Mathlib\nimport CutMatWit9D{b}\nnamespace CutFolded\nopen ShortcutSelection\ntheorem P9_b{b}_{j} : ∀ t < 128, P9 wit9_{b} {b} (t + 128 * {j}) := by decide +kernel\nend CutFolded\n')
fin='import Mathlib\nimport CutMatWit9Base\n'+''.join(f'import CutMatWit9C{b}_{j}\n' for b in range(128) for j in range(4))+'namespace CutFolded\nopen ShortcutSelection\n\n'
fin+="def wit9_all : List (List ℤ) := [%s]\n"%", ".join("wit9_%d"%s for s in range(128))
fin+="\ntheorem P9_all : ∀ b < 128, ∀ t < 512, P9 (wit9_all.getD b []) b t := by\n  intro b hb\n  interval_cases b\n"+"".join("  · exact chunks4 (P9 wit9_%d %d) P9_b%d_0 P9_b%d_1 P9_b%d_2 P9_b%d_3\n"%((s,)*6) for s in range(128))
fin+=open('CutMatWit9Final.lean').read().split('theorem full_136_9')[0][0:0]+"""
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
