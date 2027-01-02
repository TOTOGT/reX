import Mathlib
import ShortcutSelection
import LiftChildren

/-!
Linear attainment: for every b ≥ 1, every t in V_b = {1 ≤ t < 3^b, 3 ∤ t} is the endpoint T^k r of
some 0 ≤ r < 2^k with exactly b odd steps among the first k, for k = 4b-2.
Induction b → b+1 adds four levels: one odd lift (OddLift) then j ≤ 3 even lifts (FourShift).
-/
namespace Attain
open ShortcutSelection LiftChildren

def Att (k b : ℕ) : Prop :=
  ∀ t : ℤ, 1 ≤ t → t < 3 ^ b → t % 3 ≠ 0 →
    ∃ r : ℤ, 0 ≤ r ∧ r < 2 ^ k ∧ odd (itin k r) = b ∧ Tn k r = t

/-- A witness persists one level up via r ↦ 2r. -/
lemma wit_succ (k : ℕ) (r : ℤ) (hr0 : 0 ≤ r) (hr : r < 2 ^ k) :
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (k + 1) ∧ odd (itin (k + 1) s) = odd (itin k r) ∧
      Tn (k + 1) s = Tn k r := by
  refine ⟨2 * r, by omega, by rw [pow_succ]; omega, ?_, ?_⟩
  · have hT : T (2 * r) = r := by unfold T; rw [if_pos (by omega)]; omega
    have hp : par (2 * r) = false := by unfold par; simp
    rw [itin, hT, hp]; simp [odd]
  · have hT : T (2 * r) = r := by unfold T; rw [if_pos (by omega)]; omega
    show Tn k (T (2 * r)) = Tn k r
    rw [hT]

lemma wit_pers (d : ℕ) : ∀ (k : ℕ) (r : ℤ), 0 ≤ r → r < 2 ^ k →
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (k + d) ∧ odd (itin (k + d) s) = odd (itin k r) ∧
      Tn (k + d) s = Tn k r := by
  induction d with
  | zero => intro k r h0 h1; exact ⟨r, h0, by simpa using h1, rfl, rfl⟩
  | succ d ih =>
    intro k r h0 h1
    obtain ⟨s, s0, s1, so, st⟩ := ih k r h0 h1
    obtain ⟨u, u0, u1, uo, ut⟩ := wit_succ (k + d) s s0 s1
    exact ⟨u, u0, u1, (uo.trans so : odd (itin (k + d + 1) u) = odd (itin k r)),
      (ut.trans st : Tn (k + d + 1) u = Tn k r)⟩

lemma att_mono {k b : ℕ} (d : ℕ) (h : Att k b) : Att (k + d) b := by
  intro t h1 h2 h3
  obtain ⟨r, r0, r1, ro, rt⟩ := h t h1 h2 h3
  obtain ⟨s, s0, s1, so, st⟩ := wit_pers d k r r0 r1
  exact ⟨s, s0, s1, by rw [so, ro], by rw [st, rt]⟩

lemma halve_dvd (P x : ℤ) (hP : P % 2 = 1) (h : P ∣ 2 * x) : P ∣ x := by
  obtain ⟨c, hc⟩ := h
  refine ⟨((P + 1) / 2) * c - x, ?_⟩
  have h2 : 2 * ((P + 1) / 2) = P + 1 := by omega
  linear_combination ((P + 1) / 2) * hc - x * h2

