# Splits CutMatWit7Split into Base + R0..R{n-1} (4 rows each) + Final, to bound peak memory per file.
src=open('CutMatWit7Split.lean').read()
i=src.index('theorem wit7_row0 ')
base=src[:i]
base=base.replace('namespace CutFolded','namespace CutFolded',1)+'\nend CutFolded\n'
open('CutMatWit7Base.lean','w').write(base)
PER=4
for g in range(32//PER):
    rows=''.join(f'theorem wit7_row{b} : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) {b} = true := by decide +kernel\n' for b in range(g*PER,(g+1)*PER))
    open(f'CutMatWit7R{g}.lean','w').write('import Mathlib\nimport CutMatWit7Base\nnamespace CutFolded\nopen ShortcutSelection\n'+rows+'\nend CutFolded\n')
fin='import Mathlib\nimport CutMatWit7Base\n'+''.join(f'import CutMatWit7R{g}\n' for g in range(32//PER))+'''namespace CutFolded
open ShortcutSelection

theorem wit7_all : witOK 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) = true := by
  have hL : Sharp.ordL 7 = 32 := by decide +kernel
  simp only [witOK, hL, List.all_eq_true, List.mem_range]
  intro b hb
  interval_cases b
'''+''.join(f'  · exact wit7_row{b}\n' for b in range(32))+'''
theorem full_39_7 : Full 39 7 := full_of_wit 39 7 (by norm_num)
    (fun b t => wit_39_7.getD (b * 128 + t) 0) (witOK_spec 39 7 _ wit7_all)

theorem rank_cutMat_39_7 : ∀ k ≥ 39, (cutMat k 7).rank = 2734 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_39_7 k hk
  simpa using this

end CutFolded
#print axioms CutFolded.full_39_7
#print axioms CutFolded.rank_cutMat_39_7
'''
open('CutMatWit7Final.lean','w').write(fin)
