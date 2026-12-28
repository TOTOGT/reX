import Mathlib
import CutMatWit7Base
import CutMatWit7R0
import CutMatWit7R1
import CutMatWit7R2
import CutMatWit7R3
import CutMatWit7R4
import CutMatWit7R5
import CutMatWit7R6
import CutMatWit7R7
namespace CutFolded
open ShortcutSelection

theorem wit7_all : witOK 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) = true := by
  have hL : Sharp.ordL 7 = 32 := by decide +kernel
  simp only [witOK, hL, List.all_eq_true, List.mem_range]
  intro b hb
  interval_cases b
  · exact wit7_row0
  · exact wit7_row1
  · exact wit7_row2
  · exact wit7_row3
  · exact wit7_row4
  · exact wit7_row5
  · exact wit7_row6
  · exact wit7_row7
  · exact wit7_row8
  · exact wit7_row9
  · exact wit7_row10
  · exact wit7_row11
  · exact wit7_row12
  · exact wit7_row13
  · exact wit7_row14
  · exact wit7_row15
  · exact wit7_row16
  · exact wit7_row17
  · exact wit7_row18
  · exact wit7_row19
  · exact wit7_row20
  · exact wit7_row21
  · exact wit7_row22
  · exact wit7_row23
  · exact wit7_row24
  · exact wit7_row25
  · exact wit7_row26
  · exact wit7_row27
  · exact wit7_row28
  · exact wit7_row29
  · exact wit7_row30
  · exact wit7_row31

theorem full_39_7 : Full 39 7 := full_of_wit 39 7 (by norm_num)
    (fun b t => wit_39_7.getD (b * 128 + t) 0) (witOK_spec 39 7 _ wit7_all)

theorem rank_cutMat_39_7 : ∀ k ≥ 39, (cutMat k 7).rank = 2734 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_39_7 k hk
  simpa using this

end CutFolded
#print axioms CutFolded.full_39_7
#print axioms CutFolded.rank_cutMat_39_7