/-- Iterating the even lift j times reaches any target v with 2^j v ≡ t (mod 3^b). -/
lemma even_iter (j : ℕ) : ∀ (k : ℕ) (r v : ℤ), 0 ≤ r → r < 2 ^ k →
    0 ≤ Tn k r → Tn k r < 3 ^ (odd (itin k r)) → 0 ≤ v → v < 3 ^ (odd (itin k r)) →
    (3 : ℤ) ^ (odd (itin k r)) ∣ 2 ^ j * v - Tn k r →
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (k + j) ∧ odd (itin (k + j) s) = odd (itin k r) ∧
      Tn (k + j) s = v := by
  induction j with
  | zero =>
    intro k r v r0 r1 t0 t1 v0 v1 hd
    refine ⟨r, r0, by simpa using r1, rfl, ?_⟩
    have hd' : (3 : ℤ) ^ (odd (itin k r)) ∣ v - Tn k r := by simpa using hd
    have e1 : Tn k r % (3 ^ (odd (itin k r))) = v % (3 ^ (odd (itin k r))) :=
      (Int.modEq_iff_dvd).2 hd'
    rw [Int.emod_eq_of_lt v0 v1, Int.emod_eq_of_lt t0 t1] at e1
    exact e1
  | succ j ih =>
    intro k r v r0 r1 t0 t1 v0 v1 hd
    obtain ⟨⟨s, s0, s1, so, st⟩, _⟩ := children k r r0 r1
    have hP2 : (3 : ℤ) ^ (odd (itin k r)) % 2 = 1 := LiftChildren.three_pow_odd _
    have e : k + (j + 1) = k + 1 + j := by omega
    rw [e]
    set b := odd (itin k r) with hb
    set t := Tn k r with ht
    set P : ℤ := 3 ^ b with hP
    have hPpos : 0 < P := by positivity
    have h2t : 2 * ((t + P * (t % 2)) / 2) = t + P * (t % 2) := by
      by_cases h : t % 2 = 0
      · rw [h]; omega
      · rw [show t % 2 = 1 by omega]; omega
    have ht'0 : 0 ≤ (t + P * (t % 2)) / 2 := by
      by_cases h : t % 2 = 0
      · rw [h]; omega
      · rw [show t % 2 = 1 by omega]; omega
    have ht'1 : (t + P * (t % 2)) / 2 < P := by
      by_cases h : t % 2 = 0
      · rw [h]; omega
      · rw [show t % 2 = 1 by omega]; omega
    have hd2 : P ∣ 2 * (2 ^ j * v - (t + P * (t % 2)) / 2) := by
      have : 2 * (2 ^ j * v - (t + P * (t % 2)) / 2) = (2 ^ (j + 1) * v - t) - P * (t % 2) := by
        rw [pow_succ]; linarith
      rw [this]
      exact dvd_sub hd (dvd_mul_right P _)
    have hd3 := halve_dvd P _ hP2 hd2
    have hb' : odd (itin (k + 1) s) = b := so
    obtain ⟨s', s0', s1', so', st'⟩ := ih (k + 1) s v s0 s1 (by rw [st]; exact ht'0)
      (by rw [hb', st]; exact ht'1) v0 (by rw [hb']; exact v1) (by rw [hb', st]; exact hd3)
    exact ⟨s', s0', s1', by rw [so', hb'], st'⟩

lemma four_shift_int (v : ℤ) (h3 : v % 3 ≠ 0) :
    ∃ j : ℕ, j ≤ 3 ∧ ((2 ^ j * v) % 9 = 2 ∨ (2 ^ j * v) % 9 = 8) := by
  have h : v % 9 = 1 ∨ v % 9 = 2 ∨ v % 9 = 4 ∨ v % 9 = 5 ∨ v % 9 = 7 ∨ v % 9 = 8 := by omega
  rcases h with h | h | h | h | h | h
  · exact ⟨1, by norm_num, by norm_num; omega⟩
  · exact ⟨0, by norm_num, by norm_num; omega⟩
  · exact ⟨1, by norm_num, by norm_num; omega⟩
  · exact ⟨2, by norm_num, by norm_num; omega⟩
  · exact ⟨3, by norm_num, by norm_num; omega⟩
  · exact ⟨0, by norm_num, by norm_num; omega⟩

lemma surj_int (P v : ℤ) (hP3 : P % 3 = 0) (hP2 : P % 2 = 1) (hP : 3 ≤ P) (hv0 : 0 ≤ v)
    (hv : v < 3 * P) (h9 : v % 9 = 2 ∨ v % 9 = 8) :
    ∃ t : ℤ, 1 ≤ t ∧ t < P ∧ t % 3 ≠ 0 ∧ (3 * (t + P * (1 - t % 2)) + 1) / 2 = v := by
  by_cases hw : (2 * v - 1) / 3 < P
  · refine ⟨(2 * v - 1) / 3, by omega, hw, by omega, ?_⟩
    rw [show 1 - ((2 * v - 1) / 3) % 2 = 0 by omega, mul_zero]
    omega
  · refine ⟨(2 * v - 1) / 3 - P, by omega, by omega, by omega, ?_⟩
    rw [show 1 - ((2 * v - 1) / 3 - P) % 2 = 1 by omega, mul_one]
    omega

theorem att_step (a m : ℕ) (h : Att a (m + 1)) : Att (a + 4) (m + 2) := by
  intro v hv1 hv2 hv3
  have hpm : (3 : ℤ) ^ m % 2 = 1 := LiftChildren.three_pow_odd m
  have hpm1 : (1 : ℤ) ≤ 3 ^ m := one_le_pow₀ (by norm_num)
  have hP : (3 : ℤ) ^ (m + 1) = 3 * 3 ^ m := by ring
  have hQ : (3 : ℤ) ^ (m + 2) = 9 * 3 ^ m := by ring
  obtain ⟨j, hj, hmod⟩ := four_shift_int v hv3
  set Q : ℤ := 3 ^ (m + 2) with hQdef
  have hQpos : 0 < Q := by positivity
  set w : ℤ := (2 ^ j * v) % Q with hw
  have hw0 : 0 ≤ w := Int.emod_nonneg _ (by omega)
  have hwQ : w < Q := Int.emod_lt_of_pos _ hQpos
  have h9Q : (9 : ℤ) ∣ Q := ⟨3 ^ m, hQ⟩
  have hw9 : w % 9 = (2 ^ j * v) % 9 := Int.emod_emod_of_dvd _ h9Q
  obtain ⟨t, ht1, ht2, ht3, htw⟩ := surj_int (3 ^ (m + 1)) w (by rw [hP]; omega)
    (by rw [hP]; omega) (by rw [hP]; omega) hw0 (by rw [hP]; omega) (by omega)
  obtain ⟨r, r0, r1, ro, rt⟩ := h t ht1 ht2 ht3
  obtain ⟨_, ⟨s1, s10, s11, s1o, s1t⟩⟩ := children a r r0 r1
  rw [ro, rt] at s1t
  rw [ro] at s1o
  rw [htw] at s1t
  have hdv : Q ∣ 2 ^ j * v - Tn (a + 1) s1 := ⟨(2 ^ j * v) / Q, by rw [s1t, hw, Int.emod_def]; ring⟩
  obtain ⟨s, s0, s1', so, st⟩ := even_iter j (a + 1) s1 v s10 s11
    (by rw [s1t]; exact hw0) (by rw [s1t, s1o]; exact hwQ)
    (by omega) (by rw [s1o]; exact hv2) (by rw [s1o]; exact hdv)
  obtain ⟨u, u0, u1, uo, ut⟩ := wit_pers (3 - j) (a + 1 + j) s s0 s1'
  have e : a + 1 + j + (3 - j) = a + 4 := by omega
  rw [e] at u1 uo ut
  exact ⟨u, u0, u1, by rw [uo, so, s1o], by rw [ut, st]⟩

theorem att_base : Att 2 1 := by
  intro t h1 h2 h3
  have h : t = 1 ∨ t = 2 := by norm_num at h2; omega
  rcases h with rfl | rfl
  · exact ⟨1, by norm_num, by norm_num, by simp [itin, par, T, odd], by simp [Tn, T]⟩
  · exact ⟨2, by norm_num, by norm_num, by simp [itin, par, T, odd], by simp [Tn, T]⟩

theorem linear_attainment (b : ℕ) (hb : 1 ≤ b) : Att (4 * b - 2) b := by
  induction b, hb using Nat.le_induction with
  | base => simpa using att_base
  | succ b hb ih =>
    obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
    have := att_step (4 * (m + 1) - 2) m ih
    have e : 4 * (m + 1 + 1) - 2 = 4 * (m + 1) - 2 + 4 := by omega
    rw [e]; exact this

end Attain
