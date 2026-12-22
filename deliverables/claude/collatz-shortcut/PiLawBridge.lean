import Mathlib
import ShortcutSelection
import RamanujanJordan.RateSandwich

/-!
# Bridge: block total variation and the public stationary law `piLaw`

Connects `ShortcutSelection.block_tv` to `RamanujanJordan.RateSandwich.piLaw` and `Mmax`
(public repository TOTOGT/Collatz-Spectral-Geometry, commit a51b94a).
Only public statements are used; the exact exponential constants of the private workspace are not.
-/

open RamanujanJordan RamanujanJordan.CollatzTower RamanujanJordan.HalvingTower

namespace PiLawBridge

lemma stp_false (a : ℕ) (y : ZMod (3 ^ a)) :
    ShortcutSelection.stp (half a) false y = A a y := rfl

lemma stp_true (a : ℕ) (y : ZMod (3 ^ a)) :
    ShortcutSelection.stp (half a) true y = B a y := rfl

/-- Block total variation against the public stationary law. -/
theorem block_tv_piLaw (a : ℕ) (g : ZMod (3 ^ a) → ℝ) (hg0 : ∀ y, 0 ≤ g y) (hg1 : ∀ y, g y ≤ 1)
    (N : ℤ) (n : ℕ) :
    |(1 / 2 ^ n) * ∑ x ∈ Finset.Ico N (N + 2 ^ n), g (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a))
        - ∑ y, RateSandwich.piLaw a y * g y|
      ≤ (1 / 2 ^ n) * ∑ j ∈ Finset.range a, (Nat.choose n j : ℝ) := by
  refine ShortcutSelection.block_tv (half a) (half_spec a) (RateSandwich.piLaw a)
    (RateSandwich.piLaw_nonneg a) (RateSandwich.piLaw_mass a) ?_ g hg0 hg1 N n
  intro h
  simpa [stp_false, stp_true] using RateSandwich.piLaw_stat a h

/-- Frequency of a residue `z` mod `3^a` among the endpoints `T^n x` over a window of `2^n` consecutive
integers is at most `Mmax a` plus the binomial tail. -/
theorem window_residue_freq_le (a : ℕ) (z : ZMod (3 ^ a)) (N : ℤ) (n : ℕ) :
    (1 / 2 ^ n) * (((Finset.Ico N (N + 2 ^ n)).filter
        (fun x => (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a)) = z)).card : ℝ)
      ≤ RateSandwich.Mmax a + (1 / 2 ^ n) * ∑ j ∈ Finset.range a, (Nat.choose n j : ℝ) := by
  classical
  have h := block_tv_piLaw a (fun y => if y = z then 1 else 0) (fun y => by split_ifs <;> norm_num)
    (fun y => by split_ifs <;> norm_num) N n
  have e1 : ∑ x ∈ Finset.Ico N (N + 2 ^ n),
      (fun y : ZMod (3 ^ a) => if y = z then (1:ℝ) else 0) (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a))
      = (((Finset.Ico N (N + 2 ^ n)).filter
        (fun x => (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ a)) = z)).card : ℝ) := by
    simp [Finset.sum_boole]
  have e2 : ∑ y, RateSandwich.piLaw a y * (fun y : ZMod (3 ^ a) => if y = z then (1:ℝ) else 0) y
      = RateSandwich.piLaw a z := by simp
  rw [e1, e2] at h
  have := (abs_le.1 h).2
  have hm := RateSandwich.le_Mmax a z
  linarith

/-- With the public exponential bound `Mmax (a+2) ≤ (22/63)(11/21)^a`. -/
theorem window_residue_freq_le' (a : ℕ) (z : ZMod (3 ^ (a + 2))) (N : ℤ) (n : ℕ) :
    (1 / 2 ^ n) * (((Finset.Ico N (N + 2 ^ n)).filter
        (fun x => (((ShortcutSelection.Tn n x : ℤ)) : ZMod (3 ^ (a + 2))) = z)).card : ℝ)
      ≤ (22 / 63) * (11 / 21) ^ a + (1 / 2 ^ n) * ∑ j ∈ Finset.range (a + 2), (Nat.choose n j : ℝ) := by
  have := window_residue_freq_le (a + 2) z N n
  have hu := RateSandwich.upper_bound a
  linarith

end PiLawBridge

#print axioms PiLawBridge.block_tv_piLaw
#print axioms PiLawBridge.window_residue_freq_le
#print axioms PiLawBridge.window_residue_freq_le'
