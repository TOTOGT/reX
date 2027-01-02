import Mathlib
import CutMatPersist
import CutMatWit8Base

/-! Split replay of CutMatWit9: Full 136 9. P9 / witness tables as in gen_wit9.py; rows are checked in files R0.. by `decide +kernel`. -/
namespace CutFolded
open ShortcutSelection

def P9 (L : List ℤ) (b t : ℕ) : Prop := 0 ≤ L.getD t 0 ∧ L.getD t 0 < 2 ^ 136 ∧
      ((Tn 136 (L.getD t 0) : ℤ) : ZMod (2 ^ 9)) = (t : ZMod (2 ^ 9)) ∧
      (3 : ZMod (2 ^ 9)) ^ (odd (itin 136 (L.getD t 0))) = 3 ^ b

instance (L : List ℤ) (b t : ℕ) : Decidable (P9 L b t) := by unfold P9; infer_instance

theorem chunks4 (Q : ℕ → Prop) (h0 : ∀ t < 128, Q t) (h1 : ∀ t < 128, Q (t + 128 * 1))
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
