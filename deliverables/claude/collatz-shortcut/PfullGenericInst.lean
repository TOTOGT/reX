import Mathlib
import Label9
import PfullGeneric

/-! Instance check of the generic link: the m = 13, k = 1033 statement `not_pfull_13_1033` re-derived from
`not_pfull_of_missing` and `label9_missing`, without the per-m linking code of Label9. -/

set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection RecRank

theorem not_pfull_13_1033_generic :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 12)),
      ((3 : ZMod (2 ^ 12)) ^ b, t) ∈ PpN (2 ^ (12 + 1)) (2 ^ 12) (pow_dvd_pow 2 (Nat.le_succ 12)) (keysAt 1033 (12 + 1))) := by
  obtain ⟨t, ht, hmiss⟩ := label9_missing
  refine not_pfull_of_missing 12 1033 8 (t : ℤ) (by positivity) (by norm_num; exact_mod_cast ht) ?_ ?_
  · exact pow3_inj13
  · intro r r' h0 h1 h0' h1' hl hodd e1 e3
    have hle : odd (itin 1033 r) < 1034 := by
      have := OneZero.odd_le' (itin 1033 r); rw [itin_length] at this; omega
    have hlab : odd (itin 1033 r) % 1024 = 8 := pow3_lab13 _ hle (by norm_num at hl ⊢; exact hl)
    by_contra hne
    have hcase : (Tn 1033 r % 8192 = t ∧ Tn 1033 r' % 8192 = t + 4096) ∨
        (Tn 1033 r' % 8192 = t ∧ Tn 1033 r % 8192 = t + 4096) := by
      norm_num at e1 e3 hne ⊢
      omega
    rcases hcase with ⟨a, b⟩ | ⟨a, b⟩
    · exact hmiss r r' h0 h1 h0' h1' hlab hodd a b
    · exact hmiss r' r h0' h1' h0 h1 (by rw [hodd]; exact hlab) hodd.symm a b

end CutFolded
#print axioms CutFolded.not_pfull_13_1033_generic
#print axioms CutFolded.not_pfull_of_missing
