import Mathlib
import ComplementLower

namespace ComplementLowerInst
open ComplementLower CountBound ShortcutSelection
open Classical


/-- m = 4: key (odd count ≡ 3 mod 4, endpoint ≡ 15 mod 2^4) is not attained at depth 8 = d + c. -/
theorem lower_m4 : ¬ Threshold.Full 8 4 := by
  have hu : (2 : ℤ) ^ (8 + 4) ∣ (3875 : ℤ) * 3 ^ (8 - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < 1 → ∀ i : ℕ, i < 1024 → 1024 * q + i < 8 →
      ¬ (0 < (-((3875 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (8 - 1 - (1024 * q + i)) - 2 ^ 8 * (15 + 1)))) % 2 ^ (8 + 4) ∧
      (-((3875 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (8 - 1 - (1024 * q + i)) - 2 ^ 8 * (15 + 1)))) % 2 ^ (8 + 4) ≤ 2 ^ 8) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < 8 → ¬ (0 < (-((3875 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (8 - 1 - j) - 2 ^ 8 * (15 + 1)))) % 2 ^ (8 + 4) ∧
      (-((3875 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (8 - 1 - j) - 2 ^ 8 * (15 + 1)))) % 2 ^ (8 + 4) ≤ 2 ^ 8) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key 4 3 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 15 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 8 := by omega
    have hc : c = 8 - 1 - j := by omega
    have e : j + c = 8 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 8 * (15 + 1)
        = 3 ^ (8 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (8 - 1 - j) - 2 ^ 8 * (15 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 8 4 (by norm_num) _ _ hu (hr j hj) t ht1 ht2


/-- m = 6: key (odd count ≡ 4 mod 16, endpoint ≡ 63 mod 2^6) is not attained at depth 21 = d + c. -/
theorem lower_m6 : ¬ Threshold.Full 21 6 := by
  have hu : (2 : ℤ) ^ (21 + 6) ∣ (41289073 : ℤ) * 3 ^ (21 - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < 1 → ∀ i : ℕ, i < 1024 → 1024 * q + i < 21 →
      ¬ (0 < (-((41289073 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (21 - 1 - (1024 * q + i)) - 2 ^ 21 * (63 + 1)))) % 2 ^ (21 + 6) ∧
      (-((41289073 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (21 - 1 - (1024 * q + i)) - 2 ^ 21 * (63 + 1)))) % 2 ^ (21 + 6) ≤ 2 ^ 21) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < 21 → ¬ (0 < (-((41289073 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (21 - 1 - j) - 2 ^ 21 * (63 + 1)))) % 2 ^ (21 + 6) ∧
      (-((41289073 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (21 - 1 - j) - 2 ^ 21 * (63 + 1)))) % 2 ^ (21 + 6) ≤ 2 ^ 21) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key 6 4 21 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 63 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 21 := by omega
    have hc : c = 21 - 1 - j := by omega
    have e : j + c = 21 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 21 * (63 + 1)
        = 3 ^ (21 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (21 - 1 - j) - 2 ^ 21 * (63 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 21 6 (by norm_num) _ _ hu (hr j hj) t ht1 ht2


/-- m = 7: key (odd count ≡ 5 mod 32, endpoint ≡ 126 mod 2^7) is not attained at depth 38 = d + c. -/
theorem lower_m7 : ¬ Threshold.Full 38 7 := by
  have hu : (2 : ℤ) ^ (38 + 7) ∣ (17928531701947 : ℤ) * 3 ^ (38 - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < 1 → ∀ i : ℕ, i < 1024 → 1024 * q + i < 38 →
      ¬ (0 < (-((17928531701947 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (38 - 1 - (1024 * q + i)) - 2 ^ 38 * (126 + 1)))) % 2 ^ (38 + 7) ∧
      (-((17928531701947 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (38 - 1 - (1024 * q + i)) - 2 ^ 38 * (126 + 1)))) % 2 ^ (38 + 7) ≤ 2 ^ 38) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < 38 → ¬ (0 < (-((17928531701947 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (38 - 1 - j) - 2 ^ 38 * (126 + 1)))) % 2 ^ (38 + 7) ∧
      (-((17928531701947 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (38 - 1 - j) - 2 ^ 38 * (126 + 1)))) % 2 ^ (38 + 7) ≤ 2 ^ 38) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key 7 5 38 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 126 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 38 := by omega
    have hc : c = 38 - 1 - j := by omega
    have e : j + c = 38 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 38 * (126 + 1)
        = 3 ^ (38 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (38 - 1 - j) - 2 ^ 38 * (126 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 38 7 (by norm_num) _ _ hu (hr j hj) t ht1 ht2


/-- m = 9: key (odd count ≡ 6 mod 128, endpoint ≡ 510 mod 2^9) is not attained at depth 135 = d + c. -/
theorem lower_m9 : ¬ Threshold.Full 135 9 := by
  have hu : (2 : ℤ) ^ (135 + 9) ∣ (8316742035710973100570798880339322110759785 : ℤ) * 3 ^ (135 - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < 1 → ∀ i : ℕ, i < 1024 → 1024 * q + i < 135 →
      ¬ (0 < (-((8316742035710973100570798880339322110759785 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (135 - 1 - (1024 * q + i)) - 2 ^ 135 * (510 + 1)))) % 2 ^ (135 + 9) ∧
      (-((8316742035710973100570798880339322110759785 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (135 - 1 - (1024 * q + i)) - 2 ^ 135 * (510 + 1)))) % 2 ^ (135 + 9) ≤ 2 ^ 135) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < 135 → ¬ (0 < (-((8316742035710973100570798880339322110759785 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (135 - 1 - j) - 2 ^ 135 * (510 + 1)))) % 2 ^ (135 + 9) ∧
      (-((8316742035710973100570798880339322110759785 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (135 - 1 - j) - 2 ^ 135 * (510 + 1)))) % 2 ^ (135 + 9) ≤ 2 ^ 135) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key 9 6 135 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 510 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 135 := by omega
    have hc : c = 135 - 1 - j := by omega
    have e : j + c = 135 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 135 * (510 + 1)
        = 3 ^ (135 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (135 - 1 - j) - 2 ^ 135 * (510 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 135 9 (by norm_num) _ _ hu (hr j hj) t ht1 ht2


/-- m = 12: key (odd count ≡ 8 mod 1024, endpoint ≡ 4095 mod 2^12) is not attained at depth 1033 = d + c. -/
theorem lower_m12 : ¬ Threshold.Full 1033 12 := by
  have hu : (2 : ℤ) ^ (1033 + 12) ∣ (117270334801020945827443256840255486249333742078058012104522136959174183289913503549285941090401925354005901150437352000000484752542860549799246361790342560816778417542916954974266018188178291310073312217862716044407741979938260285495717431548946076854942036019970962958828810224738193616137616137859705514546707041 : ℤ) * 3 ^ (1033 - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < 2 → ∀ i : ℕ, i < 1024 → 1024 * q + i < 1033 →
      ¬ (0 < (-((117270334801020945827443256840255486249333742078058012104522136959174183289913503549285941090401925354005901150437352000000484752542860549799246361790342560816778417542916954974266018188178291310073312217862716044407741979938260285495717431548946076854942036019970962958828810224738193616137616137859705514546707041 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (1033 - 1 - (1024 * q + i)) - 2 ^ 1033 * (4095 + 1)))) % 2 ^ (1033 + 12) ∧
      (-((117270334801020945827443256840255486249333742078058012104522136959174183289913503549285941090401925354005901150437352000000484752542860549799246361790342560816778417542916954974266018188178291310073312217862716044407741979938260285495717431548946076854942036019970962958828810224738193616137616137859705514546707041 : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ (1033 - 1 - (1024 * q + i)) - 2 ^ 1033 * (4095 + 1)))) % 2 ^ (1033 + 12) ≤ 2 ^ 1033) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < 1033 → ¬ (0 < (-((117270334801020945827443256840255486249333742078058012104522136959174183289913503549285941090401925354005901150437352000000484752542860549799246361790342560816778417542916954974266018188178291310073312217862716044407741979938260285495717431548946076854942036019970962958828810224738193616137616137859705514546707041 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (1033 - 1 - j) - 2 ^ 1033 * (4095 + 1)))) % 2 ^ (1033 + 12) ∧
      (-((117270334801020945827443256840255486249333742078058012104522136959174183289913503549285941090401925354005901150437352000000484752542860549799246361790342560816778417542916954974266018188178291310073312217862716044407741979938260285495717431548946076854942036019970962958828810224738193616137616137859705514546707041 : ℤ) * ((2 : ℤ) ^ j * 3 ^ (1033 - 1 - j) - 2 ^ 1033 * (4095 + 1)))) % 2 ^ (1033 + 12) ≤ 2 ^ 1033) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key 12 8 1033 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 4095 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 1033 := by omega
    have hc : c = 1033 - 1 - j := by omega
    have e : j + c = 1033 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 1033 * (4095 + 1)
        = 3 ^ (1033 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (1033 - 1 - j) - 2 ^ 1033 * (4095 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 1033 12 (by norm_num) _ _ hu (hr j hj) t ht1 ht2

end ComplementLowerInst

