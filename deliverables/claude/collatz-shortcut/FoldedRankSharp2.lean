import Mathlib
import FoldedCount
import OrderThree
import FoldedRankSharp

/-!
Sharpness of the folded-rank bound, parts 2 and 3: the rows of the full family span the Haar
vectors, and there are exactly `totalKeys m` of them.  Combined with `Sharp.linind` this gives
`totalKeys m <= rank` of the full-family matrix over `ZMod (2^m) x ZMod (2^m)`.
-/
namespace Sharp
open Finset

def row (m b : ℕ) (t : ZMod (2 ^ m)) : G m → ℝ := fun c => if t + 3 ^ b * c.1 = c.2 then 1 else 0

lemma Phi_eq_sum {m n σ τ b : ℕ} (hn : n + 1 ≤ m) (hσ : (σ : ZMod (2 ^ (n + 1))) = 3 ^ b) :
    Phi m n σ τ = ∑ t : ZMod (2 ^ m), Psi n τ (red m (n + 1) hn t) • row m b t := by
  funext c
  rw [Phi_eq hn, Finset.sum_apply]
  simp only [Pi.smul_apply, smul_eq_mul, row]
  rw [Finset.sum_eq_single (c.2 - 3 ^ b * c.1)]
  · have : (c.2 - 3 ^ b * c.1 + 3 ^ b * c.1 = c.2) := by ring
    rw [if_pos this, mul_one, map_sub, map_mul, map_pow, map_ofNat, hσ]
  · intro t _ ht
    have : ¬ (t + 3 ^ b * c.1 = c.2) := fun h => ht (by linear_combination h)
    simp [this]
  · intro h; exact absurd (Finset.mem_univ _) h

lemma const_eq_sum (m b : ℕ) : (fun _ : G m => (1 : ℝ)) = ∑ t : ZMod (2 ^ m), row m b t := by
  funext c
  rw [Finset.sum_apply]
  simp only [row]
  rw [Finset.sum_eq_single (c.2 - 3 ^ b * c.1)]
  · have : (c.2 - 3 ^ b * c.1 + 3 ^ b * c.1 = c.2) := by ring
    rw [if_pos this]
  · intro t _ ht
    have : ¬ (t + 3 ^ b * c.1 = c.2) := fun h => ht (by linear_combination h)
    simp [this]
  · intro h; exact absurd (Finset.mem_univ _) h

def Rep (m R : ℕ) : Option (ℕ × ℕ × ℕ) → Prop
  | none => True
  | some (n, σ, _) => ∃ b < R, (σ : ZMod (2 ^ (n + 1))) = 3 ^ b

noncomputable def A (m R : ℕ) : Matrix (Fin R × ZMod (2 ^ m)) (G m) ℝ :=
  Matrix.of fun i c => row m i.1 i.2 c

lemma vec_mem {m R : ℕ} (hR : 0 < R) {j : Option (ℕ × ℕ × ℕ)} (hg : Good m j) (hr : Rep m R j) :
    vec m j ∈ Submodule.span ℝ (Set.range (A m R).row) := by
  have hrow : ∀ (b : ℕ) (hb : b < R) (t : ZMod (2 ^ m)),
      row m b t ∈ Submodule.span ℝ (Set.range (A m R).row) :=
    fun b hb t => Submodule.subset_span ⟨(⟨b, hb⟩, t), rfl⟩
  rcases j with _ | ⟨n, σ, τ⟩
  · show (fun _ : G m => (1 : ℝ)) ∈ _
    rw [const_eq_sum m 0]
    exact Submodule.sum_mem _ (fun t _ => hrow 0 hR t)
  · obtain ⟨hn, _, _⟩ := hg
    obtain ⟨b, hb, hσ⟩ := hr
    show Phi m n σ τ ∈ _
    rw [Phi_eq_sum hn hσ]
    exact Submodule.sum_mem _ (fun t _ => Submodule.smul_mem _ _ (hrow b hb t))

theorem rank_ge (m R : ℕ) (hR : 0 < R) (J : Finset (Option (ℕ × ℕ × ℕ)))
    (hJ : ∀ j ∈ J, Good m j ∧ Rep m R j) : J.card ≤ (A m R).rank := by
  rw [Matrix.rank_eq_finrank_span_row]
  have hli := linind m J (fun j hj => (hJ j hj).1)
  have h1 := finrank_span_eq_card hli
  rw [Fintype.card_coe] at h1
  rw [← h1]
  refine Submodule.finrank_mono ?_
  rw [Submodule.span_le]
  rintro _ ⟨j, rfl⟩
  exact vec_mem hR (hJ j j.2).1 (hJ j j.2).2


def ordL (L : ℕ) : ℕ := if 3 ≤ L then 2 ^ (L - 2) else L

lemma ordL_pos (L : ℕ) (h : 1 ≤ L) : 0 < ordL L := by
  unfold ordL; split_ifs <;> first | positivity | omega

