import Mathlib
import CutMatPersist
import U7Keys

/-!
General rank saturation: for every `m ≥ 2` there is `k₀` with `rank (cutMat k m) = (4^m+20)/6`
for all `k ≥ k₀`.  Combines `U7Keys.key_occurs` (every key occurs at some level) with the
finite supremum over the `ordL m * 2^m` keys, persistence of fullness (`Full_mono`) and
`CutFolded.rank_cutMat_of_full_le` (fullness ⇒ exact rank, via `Sharp.sharp_eq`).
-/
namespace CutFolded
open ShortcutSelection

/-- The statement that a single key occurs at level `k` (monotone in `k`). -/
def Occ (k m b : ℕ) (t : ZMod (2 ^ m)) : Prop :=
  ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
      ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b

lemma Occ_succ {k m b : ℕ} {t : ZMod (2 ^ m)} (h : Occ k m b t) : Occ (k + 1) m b t := by
  obtain ⟨r, hr, ht, hb⟩ := h
  rw [Finset.mem_Ico] at hr
  refine ⟨2 * r, Finset.mem_Ico.2 ⟨by omega, by rw [pow_succ]; omega⟩, ?_, ?_⟩
  · rw [Tn_two_mul]; exact ht
  · rw [odd_itin_two_mul]; exact hb

lemma Occ_mono {k₀ m b : ℕ} {t : ZMod (2 ^ m)} (h : Occ k₀ m b t) : ∀ k, k₀ ≤ k → Occ k m b t := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact Occ_succ ih

lemma Occ_exists (m : ℕ) (hm : 2 ≤ m) (b : ℕ) (t : ZMod (2 ^ m)) : ∃ k, Occ k m b t := by
  have hR : 0 < Sharp.ordL m := Sharp.ordL_pos m (by omega)
  set o := Sharp.ordL m with ho
  have hb : 2 ^ (m + 1) ≤ 3 ^ (b + o * (m + 1)) := by
    calc 2 ^ (m + 1) ≤ 3 ^ (m + 1) := Nat.pow_le_pow_left (by norm_num) _
      _ ≤ 3 ^ (b + o * (m + 1)) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
  obtain ⟨k, r, h0, h1, h2, h3⟩ := U7Keys.key_occurs m (b + o * (m + 1)) hb (t.val : ℤ)
  refine ⟨k, r, Finset.mem_Ico.2 ⟨h0, h1⟩, ?_, ?_⟩
  · have h3' : (Tn k r : ℤ) ≡ ((t.val : ℕ) : ℤ) [ZMOD ((2 ^ m : ℕ) : ℤ)] := by
      push_cast; exact h3
    have := (ZMod.intCast_eq_intCast_iff _ _ _).2 h3'
    rw [this]; simp
  · have h3o : (3 : ZMod (2 ^ m)) ^ o = 1 := by
      rw [ho, ← Sharp.orderOf_eq_ordL m (by omega)]; exact pow_orderOf_eq_one _
    rw [h2, pow_add, pow_mul, h3o, one_pow, mul_one]

theorem rank_cutMat_eventually (m : ℕ) (hm : 2 ≤ m) :
    ∃ k₀, ∀ k ≥ k₀, (cutMat k m).rank = (4 ^ m + 20) / 6 := by
  classical
  have hR : 0 < Sharp.ordL m := Sharp.ordL_pos m (by omega)
  choose K hK using fun (p : ℕ × ℕ) => Occ_exists m hm p.1 (p.2 : ZMod (2 ^ m))
  let k₀ := (Finset.range (Sharp.ordL m) ×ˢ Finset.range (2 ^ m)).sup K
  have hfull : Full k₀ m := by
    intro b t
    have hb' : b % Sharp.ordL m < Sharp.ordL m := Nat.mod_lt _ hR
    have hle : K (b % Sharp.ordL m, t.val) ≤ k₀ :=
      Finset.le_sup (f := K) (Finset.mem_product.2 ⟨Finset.mem_range.2 hb',
        Finset.mem_range.2 (ZMod.val_lt t)⟩)
    obtain ⟨r, hr, ht, hb⟩ := Occ_mono (hK (b % Sharp.ordL m, t.val)) k₀ hle
    refine ⟨r, hr, ?_, ?_⟩
    · simpa using ht
    · rw [hb, ← Sharp.orderOf_eq_ordL m (by omega), pow_mod_orderOf]
  exact ⟨k₀, fun k hk => rank_cutMat_of_full_le hm hfull k hk⟩

end CutFolded

#print axioms CutFolded.rank_cutMat_eventually
