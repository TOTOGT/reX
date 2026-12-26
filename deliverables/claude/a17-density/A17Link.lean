import Mathlib
import DensityCount
import CDef

/-!
A17 link: with the proved closed form `DensityCount.missed_card` and `cdef`, in the range 2^m < 3^(cdef m - 1) (so P = 3^(c-1) > M):
  m odd  : d + c < L  ↔  Hlev(m)     (Hlev written out: 3^(c-1) + 3(c-1) + 5 < 5 * 2^(m-2));
  m even : Hlev(m) → d + c < L,  and (d + c < L ∧ ¬Hlev(m)) → 3^(c-1) + 3c + 2 = 5 * 2^(m-2).
Here L = |{r < 2^m : r ∉ hit (2^m) (3^(c-1))}|, d = 2^(m-2), c = cdef m.  The case P ≤ M is not treated here.
-/
open DensityCount

namespace A17Link

theorem two_pow_mod_three (k : ℕ) : (2 ^ k) % 3 = if k % 2 = 0 then 1 else 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    split_ifs at ih with h
    · have : (k + 1) % 2 ≠ 0 := by omega
      simp [this]; omega
    · have : (k + 1) % 2 = 0 := by omega
      simp [this]; omega

/-- common setup: returns L's closed form in terms of d and q (P = 3q) -/
theorem setup (m : ℕ) (hm : 3 ≤ m) (hP : 2 ^ m < 3 ^ (cdef m - 1)) :
    ∃ q d : ℕ, 3 ^ (cdef m - 1) = 3 * q ∧ 2 ^ m = 4 * d ∧ d = 2 ^ (m - 2) ∧ 2 ≤ cdef m ∧
      ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card
        = (4 * d - 1) / 3 + 4 * d / 3 + 1 - q ∧ 3 * q < 2 * (4 * d) ∧ 4 * d < 3 * q ∧
      ((2 ^ (m-2)) % 3 = if (m - 2) % 2 = 0 then 1 else 2) := by
  have hb := cdef_bounds m
  have hc : 2 ≤ cdef m := by
    by_contra h
    have h1 : cdef m - 1 ≤ 0 := by omega
    have : 3 ^ (cdef m - 1) = 1 := by
      have : cdef m - 1 = 0 := by omega
      rw [this]; simp
    have h2 : 1 ≤ 2 ^ m := Nat.one_le_two_pow
    omega
  obtain ⟨j, hj⟩ : ∃ j, cdef m - 1 = j + 1 := ⟨cdef m - 2, by omega⟩
  have h3 : 3 ^ (cdef m - 1) = 3 * 3 ^ j := by rw [hj, pow_succ]; ring
  have hd : 2 ^ m = 4 * 2 ^ (m - 2) := by
    have : m = (m - 2) + 2 := by omega
    conv_lhs => rw [this]
    rw [pow_add]; ring
  have hM : ¬ 3 ∣ 2 ^ m := by
    intro h
    have := (Nat.Prime.dvd_of_dvd_pow Nat.prime_three h)
    omega
  refine ⟨3 ^ j, 2 ^ (m - 2), h3, hd, rfl, hc, ?_, ?_, ?_, two_pow_mod_three (m - 2)⟩
  · rw [h3]
    have := missed_card (2 ^ m) (3 ^ j) hM (by rw [← h3]; exact hP) (by rw [← h3]; exact hb.1)
    rw [this, hd]
  · rw [← h3, ← hd]; exact hb.1
  · rw [← h3, ← hd]; exact hP


/-- m odd: in the range 2^m < P, `d + c < L ↔ Hlev m` (Hlev written out). -/
theorem odd_link (m : ℕ) (hm : 3 ≤ m) (hodd : m % 2 = 1) (hP : 2 ^ m < 3 ^ (cdef m - 1)) :
    2 ^ (m - 2) + cdef m <
        ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card
      ↔ 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2) := by
  obtain ⟨q, d, h1, h2, h3, hc, hcard, h4, h5, hmod⟩ := setup m hm hP
  have hd : d % 3 = 2 := by
    have : (m - 2) % 2 ≠ 0 := by omega
    rw [h3]; simpa [this] using hmod
  rw [hcard, h1, ← h3]
  omega

