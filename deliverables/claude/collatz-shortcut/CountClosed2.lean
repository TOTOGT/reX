import Mathlib
import CountClosed

/-!
Closed form of #Missing when 3^b > 2^m (and 3^b < 2·2^m): the missed residues are exactly the
multiples of 3 in [P - M, M), so #Missing = (M-1)/3 + M/3 - P/3 + 1 (integer divisions), P = 3^b, M = 2^m.
-/
namespace CountClosed2
open CountBound CountClosed

theorem missing_set (m b : ℕ) (hb : 1 ≤ b) (hP1 : (2 : ℤ) ^ m < 3 ^ b) (hP2 : (3 : ℤ) ^ b < 2 * 2 ^ m) :
    Missing m b = ((Finset.Ico ((3 : ℤ) ^ b - 2 ^ m) (2 ^ m)).filter (fun w => w % 3 = 0)) := by
  have hM3 : (2 : ℤ) ^ m % 3 ≠ 0 := by
    have := LowerBound.two_pow_mod3 m; omega
  have hP3 : (3 : ℤ) ^ b % 3 = 0 := by
    obtain ⟨j, rfl⟩ : ∃ j, b = j + 1 := ⟨b - 1, by omega⟩
    rw [pow_succ]; omega
  ext w
  simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
  generalize (2 : ℤ) ^ m = M at *
  generalize (3 : ℤ) ^ b = P at *
  constructor
  · rintro ⟨hw, hx⟩
    refine ⟨⟨?_, hw.2⟩, ?_⟩
    · by_contra hlt
      have hw3 : w % 3 = 0 := by
        by_contra h3
        exact hx w (by omega) (by omega) h3 (by simp)
      exact hx (w + M) (by omega) (by omega) (by omega) (by simp)
    · by_contra h3
      exact hx w (by omega) (by omega) h3 (by simp)
  · rintro ⟨⟨hlo, hhi⟩, h3⟩
    refine ⟨⟨by omega, hhi⟩, fun x hx1 hx2 hx3 hdv => ?_⟩
    obtain ⟨c, hc⟩ := hdv
    have hc0 : c = 0 ∨ c = 1 := by
      have h1 : -1 < c := by nlinarith
      have h2 : c < 2 := by nlinarith
      omega
    rcases hc0 with rfl | rfl <;> omega

theorem card_missing2 (m b : ℕ) (hb : 1 ≤ b) (hP1 : (2 : ℤ) ^ m < 3 ^ b)
    (hP2 : (3 : ℤ) ^ b < 2 * 2 ^ m) :
    ((Missing m b).card : ℤ) = ((2 : ℤ) ^ m - 1) / 3 + 2 ^ m / 3 - 3 ^ (b - 1) + 1 := by
  rw [missing_set m b hb hP1 hP2]
  obtain ⟨j, rfl⟩ : ∃ j, b = j + 1 := ⟨b - 1, by omega⟩
  have hq : (3 : ℤ) ^ (j + 1) = 3 * 3 ^ j := by ring
  simp only [Nat.add_sub_cancel]
  rw [hq] at hP1 hP2 ⊢
  generalize (2 : ℤ) ^ m = M at *
  generalize (3 : ℤ) ^ j = q at *
  have himg : (Finset.Ico (3 * q - M) M).filter (fun w => w % 3 = 0) =
      (Finset.Ico (q - M / 3) ((M - 1) / 3 + 1)).image (fun t => 3 * t) := by
    ext w
    simp only [Finset.mem_filter, Finset.mem_Ico, Finset.mem_image]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      exact ⟨w / 3, ⟨by omega, by omega⟩, by omega⟩
    · rintro ⟨t, ⟨h1, h2⟩, rfl⟩
      exact ⟨⟨by omega, by omega⟩, by omega⟩
  rw [himg, Finset.card_image_of_injective _ (fun a b h => by simpa using h), Int.card_Ico]
  have : 0 ≤ (M - 1) / 3 + 1 - (q - M / 3) := by omega
  rw [Int.toNat_of_nonneg this]
  ring

theorem lower_closed2 (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hP1 : (2 : ℤ) ^ m < 3 ^ b) (hP2 : (3 : ℤ) ^ b < 2 * 2 ^ m)
    (h : ((2 ^ (m - 2) + b + 1 : ℕ) : ℤ) < ((2 : ℤ) ^ m - 1) / 3 + 2 ^ m / 3 - 3 ^ (b - 1) + 1) :
    ¬ Threshold.Full (2 ^ (m - 2) + b + 1) m := by
  apply count_lower m b hm hb1 hbd
  have := card_missing2 m b hb1 hP1 hP2
  omega

/-- m = 22 (ChatGPT's reported case, M < P < 2M): Full fails at level 2^20 + 15, so
k*(22) ≥ 2^20 + 16 = 1048592 = d + c + 1 with c = 15. -/
theorem m22_lower : ¬ Threshold.Full (2 ^ 20 + 14 + 1) 22 := by
  have h := lower_closed2 22 14 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  simpa using h

end CountClosed2
