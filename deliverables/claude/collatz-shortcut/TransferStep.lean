import Mathlib
import ShortcutSelection
import CutMatFolded

/-!
One extension step of the all-odd transfer lemma.  Given a witness `r < 2^a` with `c` odd steps and
endpoint `t`, and `e < 2^L` with `t + 3^c e + 1 = 2^L u`, the start `s = r + 2^a e < 2^(a+L)` has
`c + L` odd steps in its first `a+L` steps and `T^(a+L) s = 3^L u - 1`.
-/
namespace TransferStep
open ShortcutSelection

lemma Tn_add' (a L : ℕ) (x : ℤ) : Tn (a + L) x = Tn L (Tn a x) := by
  induction a generalizing x with
  | zero => simp [Tn]
  | succ a ih =>
    rw [show a + 1 + L = (a + L) + 1 by ring]
    show Tn (a + L) (T x) = Tn L (Tn a (T x))
    exact ih (T x)

lemma T_allodd_step (L : ℕ) (u : ℤ) : T (2 ^ (L + 1) * u - 1) = 3 * (2 ^ L * u) - 1 := by
  have e : (2:ℤ) ^ (L + 1) * u = 2 * (2 ^ L * u) := by ring
  rw [e]
  have hodd : (2 * (2 ^ L * u) - 1) % 2 = 1 := by omega
  have h := T_odd hodd
  linarith

lemma par_allodd_head (L : ℕ) (u : ℤ) : par (2 ^ (L + 1) * u - 1) = true := by
  have e : (2:ℤ) ^ (L + 1) * u = 2 * (2 ^ L * u) := by ring
  rw [e]; unfold par
  have hodd : (2 * (2 ^ L * u) - 1) % 2 = 1 := by omega
  simp [hodd]

lemma odd_itin_allodd (L : ℕ) : ∀ u : ℤ, odd (itin L (2 ^ L * u - 1)) = L := by
  induction L with
  | zero => intro u; simp [itin, odd]
  | succ L ih =>
    intro u
    rw [itin, par_allodd_head, T_allodd_step, show (3:ℤ) * (2 ^ L * u) = 2 ^ L * (3 * u) by ring]
    simp [odd, ih (3 * u)]
    omega

lemma Tn_allodd (L : ℕ) : ∀ u : ℤ, Tn L (2 ^ L * u - 1) = 3 ^ L * u - 1 := by
  induction L with
  | zero => intro u; simp [Tn]
  | succ L ih =>
    intro u
    have : Tn (L + 1) (2 ^ (L + 1) * u - 1) = Tn L (T (2 ^ (L + 1) * u - 1)) := rfl
    rw [this, T_allodd_step, show (3:ℤ) * (2 ^ L * u) = 2 ^ L * (3 * u) by ring, ih (3 * u)]
    ring

theorem step (a c L : ℕ) (r t : ℤ) (hr0 : 0 ≤ r) (hr1 : r < 2 ^ a)
    (hc : odd (itin a r) = c) (ht : Tn a r = t) (e : ℕ) (he : e < 2 ^ L) (u : ℤ)
    (hu : t + 3 ^ c * (e : ℤ) + 1 = 2 ^ L * u) :
    0 ≤ r + 2 ^ a * (e : ℤ) ∧ r + 2 ^ a * (e : ℤ) < 2 ^ (a + L) ∧
    odd (itin (a + L) (r + 2 ^ a * (e : ℤ))) = c + L ∧
    Tn (a + L) (r + 2 ^ a * (e : ℤ)) = 3 ^ L * u - 1 := by
  have hTa : Tn a (r + 2 ^ a * (e : ℤ)) = 2 ^ L * u - 1 := by
    rw [CutFolded.Tn_add_mul, hc, ht]; linarith
  refine ⟨by positivity, ?_, ?_, ?_⟩
  · have h2 : (e : ℤ) + 1 ≤ 2 ^ L := by exact_mod_cast he
    have hp : (0:ℤ) < 2 ^ a := by positivity
    calc r + 2 ^ a * (e : ℤ) < 2 ^ a + 2 ^ a * (e : ℤ) := by linarith
      _ = 2 ^ a * ((e : ℤ) + 1) := by ring
      _ ≤ 2 ^ a * 2 ^ L := by exact mul_le_mul_of_nonneg_left h2 hp.le
      _ = 2 ^ (a + L) := by ring
  · rw [itin_append, CutFolded.itin_add_mul, hTa, odd_append_eq, hc, odd_itin_allodd]
  · rw [Tn_add', hTa, Tn_allodd]
where
  odd_append_eq : ∀ (x y : List Bool), odd (x ++ y) = odd x + odd y := by
    intro x y
    induction x with
    | nil => simp [odd]
    | cons c x ih => simp [odd, ih]; omega

end TransferStep