/-- m even: Hlev ⇒ d + c < L. -/
theorem even_link_imp (m : ℕ) (hm : 3 ≤ m) (heven : m % 2 = 0) (hP : 2 ^ m < 3 ^ (cdef m - 1))
    (hH : 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) :
    2 ^ (m - 2) + cdef m <
        ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card := by
  obtain ⟨q, d, h1, h2, h3, hc, hcard, h4, h5, hmod⟩ := setup m hm hP
  have hd : d % 3 = 1 := by
    have : (m - 2) % 2 = 0 := by omega
    rw [h3]; simpa [this] using hmod
  rw [hcard]; rw [h1, ← h3] at hH
  omega

/-- m even: the only discrepancy between `d + c < L` and `Hlev` is the equation P + 3c + 2 = 5d. -/
theorem even_link_exc (m : ℕ) (hm : 3 ≤ m) (heven : m % 2 = 0) (hP : 2 ^ m < 3 ^ (cdef m - 1))
    (hL : 2 ^ (m - 2) + cdef m <
        ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card)
    (hH : ¬ (3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2))) :
    3 ^ (cdef m - 1) + 3 * cdef m + 2 = 5 * 2 ^ (m - 2) := by
  obtain ⟨q, d, h1, h2, h3, hc, hcard, h4, h5, hmod⟩ := setup m hm hP
  have hd : d % 3 = 1 := by
    have : (m - 2) % 2 = 0 := by omega
    rw [h3]; simpa [this] using hmod
  rw [hcard, ← h3] at hL; rw [h1, ← h3] at hH ⊢
  omega


theorem cdef_le (m : ℕ) : cdef m ≤ m + 1 := by
  have h : 2 * 2 ^ m ≤ 3 ^ (m + 1) := by
    rw [pow_succ]; have := Nat.one_le_two_pow (n := m); nlinarith [Nat.pow_le_pow_left (show 2 ≤ 3 by norm_num) m]
  unfold cdef
  exact Nat.find_min' _ h

theorem lin_lt_pow (m : ℕ) (hm : 7 ≤ m) : 3 * (m + 1) + 5 < 2 ^ (m - 2) := by
  induction m, hm using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have : n + 1 - 2 = (n - 2) + 1 := by omega
    rw [this, pow_succ]; omega

/-- case P ≤ M (m ≥ 7): both `d + c < L` and `Hlev m` hold. -/
theorem le_link (m : ℕ) (hm : 7 ≤ m) (hP : 3 ^ (cdef m - 1) ≤ 2 ^ m) :
    (2 ^ (m - 2) + cdef m <
        ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card) ∧
      (3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) := by
  have hc : 2 ≤ cdef m := by
    by_contra h
    have h0 : cdef m - 1 = 0 := by have := cdef_pos m; omega
    have hb := cdef_bounds m
    have : cdef m ≤ 1 := by omega
    have h3 := cdef_spec m
    have : cdef m = 1 := by have := cdef_pos m; omega
    rw [this] at h3
    have : 8 ≤ 2 ^ m := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨j, hj⟩ : ∃ j, cdef m - 1 = j + 1 := ⟨cdef m - 2, by omega⟩
  have h3 : 3 ^ (cdef m - 1) = 3 * 3 ^ j := by rw [hj, pow_succ]; ring
  have hd : 2 ^ m = 4 * 2 ^ (m - 2) := by
    have : m = (m - 2) + 2 := by omega
    conv_lhs => rw [this]
    rw [pow_add]; ring
  have hcl := cdef_le m
  have hl := lin_lt_pow m hm
  have hmis := missed_le (2 ^ m) (3 ^ j) (by rw [← h3]; exact hP)
  have hfil : ((Finset.range (2 ^ m)).filter (fun r => r ∉ hit (2 ^ m) (3 ^ (cdef m - 1)))).card
      = 2 ^ m - (hit (2 ^ m) (3 * 3 ^ j)).card := by
    rw [h3, Finset.filter_not, Finset.card_sdiff_of_subset (Finset.filter_subset _ _)]
    simp only [Finset.card_range]
    congr 1
    have : (Finset.range (2 ^ m)).filter (fun r => r ∈ hit (2 ^ m) (3 * 3 ^ j)) = hit (2 ^ m) (3 * 3 ^ j) := by
      ext r; simp only [Finset.mem_filter, Finset.mem_range]
      constructor
      · exact fun h => h.2
      · intro h
        refine ⟨?_, h⟩
        rw [DensityCount.mem_hit] at h
        obtain ⟨v, _, hv⟩ := h
        rw [← hv]; exact Nat.mod_lt _ (by positivity)
    rw [this]
  rw [hfil, hmis]
  rw [h3] at hP ⊢
  constructor <;> omega

#print axioms odd_link
#print axioms even_link_imp
#print axioms even_link_exc
#print axioms le_link
end A17Link
