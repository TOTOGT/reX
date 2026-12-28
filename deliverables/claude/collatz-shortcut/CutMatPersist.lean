import Mathlib
import CutMatSharp

/-!
Persistence of fullness in `k`, so the exact rank holds for ALL `k ≥ k₀` once fullness holds at `k₀`.
`Full k m`: every pair `(3^b, t)` occurs as `(3^(odd (itin k r)), T^k r mod 2^m)` for some `0 ≤ r < 2^k`.
`Full_succ`: `Full k m → Full (k+1) m` (r ↦ 2r; the extra first step is even, so `T^(k+1)(2r) = T^k r` and the odd count is unchanged).
`rank_cutMat_of_full_le`: `2 ≤ m`, `Full k₀ m`, `k₀ ≤ k` give `rank (cutMat k m) = (4^m+20)/6`.
-/

namespace CutFolded
open ShortcutSelection

def Full (k m : ℕ) : Prop :=
  ∀ (b : ℕ) (t : ZMod (2 ^ m)), ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
    ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b

lemma Tn_two_mul (k : ℕ) (r : ℤ) : Tn (k + 1) (2 * r) = Tn k r := by
  have : T (2 * r) = r := by unfold T; split_ifs <;> omega
  simp [Tn, this]

lemma odd_itin_two_mul (k : ℕ) (r : ℤ) : odd (itin (k + 1) (2 * r)) = odd (itin k r) := by
  have h1 : T (2 * r) = r := by unfold T; split_ifs <;> omega
  have h2 : par (2 * r) = false := by unfold par; simp
  simp [itin, h1, h2, odd]

lemma Full_succ {k m : ℕ} (h : Full k m) : Full (k + 1) m := by
  intro b t
  obtain ⟨r, hr, ht, hb⟩ := h b t
  rw [Finset.mem_Ico] at hr
  refine ⟨2 * r, Finset.mem_Ico.2 ⟨by omega, by rw [pow_succ]; omega⟩, ?_, ?_⟩
  · rw [Tn_two_mul]; exact ht
  · rw [odd_itin_two_mul]; exact hb

lemma Full_mono {k₀ m : ℕ} (h : Full k₀ m) : ∀ k, k₀ ≤ k → Full k m := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact Full_succ ih

theorem rank_cutMat_of_full_le {k₀ m : ℕ} (hm : 2 ≤ m) (h : Full k₀ m) (k : ℕ) (hk : k₀ ≤ k) :
    (cutMat k m).rank = (4 ^ m + 20) / 6 :=
  cutMat_rank_eq_of_full k m hm (Full_mono h k hk)

end CutFolded
