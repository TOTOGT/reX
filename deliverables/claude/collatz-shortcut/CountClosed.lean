import Mathlib
import CountBound

/-!
Closed form of the number of residues missed by V_b when 3^b ≤ 2^m:
#Missing m b = 2^m - 2 * 3^(b-1). Instance m = 24 (b = 15): Full (2^22 + 16) 24 fails, i.e.
k*(24) ≥ 2^22 + 17 = 4194321 = d + c + 1 with c = 16.
-/
namespace CountClosed
open CountBound

lemma card_nonmult (n : ℕ) :
    ((Finset.Ico (0 : ℤ) (3 * n)).filter (fun x => x % 3 ≠ 0)).card = 2 * n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hu : Finset.Ico (0 : ℤ) (3 * ((n : ℤ) + 1)) =
        Finset.Ico 0 (3 * (n : ℤ)) ∪ Finset.Ico (3 * (n : ℤ)) (3 * (n : ℤ) + 3) := by
      rw [Finset.Ico_union_Ico_eq_Ico (by omega) (by omega)]; ring_nf
    have hd : Disjoint (Finset.Ico (0 : ℤ) (3 * (n : ℤ))) (Finset.Ico (3 * (n : ℤ)) (3 * (n : ℤ) + 3)) :=
      Finset.Ico_disjoint_Ico_consecutive _ _ _
    have h2 : ((Finset.Ico (3 * (n : ℤ)) (3 * (n : ℤ) + 3)).filter (fun x => x % 3 ≠ 0)) =
        {3 * (n : ℤ) + 1, 3 * (n : ℤ) + 2} := by
      ext x; simp only [Finset.mem_filter, Finset.mem_Ico, Finset.mem_insert, Finset.mem_singleton]; omega
    push_cast at ih ⊢
    rw [hu, Finset.filter_union, Finset.card_union_of_disjoint (Finset.disjoint_filter_filter hd), ih, h2]
    simp
    omega

lemma card_Vb (b : ℕ) (hb : 1 ≤ b) :
    ((Finset.Ico (0 : ℤ) (3 ^ b)).filter (fun x => x % 3 ≠ 0)).card = 2 * 3 ^ (b - 1) := by
  obtain ⟨j, rfl⟩ : ∃ j, b = j + 1 := ⟨b - 1, by omega⟩
  have := card_nonmult (3 ^ j)
  have e : (3 : ℤ) ^ (j + 1) = 3 * ((3 ^ j : ℕ) : ℤ) := by push_cast; ring
  rw [e]; simpa using this

theorem card_missing (m b : ℕ) (hb : 1 ≤ b) (hP : (3 : ℤ) ^ b ≤ 2 ^ m) :
    (Missing m b).card = 2 ^ m - 2 * 3 ^ (b - 1) := by
  have hsub : (Finset.Ico (0 : ℤ) (3 ^ b)).filter (fun x => x % 3 ≠ 0) ⊆ Finset.Ico (0 : ℤ) (2 ^ m) := by
    intro x hx
    simp only [Finset.mem_filter, Finset.mem_Ico] at hx ⊢
    omega
  have hM : Missing m b = Finset.Ico (0 : ℤ) (2 ^ m) \ (Finset.Ico (0 : ℤ) (3 ^ b)).filter (fun x => x % 3 ≠ 0) := by
    ext w
    simp only [Missing, Finset.mem_filter, Finset.mem_Ico, Finset.mem_sdiff]
    constructor
    · rintro ⟨hw, hx⟩
      refine ⟨hw, fun ⟨⟨h0, h1⟩, h3⟩ => ?_⟩
      have hw1 : 1 ≤ w := by omega
      exact hx w hw1 h1 h3 (by simp)
    · rintro ⟨hw, hn⟩
      refine ⟨hw, fun x hx1 hx2 hx3 hdv => ?_⟩
      obtain ⟨c, hc⟩ := hdv
      have hc0 : c = 0 := by
        rcases lt_trichotomy c 0 with h | h | h
        · nlinarith
        · exact h
        · nlinarith
      subst hc0
      exact hn ⟨⟨by omega, by omega⟩, by omega⟩
  rw [hM, Finset.card_sdiff, Finset.inter_eq_left.2 hsub, card_Vb b hb]
  have : (Finset.Ico (0 : ℤ) (2 ^ m)).card = 2 ^ m := by
    rw [Int.card_Ico]; simp only [sub_zero]
    have := Int.toNat_natCast (2 ^ m)
    simpa using this
  rw [this]

/-- General closed-form criterion: if 3^b ≤ 2^m and 2^m - 2*3^(b-1) > d + b + 1 then Full fails at d+b+1. -/
theorem lower_closed (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hP : (3 : ℤ) ^ b ≤ 2 ^ m) (h : 2 ^ (m - 2) + b + 1 < 2 ^ m - 2 * 3 ^ (b - 1)) :
    ¬ Threshold.Full (2 ^ (m - 2) + b + 1) m :=
  count_lower m b hm hb1 hbd (by rw [card_missing m b hb1 hP]; exact h)

/-- m = 24: the counting criterion holds and Full fails at level 2^22 + 16. -/
theorem m24_lower : ¬ Threshold.Full (2 ^ 22 + 16) 24 := by
  have h := count_lower 24 15 (by norm_num) (by norm_num) (by norm_num)
    (by rw [card_missing 24 15 (by norm_num) (by norm_num)]; norm_num)
  simpa using h

end CountClosed
