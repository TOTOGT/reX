import Mathlib
import ShortcutSelection

/-!
Fact A: for `0 ≤ r < 2^k` with `b` odd steps among the first `k`, `T^k r ≤ 3^b - 1`.
Proof by induction on `k`: write `r = a + 2^k e` with `e ∈ {0,1}`, use the shift rule
`T^k(a + 2^k) = T^k a + 3^b`, then split on the parity of the last step.
-/
namespace TnUpperBound
open ShortcutSelection

lemma Tn_succ_right (k : ℕ) (x : ℤ) : Tn (k + 1) x = T (Tn k x) := by
  induction k generalizing x with
  | zero => simp [Tn]
  | succ k ih => rw [show Tn (k + 1 + 1) x = Tn (k + 1) (T x) from rfl, ih]; rfl

lemma odd_append (u v : List Bool) : odd (u ++ v) = odd u + odd v := by
  induction u with
  | nil => simp [odd]
  | cons c u ih => simp [odd, ih]; omega

lemma odd_single (c : Bool) : odd [c] = if c then 1 else 0 := by simp [odd]

/-- One step: if `y ≤ 2·3^b - 1` (with `y ≥ 0`), then `T y ≤ 3^(b + [par y]) - 1`. -/
lemma step_bound (y : ℤ) (B : ℤ) (hB : 1 ≤ B) (hy0 : 0 ≤ y) (hy : y ≤ 2 * B - 1) :
    (par y = false → T y ≤ B - 1) ∧ (par y = true → T y ≤ 3 * B - 1) := by
  constructor
  · intro h
    have h2 : y % 2 = 0 := by unfold par at h; simpa using h
    have := T_even h2
    omega
  · intro h
    have h2 : y % 2 = 1 := by unfold par at h; simpa using h
    have := T_odd h2
    omega

theorem Tn_le (k : ℕ) : ∀ r : ℤ, 0 ≤ r → r < 2 ^ k → Tn k r ≤ 3 ^ (odd (itin k r)) - 1 := by
  induction k with
  | zero =>
    intro r h0 h1
    have : r = 0 := by simpa using (by omega : r = 0)
    subst this; simp [Tn, itin, odd]
  | succ k ih =>
    intro r h0 h1
    have hp : (0:ℤ) < 2 ^ k := by positivity
    have hp2 : (2:ℤ) ^ (k + 1) = 2 * 2 ^ k := by ring
    obtain ⟨a, e, ha0, ha1, he, hr⟩ : ∃ a e : ℤ, 0 ≤ a ∧ a < 2 ^ k ∧ (e = 0 ∨ e = 1) ∧ r = a + 2 ^ k * e := by
      by_cases hlt : r < 2 ^ k
      · exact ⟨r, 0, h0, hlt, Or.inl rfl, by ring⟩
      · exact ⟨r - 2 ^ k, 1, by omega, by omega, Or.inr rfl, by ring⟩
    have iha := ih a ha0 ha1
    set b := odd (itin k a) with hb
    have hB : (1:ℤ) ≤ 3 ^ b := one_le_pow₀ (by norm_num)
    have hit : itin k r = itin k a := by
      rcases he with rfl | rfl
      · simp [hr]
      · rw [hr, itin_eq_iff_dvd]; simp
    have hTn : Tn k r = Tn k a + 3 ^ b * e := by
      rcases he with rfl | rfl
      · simp [hr]
      · have := Tn_add_pow k a; rw [hr]; simpa [hb] using this
    have hy0 : 0 ≤ Tn k r := by
      -- nonnegativity: T preserves nonnegativity
      have hnn : ∀ (n : ℕ) (x : ℤ), 0 ≤ x → 0 ≤ Tn n x := by
        intro n
        induction n with
        | zero => intro x hx; simpa [Tn] using hx
        | succ n ihn =>
          intro x hx
          have hTx : 0 ≤ T x := by
            unfold T; split_ifs <;> omega
          exact ihn (T x) hTx
      exact hnn k r h0
    have hy : Tn k r ≤ 2 * 3 ^ b - 1 := by
      rw [hTn]; rcases he with rfl | rfl <;> simp <;> linarith
    obtain ⟨hf, ht⟩ := step_bound (Tn k r) (3 ^ b) hB hy0 hy
    rw [itin_succ, odd_append, odd_single, hit, ← hb, Tn_succ_right]
    cases hc : par (Tn k r)
    · simpa using hf hc
    · have := ht hc
      simpa [pow_succ] using (by linarith : T (Tn k r) ≤ 3 ^ b * 3 - 1)

end TnUpperBound
