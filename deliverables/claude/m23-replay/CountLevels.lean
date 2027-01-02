import Mathlib
import CountBound
import DensityCount
import CDef

/-!
Bridge CountBound.Missing (integers) <-> DensityCount.hit (naturals), and the counting lower bound
k*(m) >= d + c + 1 as a Lean theorem on the levels where the closed form of L exceeds d + c.
-/
namespace CountLevels
open CountBound DensityCount

theorem card_missing (m b : ℕ) :
    (Missing m b).card = ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ b))).card := by
  have hM : 0 < 2 ^ m := by positivity
  have : Missing m b = ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ b))).image (fun n : ℕ => (n : ℤ)) := by
    ext w
    simp only [Missing, Finset.mem_filter, Finset.mem_Ico, Finset.mem_image, Finset.mem_range]
    constructor
    · rintro ⟨⟨h0, h1⟩, hw⟩
      lift w to ℕ using h0
      refine ⟨w, ⟨by exact_mod_cast h1, ?_⟩, rfl⟩
      rw [mem_hit]
      rintro ⟨v, ⟨hv, hv3⟩, hvm⟩
      have hv1 : 1 ≤ v := by
        rcases Nat.eq_zero_or_pos v with h | h
        · exact absurd (h ▸ dvd_zero 3) hv3
        · exact h
      apply hw (v : ℤ) (by exact_mod_cast hv1) (by exact_mod_cast hv)
        (by intro h; apply hv3; omega)
      have hmod : w ≡ v [MOD 2 ^ m] := by
        have : w % 2 ^ m = w := Nat.mod_eq_of_lt (by exact_mod_cast h1)
        exact this.trans hvm.symm
      have := (Nat.modEq_iff_dvd).1 hmod
      push_cast at this
      exact this
    · rintro ⟨n, ⟨hn, hnh⟩, rfl⟩
      refine ⟨⟨by positivity, by exact_mod_cast hn⟩, ?_⟩
      intro x hx1 hx2 hx3 hdiv
      apply hnh
      rw [mem_hit]
      lift x to ℕ using (by omega)
      refine ⟨x, ⟨by exact_mod_cast hx2, ?_⟩, ?_⟩
      · intro h3; apply hx3; omega
      · have h1 : n ≡ x [MOD 2 ^ m] := by
          apply (Nat.modEq_iff_dvd).2
          push_cast
          exact hdiv
        have h3 : n % 2 ^ m = n := Nat.mod_eq_of_lt hn
        have h4 := h1.symm
        unfold Nat.ModEq at h4
        rw [h4]; exact h3
  rw [this, Finset.card_image_of_injective _ Nat.cast_injective]

/-- Counting lower bound, case 3^b <= 2^m (b = c-1 on levels where P <= M): L = M - 2*3^(b-1). -/
theorem counting_lower_le (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hP : 3 ^ b ≤ 2 ^ m) (hL : 2 ^ (m - 2) + b + 1 < 2 ^ m - 2 * 3 ^ (b - 1)) :
    ¬ Threshold.Full (2 ^ (m - 2) + b + 1) m := by
  apply count_lower m b hm hb1 hbd
  rw [card_missing]
  have e : 3 ^ b = 3 * 3 ^ (b - 1) := by
    obtain ⟨t, rfl⟩ : ∃ t, b = t + 1 := ⟨b - 1, by omega⟩
    simp [pow_succ]; ring
  have hsub : hit (2 ^ m) (3 ^ b) ⊆ Finset.range (2 ^ m) := by
    intro r hr
    rw [mem_hit] at hr
    obtain ⟨v, _, rfl⟩ := hr
    exact Finset.mem_range.2 (Nat.mod_lt _ (by positivity))
  have hcard : ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ b))).card = 2 ^ m - (hit (2 ^ m) (3 ^ b)).card := by
    rw [← Finset.sdiff_eq_filter, Finset.card_sdiff_of_subset hsub, Finset.card_range]
  have h5 := missed_le (2 ^ m) (3 ^ (b - 1)) (by omega)
  rw [← e] at h5
  omega

/-- Counting lower bound, case 2^m < 3^b < 2*2^m (levels where P > M): L = (M-1)/3 + M/3 + 1 - 3^(b-1). -/
theorem counting_lower_gt (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hP1 : 2 ^ m < 3 ^ b) (hP2 : 3 ^ b < 2 * 2 ^ m)
    (hL : 2 ^ (m - 2) + b + 1 < (2 ^ m - 1) / 3 + 2 ^ m / 3 + 1 - 3 ^ (b - 1)) :
    ¬ Threshold.Full (2 ^ (m - 2) + b + 1) m := by
  apply count_lower m b hm hb1 hbd
  rw [card_missing]
  have e : 3 ^ b = 3 * 3 ^ (b - 1) := by
    obtain ⟨t, rfl⟩ : ∃ t, b = t + 1 := ⟨b - 1, by omega⟩
    simp [pow_succ]; ring
  have h3 : ¬ 3 ∣ 2 ^ m := by
    intro h
    have := (Nat.Prime.dvd_of_dvd_pow Nat.prime_three h)
    omega
  have h5 := missed_card (2 ^ m) (3 ^ (b - 1)) h3 (by omega) (by omega)
  rw [← e] at h5
  omega

/-- Instances: first counting level m=5 (c=4, b=3, P=27<=32) and m=22 (c=15, b=14, P>M). -/
example : ¬ Threshold.Full (2 ^ (5 - 2) + 3 + 1) 5 :=
  counting_lower_le 5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example : ¬ Threshold.Full (2 ^ (22 - 2) + 14 + 1) 22 :=
  counting_lower_gt 22 14 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

#print axioms counting_lower_le
#print axioms counting_lower_gt

end CountLevels
