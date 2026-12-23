import Mathlib
import UpperGeneral

/-!
k*(m) := least k with `Full k m` (for m ≥ 5). Asymptotics: 2^(m-2) ≤ k*(m) ≤ 2^(m-2) + 4(m+1),
hence k*(m) / 2^(m-2) → 1.
-/
namespace Asymptotic
open Classical Filter Topology ThresholdC

noncomputable def kstar (m : ℕ) : ℕ :=
  if h : 5 ≤ m then Nat.find (⟨_, UpperGeneral.upper_general m h⟩ : ∃ k, Threshold.Full k m) else 0

lemma kstar_full (m : ℕ) (hm : 5 ≤ m) : Threshold.Full (kstar m) m := by
  unfold kstar; rw [dif_pos hm]
  exact Nat.find_spec (⟨_, UpperGeneral.upper_general m hm⟩ : ∃ k, Threshold.Full k m)

lemma kstar_le (m : ℕ) (hm : 5 ≤ m) : kstar m ≤ 2 ^ (m - 2) + 4 * cc m - 3 := by
  unfold kstar; rw [dif_pos hm]
  exact Nat.find_min' (⟨_, UpperGeneral.upper_general m hm⟩ : ∃ k, Threshold.Full k m)
    (UpperGeneral.upper_general m hm)

lemma kstar_ge (m : ℕ) (hm : 5 ≤ m) : 2 ^ (m - 2) + cc m ≤ kstar m :=
  lower_general m _ hm (kstar_full m hm)

lemma cc_le (m : ℕ) (hm : 1 ≤ m) : cc m ≤ m + 1 := by
  have hmin := cc_min m (cc m - 1) (by have := cc_ge_two m hm; omega)
  have h2 : 2 ^ (cc m - 1) ≤ 3 ^ (cc m - 1) := Nat.pow_le_pow_left (by norm_num) _
  by_contra h
  have : 2 ^ (m + 1) ≤ 2 ^ (cc m - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  omega

/-- Two-sided bound. -/
theorem kstar_bounds (m : ℕ) (hm : 5 ≤ m) :
    2 ^ (m - 2) ≤ kstar m ∧ kstar m ≤ 2 ^ (m - 2) + 4 * (m + 1) := by
  have h1 := kstar_ge m hm
  have h2 := kstar_le m hm
  have h3 := cc_le m (by omega)
  have h4 := cc_ge_two m (by omega)
  have h5 : 0 < 2 ^ (m - 2) := by positivity
  generalize 2 ^ (m - 2) = D at *
  constructor <;> omega

lemma tendsto_aux : Tendsto (fun m : ℕ => (16 : ℝ) * ((m : ℝ) + 1) / 2 ^ m) atTop (𝓝 0) := by
  have h1 : Tendsto (fun n : ℕ => (n : ℝ) ^ 1 / 2 ^ n) atTop (𝓝 0) :=
    tendsto_pow_const_div_const_pow_of_one_lt 1 (by norm_num)
  have h2 : Tendsto (fun n : ℕ => (1 : ℝ) / 2 ^ n) atTop (𝓝 0) := by
    simp only [one_div]
    exact (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 2)).inv_tendsto_atTop
  have h3 : Tendsto (fun n : ℕ => 16 * (((n : ℝ) ^ 1 / 2 ^ n) + 1 / 2 ^ n)) atTop (𝓝 (16 * (0 + 0))) :=
    (h1.add h2).const_mul 16
  rw [add_zero, mul_zero] at h3
  refine h3.congr (fun n => ?_)
  field_simp

/-- The leading term: k*(m) / 2^(m-2) → 1. -/
theorem kstar_asymptotic : Tendsto (fun m : ℕ => (kstar m : ℝ) / 2 ^ (m - 2)) atTop (𝓝 1) := by
  have hup : Tendsto (fun m : ℕ => 1 + (16 : ℝ) * ((m : ℝ) + 1) / 2 ^ m) atTop (𝓝 1) := by
    simpa using tendsto_const_nhds.add tendsto_aux
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
  · filter_upwards [eventually_ge_atTop 5] with m hm
    have hb := (kstar_bounds m hm).1
    have hpos : (0 : ℝ) < 2 ^ (m - 2) := by positivity
    rw [le_div_iff₀ hpos, one_mul]
    exact_mod_cast hb
  · filter_upwards [eventually_ge_atTop 5] with m hm
    have hb := (kstar_bounds m hm).2
    have hpos : (0 : ℝ) < 2 ^ (m - 2) := by positivity
    rw [div_le_iff₀ hpos]
    obtain ⟨j, rfl⟩ : ∃ j, m = j + 2 := ⟨m - 2, by omega⟩
    have hb' : (kstar (j + 2) : ℝ) ≤ 2 ^ j + 4 * ((j + 2 : ℕ) + 1) := by
      have : kstar (j + 2) ≤ 2 ^ (j + 2 - 2) + 4 * (j + 2 + 1) := hb
      simp only [Nat.add_sub_cancel] at this
      exact_mod_cast this
    simp only [Nat.add_sub_cancel]
    have e : (2 : ℝ) ^ (j + 2) = 4 * 2 ^ j := by ring
    rw [e]
    have : (16 : ℝ) * (((j + 2 : ℕ) : ℝ) + 1) / (4 * 2 ^ j) * 2 ^ j = 4 * (((j + 2 : ℕ) : ℝ) + 1) := by
      field_simp; ring
    calc (kstar (j + 2) : ℝ) ≤ 2 ^ j + 4 * (((j + 2 : ℕ) : ℝ) + 1) := hb'
      _ = (1 + 16 * (((j + 2 : ℕ) : ℝ) + 1) / (4 * 2 ^ j)) * 2 ^ j := by
        rw [add_mul, one_mul, this]

end Asymptotic
