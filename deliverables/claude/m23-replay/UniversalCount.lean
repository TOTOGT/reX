import Mathlib
import CountLevels
import CDef

/-!
General-m instance of the counting lower bound (case `3^(c-1) <= 2^m`).

For EVERY `m >= 7` with `3^(c-1) <= 2^m`, where `c = cdef m` is the least `j` with `3^j >= 2*2^m`,
the level-`(2^(m-2) + c)` key set is not full, i.e. `k*(m) >= 2^(m-2) + c + 1`.
This is the general-m content of the counting argument on the levels where `P = 3^(c-1) <= M = 2^m`;
the remaining levels (`2^m < 3^(c-1) < 2*2^m`) need the second closed form (`counting_lower_gt`)
and a density argument that is NOT done here.
-/
namespace UniversalCount

lemma m_lt_pow (m : ℕ) (hm : 7 ≤ m) : 3 * (m + 2) < 2 ^ (m - 2) := by
  induction m, hm using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have e : 2 ^ (n + 1 - 2) = 2 * 2 ^ (n - 2) := by
      rw [show n + 1 - 2 = (n - 2) + 1 by omega, pow_succ]; ring
    rw [e]; omega

theorem universal_counting_le (m : ℕ) (hm : 7 ≤ m) (hcase : 3 ^ (cdef m - 1) ≤ 2 ^ m) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  obtain ⟨hb_lt, hb_ge⟩ := cdef_bounds m
  have hc1 := cdef_pos m
  set c := cdef m with hc
  have hx := m_lt_pow m hm
  have h4 : 2 ^ m = 4 * 2 ^ (m - 2) := by
    rw [show m = (m - 2) + 2 by omega, pow_add]; simp; ring
  have h128 : 128 ≤ 2 ^ m := by
    calc 128 = 2 ^ 7 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hc2 : 2 ≤ c := by
    by_contra h
    have : c = 1 := by omega
    rw [this] at hb_ge; omega
  have hbm : c - 1 ≤ m := by
    by_contra h
    have h1 : 2 ^ (m + 1) ≤ 2 ^ (c - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ (c - 1) ≤ 3 ^ (c - 1) := Nat.pow_le_pow_left (by norm_num) _
    rw [pow_succ] at h1
    omega
  have e3 : 3 ^ (c - 1) = 3 * 3 ^ (c - 2) := by
    rw [show c - 1 = (c - 2) + 1 by omega, pow_succ]; ring
  have hbd : c - 1 < 2 ^ (m - 2) := by omega
  have key := CountLevels.counting_lower_le m (c - 1) (by omega) (by omega) hbd hcase (by
    rw [show c - 1 - 1 = c - 2 by omega]
    omega)
  rwa [show 2 ^ (m - 2) + (c - 1) + 1 = 2 ^ (m - 2) + c by omega] at key

/-- Case `2^m < 3^(c-1)`: the second closed form. -/
theorem universal_counting_gt (m : ℕ) (hm : 7 ≤ m) (hcase : 2 ^ m < 3 ^ (cdef m - 1))
    (hH : 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  obtain ⟨hb_lt, hb_ge⟩ := cdef_bounds m
  have hc1 := cdef_pos m
  set c := cdef m with hc
  have hx := m_lt_pow m hm
  have h4 : 2 ^ m = 4 * 2 ^ (m - 2) := by
    rw [show m = (m - 2) + 2 by omega, pow_add]; simp; ring
  have h128 : 128 ≤ 2 ^ m := by
    calc 128 = 2 ^ 7 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hc2 : 2 ≤ c := by
    by_contra h
    have : c = 1 := by omega
    rw [this] at hb_ge; omega
  have hbm : c - 1 ≤ m := by
    by_contra h
    have h1 : 2 ^ (m + 1) ≤ 2 ^ (c - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ (c - 1) ≤ 3 ^ (c - 1) := Nat.pow_le_pow_left (by norm_num) _
    rw [pow_succ] at h1
    omega
  have e3 : 3 ^ (c - 1) = 3 * 3 ^ (c - 2) := by
    rw [show c - 1 = (c - 2) + 1 by omega, pow_succ]; ring
  have hbd : c - 1 < 2 ^ (m - 2) := by omega
  have key := CountLevels.counting_lower_gt m (c - 1) (by omega) (by omega) hbd hcase hb_lt (by
    rw [show c - 1 - 1 = c - 2 by omega]
    omega)
  rwa [show 2 ^ (m - 2) + (c - 1) + 1 = 2 ^ (m - 2) + c by omega] at key

/-- Single statement: for `m >= 7`, if `3^(c-1) + 3(c-1) + 5 < 5 * 2^(m-2)` (`c = cdef m`), then
`k*(m) >= 2^(m-2) + c + 1`.  Both closed forms of the counting bound are covered. -/
theorem universal_counting (m : ℕ) (hm : 7 ≤ m)
    (hH : 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  by_cases h : 3 ^ (cdef m - 1) ≤ 2 ^ m
  · exact universal_counting_le m hm h
  · exact universal_counting_gt m hm (by omega) hH

/-- The hypothesis of `universal_counting`. -/
def Hlev (m : ℕ) : Prop := 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)

/-- A failing level is followed by a good level within two steps: `¬H m → H (m+1) ∨ H (m+2)` (m >= 7). -/
theorem H_or_next (m : ℕ) (hm : 7 ≤ m) : ¬ Hlev m → Hlev (m + 1) ∨ Hlev (m + 2) := by
  intro hnH
  unfold Hlev at hnH
  obtain ⟨hb_lt, hb_ge⟩ := cdef_bounds m
  have hc1 := cdef_pos m
  set c := cdef m with hc
  have hx := m_lt_pow m hm
  have h4 : 2 ^ m = 4 * 2 ^ (m - 2) := by
    rw [show m = (m - 2) + 2 by omega, pow_add]; simp; ring
  have h128 : 128 ≤ 2 ^ m := by
    calc 128 = 2 ^ 7 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hc2 : 2 ≤ c := by
    by_contra h
    have : c = 1 := by omega
    rw [this] at hb_ge; omega
  have hbm : c - 1 ≤ m := by
    by_contra h
    have h1 : 2 ^ (m + 1) ≤ 2 ^ (c - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ (c - 1) ≤ 3 ^ (c - 1) := Nat.pow_le_pow_left (by norm_num) _
    rw [pow_succ] at h1
    omega
  have e3 : 3 ^ c = 3 * 3 ^ (c - 1) := by
    rw [show c = (c - 1) + 1 by omega, pow_succ]; simp; ring
  have q1 : 2 ^ (m + 1) = 8 * 2 ^ (m - 2) := by rw [pow_succ]; omega
  have q2 : 2 ^ (m + 2) = 16 * 2 ^ (m - 2) := by rw [pow_succ, pow_succ]; omega
  have r1 : 2 ^ (m + 1 - 2) = 2 * 2 ^ (m - 2) := by
    rw [show m + 1 - 2 = (m - 2) + 1 by omega, pow_succ]; ring
  have r2 : 2 ^ (m + 2 - 2) = 4 * 2 ^ (m - 2) := by
    rw [show m + 2 - 2 = (m - 2) + 2 by omega, pow_add]; ring
  by_cases hcase : 16 * 2 ^ (m - 2) ≤ 3 ^ c
  · left
    have hu : cdef (m + 1) = c := cdef_unique (m + 1) c (by omega) (by omega) (by omega)
    unfold Hlev; rw [hu]; omega
  · right
    push Not at hcase
    have hu1 : cdef (m + 1) = c + 1 :=
      cdef_unique (m + 1) (c + 1) (by omega) (by simp only [Nat.add_sub_cancel]; omega)
        (by rw [show c + 1 = c + 1 from rfl, pow_succ]; omega)
    have hu2 : cdef (m + 2) = c + 1 :=
      cdef_unique (m + 2) (c + 1) (by omega) (by simp only [Nat.add_sub_cancel]; omega)
        (by rw [pow_succ]; omega)
    unfold Hlev; rw [hu2]; simp only [Nat.add_sub_cancel]; omega

open Classical in
/-- Every block of three consecutive levels `7+3i, 8+3i, 9+3i` contains a level with `Hlev`. Hence at least
`I` of the levels `7 <= m <= 3I+6` satisfy `k*(m) >= d+c+1` (lower density >= 1/3). -/
theorem counting_levels_density3 (I : ℕ) :
    I ≤ ((Finset.Icc 7 (3 * I + 6)).filter
      (fun m => ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m)).card := by
  have hex : ∀ i : ℕ, ∃ m, 7 + 3 * i ≤ m ∧ m ≤ 9 + 3 * i ∧ Hlev m := by
    intro i
    by_cases h : Hlev (7 + 3 * i)
    · exact ⟨_, le_refl _, by omega, h⟩
    · rcases H_or_next (7 + 3 * i) (by omega) h with h' | h'
      · exact ⟨_, by omega, by omega, h'⟩
      · exact ⟨_, by omega, by omega, h'⟩
  choose f hf1 hf2 hf3 using hex
  have key : ((Finset.range I).image f).card ≤ ((Finset.Icc 7 (3 * I + 6)).filter
      (fun m => ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m)).card := by
    apply Finset.card_le_card
    intro m hm
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hm
    have hi' := Finset.mem_range.1 hi
    simp only [Finset.mem_filter, Finset.mem_Icc]
    have := hf1 i; have := hf2 i
    exact ⟨⟨by omega, by omega⟩, universal_counting (f i) (by omega) (hf3 i)⟩
  have hinj : Set.InjOn f (Finset.range I : Set ℕ) := by
    intro i _ i' _ h
    have := hf1 i; have := hf2 i; have := hf1 i'; have := hf2 i'
    omega
  rw [Finset.card_image_of_injOn hinj, Finset.card_range] at key
  exact key

#print axioms counting_levels_density3
#print axioms H_or_next

/-- Instance m = 8: cdef 8 = 6, 3^5 = 243 <= 256, so k*(8) >= 2^6 + 6 + 1 = 71 (the recorded value). -/
example : ¬ Threshold.Full (2 ^ (8 - 2) + 6) 8 := by
  have h : cdef 8 = 6 := cdef_unique 8 6 (by norm_num) (by norm_num) (by norm_num)
  have := universal_counting_le 8 (by norm_num) (by rw [h]; norm_num)
  rwa [h] at this

/-- Among two consecutive `j` there is a level `m` of case A: `cdef m = j' + 1`, `3^j' <= 2^m`, `j <= j'`,
and `j < m`.  (Let `L = log2 (3^j)`; either `m = L+1` works, or `m = L+2` with `j' = j+1`.) -/
theorem exists_caseA (j : ℕ) : ∃ m j', j ≤ j' ∧ j' ≤ j + 1 ∧ j < m ∧ cdef m = j' + 1 ∧ 3 ^ j' ≤ 2 ^ m := by
  set L := Nat.log 2 (3 ^ j) with hL
  have h1 : 2 ^ L ≤ 3 ^ j := Nat.pow_log_le_self 2 (by positivity)
  have h2 : 3 ^ j < 2 ^ (L + 1) := Nat.lt_pow_succ_log_self (by norm_num) _
  have hj : 2 ^ j ≤ 3 ^ j := Nat.pow_le_pow_left (by norm_num) _
  have hjL : j < L + 1 := by
    by_contra h
    have : 2 ^ (L + 1) ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have e3 : 3 ^ (j + 1) = 3 * 3 ^ j := by ring
  have e3' : 3 ^ (j + 1 + 1) = 9 * 3 ^ j := by ring
  by_cases hc : 2 ^ (L + 2) ≤ 3 ^ (j + 1)
  · refine ⟨L + 1, j, le_refl _, by omega, hjL, cdef_unique (L + 1) (j + 1) (by omega) ?_ ?_, h2.le⟩
    · simp only [Nat.add_sub_cancel]; rw [pow_succ] at h2 ⊢; omega
    · rw [pow_succ] at hc ⊢; omega
  · have hc := Nat.lt_of_not_ge hc
    refine ⟨L + 2, j + 1, by omega, le_refl _, by omega, cdef_unique (L + 2) (j + 2) (by omega) ?_ ?_, hc.le⟩
    · simp only [show j + 2 - 1 = j + 1 by omega]
      have p2 : 2 ^ (L + 2) = 4 * 2 ^ L := by ring
      omega
    · rw [show j + 2 = j + 1 + 1 by omega, e3']
      have p2 : 2 ^ (L + 2) = 4 * 2 ^ L := by ring
      omega

/-- Infinitely many levels `m` satisfy the counting lower bound `k*(m) >= 2^(m-2) + cdef m + 1`. -/
theorem infinitely_many_counting (N : ℕ) :
    ∃ m, N ≤ m ∧ ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  obtain ⟨m, j', hj, -, hm, hc, hA⟩ := exists_caseA (N + 7)
  refine ⟨m, by omega, universal_counting_le m (by omega) (by rw [hc]; simpa using hA)⟩

/-- Case-A levels have `m <= 2 j' + 1`. -/
lemma caseA_m_le (m j' : ℕ) (hc : cdef m = j' + 1) : m ≤ 2 * j' + 1 := by
  have h := cdef_spec m
  rw [hc] at h
  have h4 : 3 ^ (j' + 1) ≤ 4 ^ (j' + 1) := Nat.pow_le_pow_left (by norm_num) _
  have h5 : (4 : ℕ) ^ (j' + 1) = 2 ^ (2 * j' + 2) := by
    rw [show (4:ℕ) = 2 ^ 2 by norm_num, ← pow_mul]; ring_nf
  have h6 : 2 ^ (m + 1) ≤ 2 ^ (2 * j' + 2) := by rw [pow_succ]; omega
  have := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).1 h6
  omega

/-- Lower density of the case-A levels: at least `I - 4` of the levels `7 <= m <= 4 I`
(so lower density >= 1/4; the true value is about 0.369). -/
theorem caseA_density (I : ℕ) :
    I - 4 ≤ ((Finset.Icc 7 (4 * I)).filter (fun m => 3 ^ (cdef m - 1) ≤ 2 ^ m)).card := by
  choose f g hg1 hg2 hg3 hg4 hg5 using fun i : ℕ => exists_caseA (2 * i)
  have key : ((Finset.Ico 4 I).image f).card ≤
      ((Finset.Icc 7 (4 * I)).filter (fun m => 3 ^ (cdef m - 1) ≤ 2 ^ m)).card := by
    apply Finset.card_le_card
    intro m hm
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hm
    have hi' := Finset.mem_Ico.1 hi
    have hle := caseA_m_le (f i) (g i) (hg4 i)
    simp only [Finset.mem_filter, Finset.mem_Icc]
    refine ⟨⟨by have := hg3 i; omega, by have := hg2 i; omega⟩, ?_⟩
    rw [hg4 i]; simpa using hg5 i
  have hinj : Set.InjOn f (Finset.Ico 4 I : Set ℕ) := by
    intro i _ i' _ h
    have e1 := hg4 i
    have e2 := hg4 i'
    rw [h] at e1
    have : g i = g i' := by omega
    have := hg1 i; have := hg2 i; have := hg1 i'; have := hg2 i'
    omega
  rw [Finset.card_image_of_injOn hinj, Nat.card_Ico] at key
  exact key

open Classical in
/-- Lower density (>= 1/4) of the levels with the Lean-proved counting lower bound `k*(m) >= d+c+1`. -/
theorem counting_levels_density (I : ℕ) :
    I - 4 ≤ ((Finset.Icc 7 (4 * I)).filter
      (fun m => ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m)).card := by
  refine (caseA_density I).trans (Finset.card_le_card fun m hm => ?_)
  simp only [Finset.mem_filter, Finset.mem_Icc] at hm ⊢
  exact ⟨hm.1, universal_counting_le m hm.1.1 hm.2⟩

#print axioms counting_levels_density
#print axioms caseA_density
#print axioms infinitely_many_counting
#print axioms universal_counting_le
#print axioms universal_counting

end UniversalCount
