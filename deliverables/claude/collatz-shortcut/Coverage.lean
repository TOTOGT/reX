import Mathlib
import ShortcutSelection
import Attain
import TransferLemma

/-!
Unconditional coverage of the middle slope classes. If 3^c ≥ 2·2^m then for every b ≥ c and every
z ≥ 3c-2, every residue w mod 2^m is attained as T^(b+z) s mod 2^m by some start s < 2^(b+z) with
exactly b odd steps among the first b+z steps. Combines `Attain.linear_attainment` (k = 4c-2),
the all-odd transfer lemma, and persistence r ↦ 2r for extra even steps.
-/
namespace Coverage
open ShortcutSelection

theorem coverage (m c b z : ℕ) (hc : 1 ≤ c) (hP : 2 * 2 ^ m ≤ 3 ^ c) (hb : c ≤ b)
    (hz : 3 * c - 2 ≤ z) (w : ℤ) :
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (b + z) ∧ odd (itin (b + z) s) = b ∧
      (Tn (b + z) s - w) % (2 ^ m : ℤ) = 0 := by
  have hmono : Attain.Att (4 * c - 2 + (z - (3 * c - 2))) c :=
    Attain.att_mono _ (Attain.linear_attainment c hc)
  obtain ⟨s, s0, s1, so, st⟩ :=
    TransferLemma.transfer (4 * c - 2 + (z - (3 * c - 2))) c (b - c) m hc hP hmono w
  have e : 4 * c - 2 + (z - (3 * c - 2)) + (b - c) = b + z := by omega
  have e2 : c + (b - c) = b := by omega
  rw [e] at s1 so st
  rw [e2] at so
  exact ⟨s, s0, s1, so, st⟩


/-- General form: from attainment `Att a c` (any depth a ≥ c, e.g. the true first full attainment of
V_c), all slope classes with b ≥ c and at least a - c zero steps are full mod 2^m. -/
theorem coverage_gen (m a c b z : ℕ) (hc : 1 ≤ c) (hP : 2 * 2 ^ m ≤ 3 ^ c)
    (hatt : Attain.Att a c) (hca : c ≤ a) (hb : c ≤ b) (hz : a - c ≤ z) (w : ℤ) :
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (b + z) ∧ odd (itin (b + z) s) = b ∧
      (Tn (b + z) s - w) % (2 ^ m : ℤ) = 0 := by
  have hmono : Attain.Att (a + (z - (a - c))) c := Attain.att_mono _ hatt
  obtain ⟨s, s0, s1, so, st⟩ :=
    TransferLemma.transfer (a + (z - (a - c))) c (b - c) m hc hP hmono w
  have e : a + (z - (a - c)) + (b - c) = b + z := by omega
  have e2 : c + (b - c) = b := by omega
  rw [e] at s1 so st
  rw [e2] at so
  exact ⟨s, s0, s1, so, st⟩

end Coverage