lemma ordL_mono {a b : ℕ} (ha : 1 ≤ a) (hab : a ≤ b) : ordL a ≤ ordL b := by
  unfold ordL
  by_cases h1 : 3 ≤ a
  · have h2 : 3 ≤ b := by omega
    simp only [h1, h2, if_true]
    exact Nat.pow_le_pow_right (by norm_num) (by omega)
  · by_cases h2 : 3 ≤ b
    · simp only [h1, h2, if_true, if_false]
      have : 2 ^ 1 ≤ 2 ^ (b - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
      omega
    · simp only [h1, h2, if_false]; exact hab

lemma orderOf_eq_ordL (L : ℕ) (hL : 1 ≤ L) : orderOf (3 : ZMod (2 ^ L)) = ordL L := by
  by_cases h : 3 ≤ L
  · have e : ordL L = 2 ^ (L - 2) := by simp [ordL, h]
    rw [e]; exact OrderThree.orderOf_three L h
  · have : L = 1 ∨ L = 2 := by omega
    rcases this with rfl | rfl
    · have e : ordL 1 = 1 := by decide
      rw [e, orderOf_eq_one_iff]
      show (3 : ZMod 2) = 1
      decide
    · have e : ordL 2 = 2 := by decide
      rw [e]
      haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      exact orderOf_eq_prime (by show (3 : ZMod 4) ^ 2 = 1; decide) (by show (3 : ZMod 4) ≠ 1; decide)

def Ssig (L : ℕ) : Finset ℕ := (range (ordL L)).image fun b => ((3 : ZMod (2 ^ L)) ^ b).val

lemma card_Ssig (L : ℕ) (hL : 1 ≤ L) : (Ssig L).card = ordL L := by
  unfold Ssig
  rw [card_image_of_injOn, card_range]
  intro a ha b hb hab
  have h1 : (3 : ZMod (2 ^ L)) ^ a = 3 ^ b := ZMod.val_injective _ hab
  have ha' : a ∈ Set.Iio (orderOf (3 : ZMod (2 ^ L))) := by
    rw [Set.mem_Iio, orderOf_eq_ordL L hL]; exact mem_range.1 ha
  have hb' : b ∈ Set.Iio (orderOf (3 : ZMod (2 ^ L))) := by
    rw [Set.mem_Iio, orderOf_eq_ordL L hL]; exact mem_range.1 hb
  exact pow_injOn_Iio_orderOf ha' hb' h1

def Jset (m : ℕ) : Finset (Option (ℕ × ℕ × ℕ)) :=
  Finset.insertNone ((range m).biUnion fun n =>
    ((Ssig (n + 1)) ×ˢ (range (2 ^ n))).image fun p => (n, p.1, p.2))

lemma card_Jset (m : ℕ) : (Jset m).card = 1 + ∑ n ∈ range m, ordL (n + 1) * 2 ^ n := by
  unfold Jset
  rw [Finset.card_insertNone, Finset.card_biUnion]
  · rw [add_comm]
    congr 1
    refine Finset.sum_congr rfl (fun n hn => ?_)
    rw [Finset.card_image_of_injective _ (by
      intro p q h
      simp only [Prod.mk.injEq, true_and] at h
      exact Prod.ext h.1 h.2), Finset.card_product, Finset.card_range,
      card_Ssig _ (by omega)]
  · intro x _ y _ hxy
    simp only [Function.onFun]
    rw [Finset.disjoint_left]
    intro a ha hb
    simp only [Finset.mem_image] at ha hb
    obtain ⟨p, _, rfl⟩ := ha
    obtain ⟨q, _, hq⟩ := hb
    simp only [Prod.mk.injEq] at hq
    exact hxy hq.1.symm

lemma sum_eq (m : ℕ) (hm : 2 ≤ m) :
    1 + ∑ n ∈ range m, ordL (n + 1) * 2 ^ n = FoldedCount.totalKeys m := by
  induction m, hm using Nat.le_induction with
  | base => simp [FoldedCount.totalKeys, sum_range_succ, ordL]
  | succ n hn ih =>
    have hs : FoldedCount.totalKeys (n + 1) =
        FoldedCount.totalKeys n + FoldedCount.levelKeys (n + 1) := by
      unfold FoldedCount.totalKeys
      rw [Finset.sum_Icc_succ_top (by omega)]
      ring
    have hl : FoldedCount.levelKeys (n + 1) = 2 ^ (n - 1) * 2 ^ n := by
      unfold FoldedCount.levelKeys
      rw [show n + 1 - 2 = n - 1 by omega, show n + 1 - 1 = n by omega]
    have ho : ordL (n + 1) = 2 ^ (n - 1) := by
      simp only [ordL, show 3 ≤ n + 1 by omega, if_true]
      rw [show n + 1 - 2 = n - 1 by omega]
    rw [hs, hl, ← ih, sum_range_succ, ho]
    ring

lemma Jset_good (m : ℕ) : ∀ j ∈ Jset m, Good m j ∧ Rep m (ordL m) j := by
  intro j hj
  unfold Jset at hj
  rw [Finset.mem_insertNone] at hj
  rcases j with _ | ⟨n, σ, τ⟩
  · exact ⟨trivial, trivial⟩
  · have hj' := hj (n, σ, τ) rfl
    simp only [Finset.mem_biUnion, Finset.mem_image, Finset.mem_product, Finset.mem_range,
      Prod.mk.injEq] at hj'
    obtain ⟨n', hn', ⟨σ', τ'⟩, ⟨hs, ht⟩, hn1, hσ1, hτ1⟩ := hj'
    subst hn1; subst hσ1; subst hτ1
    unfold Ssig at hs
    rw [Finset.mem_image] at hs
    obtain ⟨b, hb, hbs⟩ := hs
    rw [Finset.mem_range] at hb
    refine ⟨⟨hn', ?_, ht⟩, ?_⟩
    · rw [← hbs]; exact ZMod.val_lt _
    · refine ⟨b, lt_of_lt_of_le hb (ordL_mono (by omega) (by omega)), ?_⟩
      rw [← hbs]; exact ZMod.natCast_zmod_val _

theorem sharp_ge (m : ℕ) (hm : 2 ≤ m) : FoldedCount.totalKeys m ≤ (A m (ordL m)).rank := by
  rw [← sum_eq m hm, ← card_Jset]
  exact rank_ge m (ordL m) (ordL_pos m (by omega)) (Jset m) (Jset_good m)

end Sharp
