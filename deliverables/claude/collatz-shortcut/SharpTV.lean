import Mathlib
import ShortcutSelection

/-!
# C2 (sharpened block total variation), finite form

For the fair tower chain on `ZMod (3^a)` (`A y = h*y`, `B y = h*(3y+1)`, `2h = 1`), any stationary
nonnegative normalized weight `π`, and `[0,1]`-valued `g`:

  |2^-n Σ_{x in window} g(T^n x) - Σ π g|
     ≤ 2^-n Σ_{x in window} Σ_y π y · [y ≢ x mod 3^(a-b(x))],   b(x) = number of odd steps of x.

Here `Σ_y π y [y ≡ x mod 3^(a-b)]` is the pushforward marginal of `π` at modulus `3^(a-b)`, so the
right side is `2^-n Σ_x (1 - marginal_{a-b(x)}(x))`, and it vanishes for `b(x) ≥ a`.
No marginal consistency and no identification with the named law `piLaw` is used or claimed.
-/

namespace SharpTV
open ShortcutSelection
open scoped Classical

/-- `x ≡ y` modulo `3^(a-b)`, expressed through the reduction ring map `ZMod (3^a) → ZMod (3^(a-b))`. -/
def agree (a b : ℕ) (x y : ZMod (3 ^ a)) : Prop :=
  ZMod.castHom (pow_dvd_pow 3 (Nat.sub_le a b)) (ZMod (3 ^ (a - b))) x =
  ZMod.castHom (pow_dvd_pow 3 (Nat.sub_le a b)) (ZMod (3 ^ (a - b))) y

/-- Exact disagreement mass of the coupling at `x` with `b` odd steps. -/
noncomputable def dis {a : ℕ} (π : ZMod (3 ^ a) → ℝ) (b : ℕ) (x : ZMod (3 ^ a)) : ℝ :=
  ∑ y, π y * (if agree a b x y then 0 else 1)

lemma three_pow_mul_eq_zero_iff (a b : ℕ) (u : ZMod (3 ^ a)) :
    (3 : ZMod (3 ^ a)) ^ b * u = 0 ↔
      ZMod.castHom (pow_dvd_pow 3 (Nat.sub_le a b)) (ZMod (3 ^ (a - b))) u = 0 := by
  by_cases hb : b ≤ a
  · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hb
    have hsub : b + c - b = c := by omega
    have hu : u = ((u.val : ℕ) : ZMod (3 ^ (b + c))) := (ZMod.natCast_zmod_val u).symm
    have h1 : ZMod.castHom (pow_dvd_pow 3 (Nat.sub_le (b + c) b)) (ZMod (3 ^ (b + c - b))) u
        = ((u.val : ℕ) : ZMod (3 ^ (b + c - b))) := by
      conv_lhs => rw [hu]
      exact map_natCast _ _
    rw [h1]
    have e1 : (3 : ZMod (3 ^ (b + c))) ^ b * u = (((3 ^ b * u.val : ℕ)) : ZMod (3 ^ (b + c))) := by
      conv_lhs => rw [hu]
      push_cast; ring
    rw [e1, ZMod.natCast_eq_zero_iff, ZMod.natCast_eq_zero_iff, hsub]
    generalize u.val = v
    rw [pow_add]
    exact Nat.mul_dvd_mul_iff_left (by positivity)
  · have h3 : (3 : ZMod (3 ^ a)) ^ b = 0 := three_pow_zero a (by omega)
    have h0 : a - b = 0 := by omega
    haveI : Subsingleton (ZMod (3 ^ (a - b))) := by
      rw [ZMod.subsingleton_iff, h0]; rfl
    rw [h3, zero_mul]
    exact ⟨fun _ => Subsingleton.elim _ _, fun _ => rfl⟩

/-- Two starting points have the same image under the word `w` iff they agree modulo `3^(a - odd w)`. -/
theorem Phi_eq_iff {a : ℕ} (h : ZMod (3 ^ a)) (hh : 2 * h = 1) (w : List Bool)
    (x y : ZMod (3 ^ a)) : Phi h w y = Phi h w x ↔ agree a (odd w) x y := by
  have hs := Phi_sub h w y x
  have hu : h ^ w.length * 2 ^ w.length = 1 := by
    rw [← mul_pow, mul_comm h 2, hh, one_pow]
  have key : Phi h w y = Phi h w x ↔ (3 : ZMod (3 ^ a)) ^ (odd w) * (y - x) = 0 := by
    rw [← sub_eq_zero, hs]
    constructor
    · intro e
      calc (3 : ZMod (3 ^ a)) ^ (odd w) * (y - x)
          = (h ^ w.length * 2 ^ w.length) * (3 ^ (odd w) * (y - x)) := by rw [hu, one_mul]
        _ = 2 ^ w.length * (h ^ w.length * 3 ^ odd w * (y - x)) := by ring
        _ = 0 := by rw [e, mul_zero]
    · intro e
      rw [mul_assoc, e, mul_zero]
  rw [key, three_pow_mul_eq_zero_iff, map_sub, sub_eq_zero]
  unfold agree
  exact ⟨fun e => e.symm, fun e => e.symm⟩

