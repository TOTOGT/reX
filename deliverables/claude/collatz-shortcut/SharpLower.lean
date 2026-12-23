import Mathlib
import CutMatPersist
import OrderThree

/-!
# Lower bound for the folded fullness threshold: `k*(m) ≥ 2^(m-2) + 5` for `m ≥ 8`

`not_Full_of_lt`: if `8 ≤ m` and `k < 2^(m-2) + 5` then `¬ Full k m`.

Hand proof (class `b = 5`): a key with `3^b = 3^5` in `ZMod (2^m)` has `b ≡ 5 (mod 2^(m-2))` (`orderOf_three`),
and `b ≤ k < 2^(m-2)+5` forces `b = 5`. With `5` odd steps among `k`, `2^k T^k r = 3^5 r + off`, and
`off ≤ 2^(k-5) (3^5 - 2^5)` (`off_le`, induction on the word), so `T^k r ≤ 249 < 255`. Hence the key `(5, 255)` never occurs.

Status: see the axiom audit at the end of the file (standard axioms only, no `sorry`) once compiled.
-/

namespace CutFolded
open ShortcutSelection

lemma T_nonneg {x : ℤ} (h : 0 ≤ x) : 0 ≤ T x := by
  unfold T; split_ifs <;> omega

lemma Tn_nonneg : ∀ (n : ℕ) (x : ℤ), 0 ≤ x → 0 ≤ Tn n x
  | 0, _, h => h
  | n + 1, x, h => Tn_nonneg n (T x) (T_nonneg h)

lemma odd_le_length : ∀ (w : List Bool), odd w ≤ w.length
  | [] => by simp [odd]
  | c :: w => by
    have := odd_le_length w
    cases c <;> simp [odd] <;> omega

lemma off_le : ∀ (w : List Bool),
    off w ≤ 2 ^ (w.length - odd w) * (3 ^ odd w - 2 ^ odd w)
  | [] => by simp [off, odd]
  | c :: w => by
    have ih := off_le w
    have hle := odd_le_length w
    cases c
    · have h1 : (false :: w).length - odd (false :: w) = (w.length - odd w) + 1 := by
        simp [odd]; omega
      have h2 : odd (false :: w) = odd w := by simp [odd]
      rw [h1, h2]
      simp only [off, pow_succ]
      nlinarith
    · have h1 : (true :: w).length - odd (true :: w) = (w.length - odd w) := by
        simp [odd]; omega
      have h2 : odd (true :: w) = odd w + 1 := by simp [odd]; omega
      rw [h1, h2]
      simp only [off]
      have hE : (1 : ℤ) ≤ 2 ^ (w.length - odd w) := one_le_pow₀ (by norm_num)
      have hA : (0 : ℤ) ≤ 3 ^ odd w := by positivity
      have : (3 : ℤ) ^ odd w ≤ 2 ^ (w.length - odd w) * 3 ^ odd w := by nlinarith
      rw [pow_succ, pow_succ]
      nlinarith

lemma Tn_le_of_five {k : ℕ} {r : ℤ} (h1 : r < 2 ^ k) (hb : odd (itin k r) = 5) :
    Tn k r ≤ 249 := by
  have hk : 5 ≤ k := by
    have := odd_le_length (itin k r); rwa [itin_length, hb] at this
  have h := affine_composition (itin k r) r (follows_itin k r)
  rw [itin_length, hb] at h
  have ho := off_le (itin k r)
  rw [itin_length, hb] at ho
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 5 := ⟨k - 5, by omega⟩
  have hj : j + 5 - 5 = j := by omega
  rw [hj] at ho
  have hE : (1 : ℤ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
  have h2 : (2 : ℤ) ^ (j + 5) = 32 * 2 ^ j := by rw [pow_add]; ring
  rw [h2] at h h1
  by_contra hx
  push Not at hx
  have hx' : (250 : ℤ) ≤ Tn (j + 5) r := by omega
  nlinarith [mul_le_mul_of_nonneg_left hx' (by positivity : (0 : ℤ) ≤ 2 ^ j)]

theorem not_Full_of_lt {m k : ℕ} (hm : 8 ≤ m) (hk : k < 2 ^ (m - 2) + 5) : ¬ Full k m := by
  intro h
  obtain ⟨r, hr, ht, hb⟩ := h 5 (255 : ZMod (2 ^ m))
  rw [Finset.mem_Ico] at hr
  have hcle : odd (itin k r) ≤ k := by
    have := odd_le_length (itin k r); rwa [itin_length] at this
  have hord := OrderThree.orderOf_three m (by omega)
  have hmod : odd (itin k r) ≡ 5 [MOD 2 ^ (m - 2)] := by
    have hN0 : 0 < orderOf (3 : ZMod (2 ^ m)) := by rw [hord]; positivity
    have hu : IsUnit (3 : ZMod (2 ^ m)) :=
      IsUnit.of_mul_eq_one (a := (3 : ZMod (2 ^ m))) (3 ^ (orderOf (3 : ZMod (2 ^ m)) - 1))
        (by rw [← pow_succ', Nat.sub_add_cancel hN0]; exact pow_orderOf_eq_one _)
    have hb' : (hu.unit) ^ odd (itin k r) = (hu.unit) ^ 5 := by
      apply Units.ext; simpa using hb
    have := (pow_eq_pow_iff_modEq).1 hb'
    have h2 := orderOf_units (y := hu.unit)
    rw [IsUnit.unit_spec, hord] at h2
    rwa [← h2] at this
  have hN : 64 ≤ 2 ^ (m - 2) := by
    calc 64 = 2 ^ 6 := by norm_num
      _ ≤ 2 ^ (m - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hc5 : odd (itin k r) = 5 := by
    unfold Nat.ModEq at hmod
    rw [Nat.mod_eq_of_lt (by omega : 5 < 2 ^ (m - 2))] at hmod
    by_cases hlt : odd (itin k r) < 2 ^ (m - 2)
    · rwa [Nat.mod_eq_of_lt hlt] at hmod
    · exfalso
      push Not at hlt
      rw [Nat.mod_eq_sub_mod hlt, Nat.mod_eq_of_lt (by omega)] at hmod
      omega
  have hT := Tn_le_of_five hr.2 hc5
  have hT0 := Tn_nonneg k r hr.1
  have h255 : ((Tn k r : ℤ) : ZMod (2 ^ m)) = ((255 : ℤ) : ZMod (2 ^ m)) := by
    rw [ht]; push_cast; rfl
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h255
  have hpos : (0 : ℤ) < 255 - Tn k r := by omega
  have hle := Int.le_of_dvd hpos h255
  have h8 : (2 : ℤ) ^ 8 ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hm
  push_cast at hle
  omega

end CutFolded

#print axioms CutFolded.not_Full_of_lt
