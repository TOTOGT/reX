import Mathlib
import ShortcutSelection
import PiLawBridge
import RamanujanJordan.RateSandwich

/-!
# Block total variation and the stated enclosure of the normalised maximum

The chapter in `ch7-collatz-release-candidate.zip` (public, root of `TOTOGT/reX` main) states, for
`c_a = 2^a * Mmax a`, four facts whose Lean proofs live in a private workspace (source pending):
* `c_a` is nondecreasing with limit `C∞` (`PeakLimit.exists_limit`), hence `c_a ≤ C∞`;
* `1.462 ≤ C∞ ≤ 1.497` (`PeakEnc.C_enclosure`);
* `0 ≤ C∞ - 2^n Mmax n ≤ (27/100)(1411/1500)^(n+1)` for `n ≥ 8` (`PeakSpeed.normalized_speed`);
* the maximum of `piLaw a` is attained at the residue `-1` for `a ≥ 1` (`PeakMax.max_at_neg_one`).

They are NOT proved here. They enter only as the hypotheses of the structure `StatedFacts`, copied from
the chapter text, so every theorem below is conditional on exactly those four statements and on nothing
else from the private workspace.
-/

open RamanujanJordan RamanujanJordan.CollatzTower

namespace EnclosureBridge

/-- Exactly the statements of the chapter, as hypotheses (private proofs, source pending). -/
structure StatedFacts (C : ℝ) : Prop where
  le_limit : ∀ a : ℕ, 2 ^ a * RateSandwich.Mmax a ≤ C
  enclosure : (1462 / 1000 : ℝ) ≤ C ∧ C ≤ 1497 / 1000
  speed : ∀ n : ℕ, 8 ≤ n → C - 2 ^ n * RateSandwich.Mmax n ≤ (27 / 100) * (1411 / 1500) ^ (n + 1)
  max_at_neg_one : ∀ a : ℕ, 1 ≤ a → RateSandwich.piLaw a (-1) = RateSandwich.Mmax a

/-- Window frequency of the residue `z` among `T^n x`, `x` in a window of `2^n` integers. -/
noncomputable def freq (a : ℕ) (z : ZMod (3 ^ a)) (N : ℤ) (n : ℕ) : ℝ :=
  (1 / 2 ^ n) * (((Finset.Ico N (N + 2 ^ n)).filter
        (fun x => (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a)) = z)).card : ℝ)

/-- Binomial tail from block total variation. -/
noncomputable def tail (a n : ℕ) : ℝ := (1 / 2 ^ n) * ∑ j ∈ Finset.range a, (Nat.choose n j : ℝ)

theorem freq_abs_le (a : ℕ) (z : ZMod (3 ^ a)) (N : ℤ) (n : ℕ) :
    |freq a z N n - RateSandwich.piLaw a z| ≤ tail a n := by
  classical
  have h := PiLawBridge.block_tv_piLaw a (fun y => if y = z then 1 else 0)
    (fun y => by split_ifs <;> norm_num) (fun y => by split_ifs <;> norm_num) N n
  have e1 : ∑ x ∈ Finset.Ico N (N + 2 ^ n),
      (fun y : ZMod (3 ^ a) => if y = z then (1:ℝ) else 0) (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a))
      = (((Finset.Ico N (N + 2 ^ n)).filter
        (fun x => (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a)) = z)).card : ℝ) := by
    simp [Finset.sum_boole]
  have e2 : ∑ y, RateSandwich.piLaw a y * (fun y : ZMod (3 ^ a) => if y = z then (1:ℝ) else 0) y
      = RateSandwich.piLaw a z := by simp
  rw [e1, e2] at h
  exact h

/-- Upper bound for every residue: `freq ≤ 1.497 * 2^{-a} + tail`. -/
theorem freq_le_enclosure {C : ℝ} (hC : StatedFacts C) (a : ℕ) (z : ZMod (3 ^ a)) (N : ℤ) (n : ℕ) :
    freq a z N n ≤ (1497 / 1000) * (1 / 2) ^ a + tail a n := by
  have h1 := (abs_le.1 (freq_abs_le a z N n)).2
  have h2 := RateSandwich.le_Mmax a z
  have h3 := hC.le_limit a
  have h4 := hC.enclosure.2
  have hp : (0:ℝ) < (1 / 2) ^ a := by positivity
  have e : (2:ℝ) ^ a * (1 / 2) ^ a = 1 := by rw [← mul_pow]; norm_num
  have : RateSandwich.Mmax a ≤ (1497 / 1000) * (1 / 2) ^ a := by
    have : RateSandwich.Mmax a ≤ C * (1 / 2) ^ a := by
      have := mul_le_mul_of_nonneg_right h3 hp.le
      calc RateSandwich.Mmax a = 2 ^ a * RateSandwich.Mmax a * (1 / 2) ^ a := by
            rw [mul_comm ((2:ℝ) ^ a), mul_assoc, e, mul_one]
        _ ≤ C * (1 / 2) ^ a := this
    calc _ ≤ C * (1 / 2) ^ a := this
      _ ≤ _ := mul_le_mul_of_nonneg_right h4 hp.le
  linarith

/-- Lower bound at the maximal residue `-1` for `a ≥ 8`:
`freq ≥ (1.462 - (27/100)(1411/1500)^{a+1}) * 2^{-a} - tail`. -/
theorem freq_neg_one_ge {C : ℝ} (hC : StatedFacts C) (a : ℕ) (ha : 8 ≤ a) (N : ℤ) (n : ℕ) :
    ((1462 / 1000) - (27 / 100) * (1411 / 1500) ^ (a + 1)) * (1 / 2) ^ a - tail a n
      ≤ freq a (-1) N n := by
  have h1 := (abs_le.1 (freq_abs_le a (-1) N n)).1
  have h2 := hC.max_at_neg_one a (by omega)
  have h3 := hC.speed a ha
  have h4 := hC.enclosure.1
  have hp : (0:ℝ) < (1 / 2) ^ a := by positivity
  have e : (2:ℝ) ^ a * (1 / 2) ^ a = 1 := by rw [← mul_pow]; norm_num
  have hM : ((1462 / 1000) - (27 / 100) * (1411 / 1500) ^ (a + 1)) * (1 / 2) ^ a
      ≤ RateSandwich.Mmax a := by
    have h5 : (1462 / 1000 : ℝ) - (27 / 100) * (1411 / 1500) ^ (a + 1) ≤ 2 ^ a * RateSandwich.Mmax a := by
      linarith
    have := mul_le_mul_of_nonneg_right h5 hp.le
    calc _ ≤ 2 ^ a * RateSandwich.Mmax a * (1 / 2) ^ a := this
      _ = RateSandwich.Mmax a := by rw [mul_comm ((2:ℝ) ^ a), mul_assoc, e, mul_one]
  rw [h2] at h1
  linarith

end EnclosureBridge