lemma agree_of_ge {a b : ℕ} (hb : a ≤ b) (x y : ZMod (3 ^ a)) : agree a b x y := by
  have h0 : a - b = 0 := by omega
  haveI : Subsingleton (ZMod (3 ^ (a - b))) := by
    rw [ZMod.subsingleton_iff, h0]; rfl
  exact Subsingleton.elim _ _

lemma dis_nonneg {a : ℕ} (π : ZMod (3 ^ a) → ℝ) (hπ0 : ∀ y, 0 ≤ π y) (b : ℕ) (x : ZMod (3 ^ a)) :
    0 ≤ dis π b x := by
  unfold dis
  apply Finset.sum_nonneg; intro y _
  apply mul_nonneg (hπ0 y); split_ifs <;> norm_num

lemma dis_le_one {a : ℕ} (π : ZMod (3 ^ a) → ℝ) (hπ0 : ∀ y, 0 ≤ π y) (hπ1 : ∑ y, π y = 1)
    (b : ℕ) (x : ZMod (3 ^ a)) : dis π b x ≤ 1 := by
  unfold dis
  calc ∑ y, π y * (if agree a b x y then (0:ℝ) else 1) ≤ ∑ y, π y * 1 := by
        apply Finset.sum_le_sum; intro y _
        apply mul_le_mul_of_nonneg_left _ (hπ0 y); split_ifs <;> norm_num
    _ = 1 := by simp [hπ1]

lemma dis_eq_zero_of_ge {a : ℕ} (π : ZMod (3 ^ a) → ℝ) {b : ℕ} (hb : a ≤ b) (x : ZMod (3 ^ a)) :
    dis π b x = 0 := by
  unfold dis
  apply Finset.sum_eq_zero; intro y _
  rw [if_pos (agree_of_ge hb x y)]; simp

/-- The disagreement is one minus the marginal mass of the residue class of `x` modulo `3^(a-b)`. -/
lemma dis_eq_one_sub {a : ℕ} (π : ZMod (3 ^ a) → ℝ) (hπ1 : ∑ y, π y = 1) (b : ℕ)
    (x : ZMod (3 ^ a)) :
    dis π b x = 1 - ∑ y, π y * (if agree a b x y then 1 else 0) := by
  unfold dis
  have : ∑ y, π y * (if agree a b x y then (0:ℝ) else 1)
      = ∑ y, π y - ∑ y, π y * (if agree a b x y then 1 else 0) := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro y _
    split_ifs <;> ring
  rw [this, hπ1]

