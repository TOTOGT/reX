# Splits CutMatWit8.lean (per-row P8_b theorems, original ZMod-form decide) into Base + R0..R15 (4 rows each) + Final.
import sys
PER=4; N=64
src=open('../collatz-shortcut/CutMatWit8.lean').read()
i=src.index('theorem P8_b0 ')
base=src[:i]+'\nend CutFolded\n'
open('CutMatWit8Base.lean','w').write(base.replace('import CutMatPersist','import CutMatPersist',1))
for g in range(N//PER):
    rows=''.join(f'theorem P8_b{b} : ∀ t < 256, P8 wit8_{b} {b} t := by decide +kernel\n' for b in range(g*PER,(g+1)*PER))
    open(f'CutMatWit8R{g}.lean','w').write('import Mathlib\nimport CutMatWit8Base\nnamespace CutFolded\nopen ShortcutSelection\n'+rows+'\nend CutFolded\n')
j=src.index('theorem P8_all'); tail=src[j:]
fin='import Mathlib\nimport CutMatWit8Base\n'+''.join(f'import CutMatWit8R{g}\n' for g in range(N//PER))+'namespace CutFolded\nopen ShortcutSelection\n\n'+tail+'#print axioms CutFolded.full_71_8\n#print axioms CutFolded.rank_cutMat_71_8\n'
open('CutMatWit8Final.lean','w').write(fin)
