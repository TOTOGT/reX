import re,sys
S='../collatz-shortcut/CutMatWit7.lean'
src=open(S).read()
head=src[:src.index('def P7 ')]            # imports, full_of_wit, wit7_* lists, wit_39_7
w6=open('CutMatWit6Split.lean').read()
helpers=w6[w6.index('/-- Integer-arithmetic Bool check'):w6.index('theorem wit6_row0')]
head=head.replace('Concrete exact ranks','Memory-limited split replay of CutMatWit7.lean (per-row Bool checks over integers, as CutMatWit6Split). Concrete exact ranks',1)
rows=''.join(f'theorem wit7_row{b} : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) {b} = true := by decide +kernel\n' for b in range(32))
tail='''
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
open('CutMatWit7Split.lean','w').write(head+helpers+rows+tail)