/-- **C2, sharpened block total variation (finite form).** -/
theorem block_tv_sharp {a : ℕ} (h : ZMod (3 ^ a)) (hh : 2 * h = 1) (π : ZMod (3 ^ a) → ℝ)
    (hπ0 : ∀ y, 0 ≤ π y) (hπ1 : ∑ y, π y = 1)
    (hπ : ∀ g : ZMod (3 ^ a) → ℝ, ∑ y, π y * ((g (stp h false y) + g (stp h true y)) / 2) = ∑ y, π y * g y)
    (g : ZMod (3 ^ a) → ℝ) (hg0 : ∀ y, 0 ≤ g y) (hg1 : ∀ y, g y ≤ 1) (N : ℤ) (n : ℕ) :
    |(1 / 2 ^ n) * ∑ x ∈ Finset.Ico N (N + 2 ^ n), g (((Tn n x : ℤ)) : ZMod (3 ^ a))
        - ∑ y, π y * g y|
      ≤ (1 / 2 ^ n) * ∑ x ∈ Finset.Ico N (N + 2 ^ n),
          dis π (odd (itin n x)) (x : ZMod (3 ^ a)) := by
  classical
  set H : List Bool → ℝ := fun w => ∑ y, π y * g (Phi h w y) with hH
  have hπg : ∑ y, π y * g y = (1 / 2 ^ n) * ∑ x ∈ Finset.Ico N (N + 2 ^ n), H (itin n x) := by
    rw [stat_iter h π hπ n g, window_sum, wsum_eq_sum]
  have hpt : ∀ x : ℤ, |g (((Tn n x : ℤ)) : ZMod (3 ^ a)) - H (itin n x)|
      ≤ dis π (odd (itin n x)) (x : ZMod (3 ^ a)) := by
    intro x
    have hE : g (((Tn n x : ℤ)) : ZMod (3 ^ a))
        = ∑ y, π y * g (Phi h (itin n x) (x : ZMod (3 ^ a))) := by
      rw [cast_Tn h hh, ← Finset.sum_mul, hπ1, one_mul]
    rw [hE]
    have : ∑ y, π y * g (Phi h (itin n x) (x : ZMod (3 ^ a))) - H (itin n x)
        = ∑ y, π y * (g (Phi h (itin n x) (x : ZMod (3 ^ a))) - g (Phi h (itin n x) y)) := by
      simp only [hH, mul_sub, Finset.sum_sub_distrib]
    rw [this]
    calc |∑ y, π y * (g (Phi h (itin n x) (x : ZMod (3 ^ a))) - g (Phi h (itin n x) y))|
        ≤ ∑ y, |π y * (g (Phi h (itin n x) (x : ZMod (3 ^ a))) - g (Phi h (itin n x) y))| :=
          Finset.abs_sum_le_sum_abs _ _
      _ ≤ dis π (odd (itin n x)) (x : ZMod (3 ^ a)) := by
          unfold dis
          apply Finset.sum_le_sum; intro y _
          rw [abs_mul, abs_of_nonneg (hπ0 y)]
          apply mul_le_mul_of_nonneg_left _ (hπ0 y)
          by_cases hag : agree a (odd (itin n x)) (x : ZMod (3 ^ a)) y
          · have := (Phi_eq_iff h hh (itin n x) (x : ZMod (3 ^ a)) y).2 hag
            rw [if_pos hag, this]; simp
          · rw [if_neg hag, abs_le]
            constructor <;> linarith [hg0 (Phi h (itin n x) (x : ZMod (3 ^ a))),
              hg1 (Phi h (itin n x) (x : ZMod (3 ^ a))), hg0 (Phi h (itin n x) y),
              hg1 (Phi h (itin n x) y)]
  rw [hπg, ← mul_sub, abs_mul, ← Finset.sum_sub_distrib]
  have h2n : (0:ℝ) < 1 / 2 ^ n := by positivity
  rw [abs_of_pos h2n]
  apply mul_le_mul_of_nonneg_left _ h2n.le
  calc |∑ x ∈ Finset.Ico N (N + 2 ^ n), (g (((Tn n x : ℤ)) : ZMod (3 ^ a)) - H (itin n x))|
      ≤ ∑ x ∈ Finset.Ico N (N + 2 ^ n), |g (((Tn n x : ℤ)) : ZMod (3 ^ a)) - H (itin n x)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ _ := Finset.sum_le_sum (fun x _ => hpt x)

/-- The sharpened sum is at most the binomial tail, so `block_tv_sharp` implies `block_tv`. -/
theorem sharp_sum_le_tail {a : ℕ} (π : ZMod (3 ^ a) → ℝ) (hπ0 : ∀ y, 0 ≤ π y)
    (hπ1 : ∑ y, π y = 1) (N : ℤ) (n : ℕ) :
    ∑ x ∈ Finset.Ico N (N + 2 ^ n), dis π (odd (itin n x)) (x : ZMod (3 ^ a))
      ≤ ∑ j ∈ Finset.range a, (Nat.choose n j : ℝ) := by
  classical
  have hcnt : ∑ x ∈ Finset.Ico N (N + 2 ^ n), (if odd (itin n x) < a then (1:ℝ) else 0)
      = ∑ j ∈ Finset.range a, (Nat.choose n j : ℝ) := by
    rw [window_sum N n (fun w => if odd w < a then (1:ℝ) else 0), ← wsum_eq_sum]
    exact lowcount_eq n a
  rw [← hcnt]
  apply Finset.sum_le_sum; intro x _
  by_cases hb : odd (itin n x) < a
  · rw [if_pos hb]; exact dis_le_one π hπ0 hπ1 _ _
  · rw [if_neg hb, dis_eq_zero_of_ge π (by omega)]

end SharpTV

#print axioms SharpTV.block_tv_sharp
#print axioms SharpTV.Phi_eq_iff
#print axioms SharpTV.sharp_sum_le_tail
#print axioms SharpTV.dis_eq_one_sub
#print axioms SharpTV.dis_eq_zero_of_ge
