import Mathlib
import CutMatWit8Base
import CutMatWit8R0
import CutMatWit8R1
import CutMatWit8R2
import CutMatWit8R3
import CutMatWit8R4
import CutMatWit8R5
import CutMatWit8R6
import CutMatWit8R7
import CutMatWit8R8
import CutMatWit8R9
import CutMatWit8R10
import CutMatWit8R11
import CutMatWit8R12
import CutMatWit8R13
import CutMatWit8R14
import CutMatWit8R15
namespace CutFolded
open ShortcutSelection

theorem P8_all : ∀ b < 64, ∀ t < 256, P8 (wit8_all.getD b []) b t := by
  intro b hb
  interval_cases b
  · exact P8_b0
  · exact P8_b1
  · exact P8_b2
  · exact P8_b3
  · exact P8_b4
  · exact P8_b5
  · exact P8_b6
  · exact P8_b7
  · exact P8_b8
  · exact P8_b9
  · exact P8_b10
  · exact P8_b11
  · exact P8_b12
  · exact P8_b13
  · exact P8_b14
  · exact P8_b15
  · exact P8_b16
  · exact P8_b17
  · exact P8_b18
  · exact P8_b19
  · exact P8_b20
  · exact P8_b21
  · exact P8_b22
  · exact P8_b23
  · exact P8_b24
  · exact P8_b25
  · exact P8_b26
  · exact P8_b27
  · exact P8_b28
  · exact P8_b29
  · exact P8_b30
  · exact P8_b31
  · exact P8_b32
  · exact P8_b33
  · exact P8_b34
  · exact P8_b35
  · exact P8_b36
  · exact P8_b37
  · exact P8_b38
  · exact P8_b39
  · exact P8_b40
  · exact P8_b41
  · exact P8_b42
  · exact P8_b43
  · exact P8_b44
  · exact P8_b45
  · exact P8_b46
  · exact P8_b47
  · exact P8_b48
  · exact P8_b49
  · exact P8_b50
  · exact P8_b51
  · exact P8_b52
  · exact P8_b53
  · exact P8_b54
  · exact P8_b55
  · exact P8_b56
  · exact P8_b57
  · exact P8_b58
  · exact P8_b59
  · exact P8_b60
  · exact P8_b61
  · exact P8_b62
  · exact P8_b63

theorem full_71_8 : Full 71 8 := full_of_wit8 71 8 (by norm_num)
    (fun b t => (wit8_all.getD b []).getD t 0) (by
      intro b hb t ht
      have hb' : b < 64 := by simpa [Sharp.ordL] using hb
      exact P8_all b hb' t (by simpa using ht))

theorem rank_cutMat_71_8 : ∀ k ≥ 71, (cutMat k 8).rank = 10926 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_71_8 k hk
  simpa using this

end CutFolded
#print axioms CutFolded.full_71_8
#print axioms CutFolded.rank_cutMat_71_8
