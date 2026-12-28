import Mathlib
import FoldedCount
import OrderThree
import FoldedRankBound
/-!
Sharpness of the folded rank bound (B1).  Over `ℚ`, the rows `(3^b mod 2^m, t)`,
`b < ordL m`, `t ∈ ℤ/2^m`, of the folded cut matrix span exactly the family `fam m` of
`HaarRank`, and that family is linearly independent (pairwise orthogonal nonzero vectors, shown
by translation antisymmetry; no complex numbers).  Hence the rank equals `FoldedCount.totalKeys m`
`= (4^m+20)/6`.  Not proved here: the link from `cutMat k m` to this folded matrix.
-/
open Finset
namespace HaarRank

abbrev Pt (m : ℕ) := Fin (2 ^ m) × Fin (2 ^ m)

def dotv {m : ℕ} (F G : Pt m → ℚ) : ℚ := ∑ c, F c * G c

lemma dotv_comm {m : ℕ} (F G : Pt m → ℚ) : dotv F G = dotv G F := by
  unfold dotv; exact Finset.sum_congr rfl fun c _ => mul_comm _ _

lemma toNat_lt (a : ℤ) (m : ℕ) : (a % 2 ^ m).toNat < 2 ^ m := by
  have h0 := Int.emod_nonneg a (show (2:ℤ) ^ m ≠ 0 by positivity)
  have h1 := Int.emod_lt_of_pos a (show (0:ℤ) < 2 ^ m by positivity)
  have : ((a % 2 ^ m).toNat : ℤ) < ((2 ^ m : ℕ) : ℤ) := by
    rw [Int.toNat_of_nonneg h0]; push_cast; exact h1
  exact_mod_cast this

def shiftPt (m : ℕ) (a b : ℤ) : Pt m :=
  (⟨(a % 2 ^ m).toNat, toNat_lt a m⟩, ⟨(b % 2 ^ m).toNat, toNat_lt b m⟩)

lemma fin_add_shift (m : ℕ) (x : Fin (2 ^ m)) (a : ℤ) :
    ((((x + ⟨(a % 2 ^ m).toNat, toNat_lt a m⟩ : Fin (2 ^ m)).val : ℕ)) : ℤ) ≡ (x.val : ℤ) + a [ZMOD 2 ^ m] := by
  have h0 := Int.emod_nonneg a (show (2:ℤ) ^ m ≠ 0 by positivity)
  rw [Fin.val_add]
  have : ((((x.val + (a % 2 ^ m).toNat) % 2 ^ m : ℕ)) : ℤ) = ((x.val : ℤ) + a % 2 ^ m) % 2 ^ m := by
    push_cast; rw [Int.toNat_of_nonneg h0]
  show ((((x.val + (a % 2 ^ m).toNat) % 2 ^ m : ℕ)) : ℤ) ≡ _ [ZMOD _]
  rw [this]
  exact (Int.mod_modEq _ _).trans ((Int.ModEq.refl _).add (Int.mod_modEq a _))

lemma phi_shift (m n σ τ : ℕ) (hn : n < m) (a b : ℤ) (c : Pt m) :
    Phi m n σ τ (c + shiftPt m a b) =
      psi n (τ : ℤ) ((((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) + (b - (σ : ℤ) * a)) := by
  unfold Phi
  apply psi_congr
  have hd : (2 : ℤ) ^ (n + 1) ∣ 2 ^ m := pow_dvd_pow 2 (by omega)
  have h1 := (fin_add_shift m c.2 b).of_dvd hd
  have h2 := (fin_add_shift m c.1 a).of_dvd hd
  have h3 := h1.sub (h2.mul_left (σ : ℤ))
  have e : ((c.2 : ℕ) : ℤ) + b - (σ : ℤ) * (((c.1 : ℕ) : ℤ) + a)
      = (((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) + (b - (σ : ℤ) * a) := by ring
  rw [e] at h3
  exact h3

lemma shift_mod (H w : ℤ) (hH : 0 < H) :
    (w + H) % (2 * H) = if w % (2 * H) < H then w % (2 * H) + H else w % (2 * H) - H := by
  have h0 : 0 ≤ w % (2 * H) := Int.emod_nonneg _ (by omega)
  have h1 : w % (2 * H) < 2 * H := Int.emod_lt_of_pos _ (by omega)
  have e : (w + H) % (2 * H) = (w % (2 * H) + H) % (2 * H) := by
    rw [Int.add_emod, Int.emod_eq_of_lt (show 0 ≤ H by omega) (show H < 2 * H by omega)]
  rw [e]
  split_ifs with h
  · exact Int.emod_eq_of_lt (by omega) (by omega)
  · rw [show w % (2 * H) + H = (w % (2 * H) - H) + (2 * H) * 1 by ring, Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt (by omega) (by omega)

lemma psi_flip (n : ℕ) (τ w : ℤ) (hτ0 : 0 ≤ τ) (hτ : τ < 2 ^ n) :
    psi n τ (w + 2 ^ n) = - psi n τ w := by
  have h := shift_mod ((2:ℤ) ^ n) w (by positivity)
  have e : (2:ℤ) * 2 ^ n = 2 ^ (n + 1) := by ring
  rw [e] at h
  have h0 : 0 ≤ w % 2 ^ (n + 1) := Int.emod_nonneg _ (by positivity)
  have h1 : w % 2 ^ (n + 1) < 2 ^ (n + 1) := Int.emod_lt_of_pos _ (by positivity)
  unfold psi
  rw [h]
  generalize w % 2 ^ (n + 1) = a at *
  generalize (2:ℤ) ^ (n + 1) = P at *
  generalize (2:ℤ) ^ n = H at *
  split_ifs <;> first | (exfalso; omega) | norm_num

lemma phi_flip_at (m n σ τ : ℕ) (hn : n < m) (hτ : τ < 2 ^ n) (a b : ℤ)
    (hδ : b - (σ : ℤ) * a ≡ 2 ^ n [ZMOD 2 ^ (n + 1)]) (c : Pt m) :
    Phi m n σ τ (c + shiftPt m a b) = - Phi m n σ τ c := by
  rw [phi_shift m n σ τ hn a b c]
  have : psi n (τ : ℤ) ((((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) + (b - (σ : ℤ) * a)) =
      psi n (τ : ℤ) ((((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) + 2 ^ n) :=
    psi_congr n _ _ _ (Int.ModEq.add_left _ hδ)
  rw [this, psi_flip n _ _ (by positivity) (by exact_mod_cast hτ)]
  rfl

lemma phi_inv_at (m n σ τ : ℕ) (hn : n < m) (a b : ℤ)
    (hδ : b - (σ : ℤ) * a ≡ 0 [ZMOD 2 ^ (n + 1)]) (c : Pt m) :
    Phi m n σ τ (c + shiftPt m a b) = Phi m n σ τ c := by
  rw [phi_shift m n σ τ hn a b c]
  unfold Phi
  have := Int.ModEq.add_left (((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) hδ
  rw [add_zero] at this
  exact psi_congr n _ _ _ this

lemma dot_flip {m : ℕ} (F G : Pt m → ℚ) (s : Pt m) (hF : ∀ c, F (c + s) = - F c)
    (hG : ∀ c, G (c + s) = G c) : dotv F G = 0 := by
  have h : dotv F G = dotv (fun c => F (c + s)) (fun c => G (c + s)) := by
    unfold dotv; exact (Equiv.sum_comp (Equiv.addRight s) (fun c => F c * G c)).symm
  have h2 : dotv (fun c => F (c + s)) (fun c => G (c + s)) = - dotv F G := by
    unfold dotv; rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun c _ => by
      show F (c + s) * G (c + s) = -(F c * G c)
      rw [hF, hG]; ring
  linarith

def oneF (m : ℕ) : Pt m → ℚ := fun _ => 1

lemma orth_const (m n σ τ : ℕ) (hn : n < m) (hτ : τ < 2 ^ n) :
    dotv (oneF m) (Phi m n σ τ) = 0 := by
  rw [dotv_comm]
  refine dot_flip _ _ (shiftPt m 0 (2 ^ n)) ?_ (fun c => rfl)
  intro c
  exact phi_flip_at m n σ τ hn hτ 0 (2 ^ n) (by simp [Int.ModEq]) c

lemma orth_lt (m n n' σ σ' τ τ' : ℕ) (hlt : n < n') (hn' : n' < m) (hτ' : τ' < 2 ^ n') :
    dotv (Phi m n σ τ) (Phi m n' σ' τ') = 0 := by
  rw [dotv_comm]
  refine dot_flip _ _ (shiftPt m 0 (2 ^ n')) ?_ ?_
  · intro c
    exact phi_flip_at m n' σ' τ' hn' hτ' 0 (2 ^ n') (by simp [Int.ModEq]) c
  · intro c
    refine phi_inv_at m n σ τ (by omega) 0 (2 ^ n') ?_ c
    have : (2:ℤ) ^ (n + 1) ∣ 2 ^ n' := pow_dvd_pow 2 (by omega)
    simpa [Int.modEq_zero_iff_dvd] using this

lemma orth_same_tau (m n σ τ τ' : ℕ) (hτ : τ < 2 ^ n) (hτ' : τ' < 2 ^ n) (hne : τ ≠ τ') :
    dotv (Phi m n σ τ) (Phi m n σ τ') = 0 := by
  unfold dotv
  refine Finset.sum_eq_zero fun c _ => ?_
  unfold Phi psi
  have h0 := Int.emod_nonneg ((((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ))) (show (2:ℤ) ^ (n+1) ≠ 0 by positivity)
  generalize ((((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ))) % 2 ^ (n + 1) = a at *
  have hτz : (τ : ℤ) < 2 ^ n := by exact_mod_cast hτ
  have hτz' : (τ' : ℤ) < 2 ^ n := by exact_mod_cast hτ'
  have hne' : (τ : ℤ) ≠ τ' := by exact_mod_cast hne
  generalize (2:ℤ) ^ n = H at *
  split_ifs <;> first | (exfalso; omega) | norm_num

lemma orth_same_n (m n σ σ' τ τ' : ℕ) (hn : n < m) (hτ' : τ' < 2 ^ n) (hτ : τ < 2 ^ n)
    (hσ : σ < σ') (hσ' : σ' < 2 ^ (n + 1)) :
    dotv (Phi m n σ τ) (Phi m n σ' τ') = 0 := by
  obtain ⟨e, u, hu, hd⟩ := Nat.exists_eq_two_pow_mul_odd (n := σ' - σ) (by omega)
  have he : e ≤ n := by
    by_contra hcon
    have : 2 ^ (n + 1) ≤ 2 ^ e := Nat.pow_le_pow_right (by norm_num) (by omega)
    have : 2 ^ e ≤ σ' - σ := by rw [hd]; exact Nat.le_mul_of_pos_right _ hu.pos
    omega
  obtain ⟨u', hu'⟩ := hu
  have hcop : IsCoprime ((u : ℤ)) (2 : ℤ) := ⟨1, -(u' : ℤ), by rw [hu']; push_cast; ring⟩
  obtain ⟨x, y, hxy⟩ := hcop.pow_right (n := n + 1)
  have hdz : (σ' : ℤ) - σ = 2 ^ e * u := by
    have := hd; zify [le_of_lt hσ] at this; exact this
  have h2 : (2 : ℤ) ^ e * 2 ^ (n - e) = 2 ^ n := by rw [← pow_add]; congr 1; omega
  have hxu : x * (u : ℤ) = 1 - y * 2 ^ (n + 1) := by linarith
  have key : (σ' : ℤ) * (2 ^ (n - e) * x) - σ * (2 ^ (n - e) * x) = 2 ^ n - 2 ^ (n + 1) * (y * 2 ^ n) := by
    have : ((σ' : ℤ) - σ) * (2 ^ (n - e) * x) = 2 ^ n * (x * u) := by
      rw [hdz]
      calc (2:ℤ) ^ e * u * (2 ^ (n - e) * x) = (2 ^ e * 2 ^ (n - e)) * (x * u) := by ring
        _ = _ := by rw [h2]
    rw [hxu] at this
    linarith [this, show (2:ℤ) ^ n * (1 - y * 2 ^ (n + 1)) = 2 ^ n - 2 ^ (n + 1) * (y * 2 ^ n) by ring]
  refine dot_flip _ _ (shiftPt m (2 ^ (n - e) * x) ((σ' : ℤ) * (2 ^ (n - e) * x))) ?_ ?_
  · intro c
    refine phi_flip_at m n σ τ hn hτ _ _ ?_ c
    rw [key]
    exact (Int.modEq_iff_dvd.2 ⟨y * 2 ^ n, by ring⟩)
  · intro c
    refine phi_inv_at m n σ' τ' hn _ _ ?_ c
    simp

/-! ### the index set and independence -/

def V (m : ℕ) (p : ℕ × ℕ × ℕ) : Pt m → ℚ :=
  if p.1 = m then oneF m else Phi m p.1 p.2.1 p.2.2

def Idx (m : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  insert (m, 0, 0) ((range m).biUnion fun n =>
    ((Ssig (n + 1)) ×ˢ (range (2 ^ n))).image fun q => (n, q.1, q.2))

lemma ssig_lt (L σ : ℕ) (h : σ ∈ Ssig L) (hL : 1 ≤ L) : σ < 2 ^ L := by
  unfold Ssig at h
  obtain ⟨b, _, rfl⟩ := mem_image.1 h
  haveI : NeZero (2 ^ L) := ⟨by positivity⟩
  exact ZMod.val_lt _

lemma mem_Idx (m : ℕ) (p : ℕ × ℕ × ℕ) : p ∈ Idx m ↔
    p = (m, 0, 0) ∨ (p.1 < m ∧ p.2.1 ∈ Ssig (p.1 + 1) ∧ p.2.2 < 2 ^ p.1) := by
  obtain ⟨n, σ, τ⟩ := p
  simp only [Idx, mem_insert, mem_biUnion, mem_range, mem_image, mem_product, Prod.mk.injEq]
  constructor
  · rintro (h | ⟨n', hn', ⟨σ', τ'⟩, ⟨h1, h2⟩, rfl, rfl, rfl⟩)
    · left; exact h
    · right; exact ⟨hn', h1, h2⟩
  · rintro (h | ⟨h1, h2, h3⟩)
    · left; exact h
    · right; exact ⟨n, h1, (σ, τ), ⟨h2, h3⟩, rfl, rfl, rfl⟩

lemma V_const (m : ℕ) : V m (m, 0, 0) = oneF m := by simp [V]
lemma V_reg (m n σ τ : ℕ) (h : n < m) : V m (n, σ, τ) = Phi m n σ τ := by
  simp [V, Nat.ne_of_lt h]

lemma orthV (m : ℕ) (p q : ℕ × ℕ × ℕ) (hp : p ∈ Idx m) (hq : q ∈ Idx m) (hne : p ≠ q) :
    dotv (V m p) (V m q) = 0 := by
  rcases (mem_Idx m p).1 hp with rfl | ⟨hp1, hp2, hp3⟩
  · rcases (mem_Idx m q).1 hq with rfl | ⟨hq1, hq2, hq3⟩
    · exact absurd rfl hne
    · obtain ⟨n, σ, τ⟩ := q
      simp only at hq1 hq2 hq3
      rw [V_const, V_reg m n σ τ hq1]
      exact orth_const m n σ τ hq1 hq3
  · rcases (mem_Idx m q).1 hq with rfl | ⟨hq1, hq2, hq3⟩
    · obtain ⟨n, σ, τ⟩ := p
      simp only at hp1 hp2 hp3
      rw [V_const, V_reg m n σ τ hp1, dotv_comm]
      exact orth_const m n σ τ hp1 hp3
    · obtain ⟨n, σ, τ⟩ := p
      obtain ⟨n', σ', τ'⟩ := q
      simp only at hp1 hp2 hp3 hq1 hq2 hq3
      rw [V_reg m n σ τ hp1, V_reg m n' σ' τ' hq1]
      rcases lt_trichotomy n n' with h | rfl | h
      · exact orth_lt m n n' σ σ' τ τ' h hq1 hq3
      · rcases lt_trichotomy σ σ' with h | rfl | h
        · exact orth_same_n m n σ σ' τ τ' hp1 hq3 hp3 h (ssig_lt _ _ hq2 (by omega))
        · have : τ ≠ τ' := fun h => hne (by rw [h])
          exact orth_same_tau m n σ τ τ' hp3 hq3 this
        · rw [dotv_comm]
          exact orth_same_n m n σ' σ τ' τ hp1 hp3 hq3 h (ssig_lt _ _ hp2 (by omega))
      · rw [dotv_comm]
        exact orth_lt m n' n σ' σ τ' τ h hp1 hp3

lemma normV (m : ℕ) (p : ℕ × ℕ × ℕ) (hp : p ∈ Idx m) : dotv (V m p) (V m p) ≠ 0 := by
  rcases (mem_Idx m p).1 hp with rfl | ⟨hp1, hp2, hp3⟩
  · rw [V_const]; unfold dotv oneF; simp
  · obtain ⟨n, σ, τ⟩ := p
    simp only at hp1 hp2 hp3
    rw [V_reg m n σ τ hp1]
    have hτm : τ < 2 ^ m := lt_of_lt_of_le hp3 (Nat.pow_le_pow_right (by norm_num) hp1.le)
    set c0 : Pt m := (⟨0, by positivity⟩, ⟨τ, hτm⟩) with hc0
    have h1 : Phi m n σ τ c0 = 1 := by
      unfold Phi psi
      simp only [hc0]
      have e1 : (τ : ℤ) % 2 ^ (n + 1) = τ := Int.emod_eq_of_lt (by positivity)
        (by have : (τ : ℤ) < 2 ^ n := by exact_mod_cast hp3
            have : (2:ℤ) ^ n ≤ 2 ^ (n + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
            omega)
      have e2 : (τ : ℤ) ≠ τ + 2 ^ n := by have : (0:ℤ) < 2 ^ n := by positivity
                                          omega
      simp [e1, e2]
    have h2 : Phi m n σ τ c0 * Phi m n σ τ c0 ≤ dotv (Phi m n σ τ) (Phi m n σ τ) := by
      unfold dotv
      exact Finset.single_le_sum (f := fun c => Phi m n σ τ c * Phi m n σ τ c)
        (fun c _ => mul_self_nonneg _) (Finset.mem_univ c0)
    rw [h1] at h2
    intro h; linarith

lemma li_of_orth {ι X : Type*} [Fintype X] (I : Finset ι) (v : ι → X → ℚ)
    (ho : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → ∑ c, v i c * v j c = 0)
    (hn : ∀ i ∈ I, ∑ c, v i c * v i c ≠ 0) : LinearIndependent ℚ (fun i : I => v i) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg j
  have hc : ∀ c, ∑ i : I, g i * v i c = 0 := fun c => by
    have := congrFun hg c
    simpa [Finset.sum_apply] using this
  have h1 : ∑ c, (∑ i : I, g i * v i c) * v j c = 0 :=
    Finset.sum_eq_zero fun c _ => by rw [hc c, zero_mul]
  have h2 : ∑ c, (∑ i : I, g i * v i c) * v j c = ∑ i : I, g i * ∑ c, v i c * v j c := by
    simp only [Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun c _ => by ring
  rw [h2, Finset.sum_eq_single j] at h1
  · rcases mul_eq_zero.1 h1 with h | h
    · exact h
    · exact absurd h (hn j.1 j.2)
  · intro b _ hb
    rw [ho b.1 b.2 j.1 j.2 (fun h => hb (Subtype.ext h)), mul_zero]
  · intro h; exact absurd (Finset.mem_univ j) h

theorem V_linearIndependent (m : ℕ) : LinearIndependent ℚ (fun i : Idx m => V m i) :=
  li_of_orth (Idx m) (V m) (fun i hi j hj hij => orthV m i j hi hj hij)
    (fun i hi => normV m i hi)

/-! ### the rows span the family -/

def rowF (m b : ℕ) (t : ℤ) : Pt m → ℚ :=
  fun c => if (t + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ) then 1 else 0

lemma rowsum (m b : ℕ) (P : ℕ → Prop) [DecidablePred P] (c : Pt m) :
    ∑ t ∈ (range (2 ^ m)).filter P, rowF m b (t : ℤ) c =
      if P ((((c.2 : ℕ) : ℤ) - 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ m).toNat then 1 else 0 := by
  set w : ℤ := ((c.2 : ℕ) : ℤ) - 3 ^ b * ((c.1 : ℕ) : ℤ) with hw
  set r := (w % 2 ^ m).toNat with hr
  have hr0 : 0 ≤ w % 2 ^ m := Int.emod_nonneg w (by positivity)
  have hrlt : r < 2 ^ m := toNat_lt w m
  have hrz : (r : ℤ) = w % 2 ^ m := Int.toNat_of_nonneg hr0
  have hrow : ∀ t ∈ range (2 ^ m), rowF m b (t : ℤ) c = if t = r then 1 else 0 := by
    intro t ht
    have ht' := mem_range.1 ht
    have hy0 : (0 : ℤ) ≤ ((c.2 : ℕ) : ℤ) := by positivity
    have hy1 : ((c.2 : ℕ) : ℤ) < 2 ^ m := by exact_mod_cast c.2.isLt
    unfold rowF
    have e := entry_iff (2 ^ m) (t : ℤ) (3 ^ b * ((c.1 : ℕ) : ℤ)) ((c.2 : ℕ) : ℤ) hy0 hy1
    have htz : (t : ℤ) % 2 ^ m = t := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast ht')
    rw [htz] at e
    by_cases h : t = r
    · have : ((t : ℤ) + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ) := e.2 (by rw [h, hrz])
      rw [if_pos this, if_pos h]
    · have : ¬ (((t : ℤ) + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ)) := by
        intro h'
        have := e.1 h'
        apply h
        have : (w % 2 ^ m) = t := this
        omega
      simp [this, h]
  rw [Finset.sum_filter]
  rw [Finset.sum_eq_single r]
  · rw [hrow r (mem_range.2 hrlt)]; simp
  · intro t ht hne
    rw [hrow t ht]; simp [hne]
  · intro h; exact absurd (mem_range.2 hrlt) h

lemma natmod (w : ℤ) (m n k : ℕ) (hn : n + 1 ≤ m) :
    ((w % 2 ^ m).toNat % 2 ^ (n + 1) = k) ↔ w % 2 ^ (n + 1) = (k : ℤ) := by
  have h0 := Int.emod_nonneg w (show (2:ℤ) ^ m ≠ 0 by positivity)
  have e : (((w % 2 ^ m).toNat % 2 ^ (n + 1) : ℕ) : ℤ) = w % 2 ^ (n + 1) := by
    push_cast; rw [Int.toNat_of_nonneg h0]; exact Int.emod_emod_of_dvd w (pow_dvd_pow 2 hn)
  constructor
  · intro h; rw [← e, h]
  · intro h; have : (((w % 2 ^ m).toNat % 2 ^ (n + 1) : ℕ) : ℤ) = k := by rw [e, h]
    exact_mod_cast this

lemma phi_rows (m n σ τ b : ℕ) (hn : n < m) (hb : (3 : ℤ) ^ b ≡ σ [ZMOD 2 ^ (n + 1)]) :
    Phi m n σ τ =
      (∑ t ∈ (range (2 ^ m)).filter (fun t => t % 2 ^ (n + 1) = τ), rowF m b (t : ℤ)) -
      ∑ t ∈ (range (2 ^ m)).filter (fun t => t % 2 ^ (n + 1) = τ + 2 ^ n), rowF m b (t : ℤ) := by
  funext c
  simp only [Pi.sub_apply, Finset.sum_apply]
  rw [rowsum, rowsum]
  simp only [natmod _ m n τ (by omega), natmod _ m n (τ + 2 ^ n) (by omega)]
  unfold Phi psi
  have hw : (((c.2 : ℕ) : ℤ) - (σ : ℤ) * ((c.1 : ℕ) : ℤ)) % 2 ^ (n + 1) =
      (((c.2 : ℕ) : ℤ) - 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ (n + 1) :=
    Int.ModEq.sub_left _ (Int.ModEq.mul_right _ hb.symm)
  rw [hw]
  push_cast
  rfl

lemma ordL_le (n m : ℕ) (hn : 1 ≤ n) (h : n ≤ m) : ordL n ≤ ordL m := by
  unfold ordL
  split_ifs with h1 h2 h2
  · exact Nat.pow_le_pow_right (by norm_num) (by omega)
  · omega
  · have : 2 ^ 1 ≤ 2 ^ (m - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  · omega

lemma V_mem (m : ℕ) (hm : 1 ≤ m) (p : ℕ × ℕ × ℕ) (hp : p ∈ Idx m) :
    V m p ∈ Submodule.span ℚ (Set.range
      (fun i : Fin (ordL m) × Fin (2 ^ m) => rowF m (i.1 : ℕ) (((i.2 : ℕ)) : ℤ))) := by
  have hmem : ∀ (b : ℕ) (hb : b < ordL m) (P : ℕ → Prop) [DecidablePred P],
      (∑ t ∈ (range (2 ^ m)).filter P, rowF m b (t : ℤ)) ∈ Submodule.span ℚ (Set.range
      (fun i : Fin (ordL m) × Fin (2 ^ m) => rowF m (i.1 : ℕ) (((i.2 : ℕ)) : ℤ))) := by
    intro b hb P _
    refine Submodule.sum_mem _ fun t ht => Submodule.subset_span ?_
    exact ⟨(⟨b, hb⟩, ⟨t, mem_range.1 (mem_filter.1 ht).1⟩), rfl⟩
  rcases (mem_Idx m p).1 hp with rfl | ⟨hp1, hp2, hp3⟩
  · have hb : 0 < ordL m := ordL_pos m hm
    have e : oneF m = ∑ t ∈ (range (2 ^ m)).filter (fun _ => True), rowF m 0 (t : ℤ) := by
      funext c; rw [Finset.sum_apply, rowsum]; simp [oneF]
    rw [V_const, e]; exact hmem 0 hb _
  · obtain ⟨n, σ, τ⟩ := p
    simp only at hp1 hp2 hp3
    rw [V_reg m n σ τ hp1]
    unfold Ssig at hp2
    obtain ⟨b0, hb0, hσ⟩ := mem_image.1 hp2
    have hb0' : b0 < ordL (n + 1) := mem_range.1 hb0
    have hb : b0 < ordL m := lt_of_lt_of_le hb0' (ordL_le (n + 1) m (by omega) (by omega))
    have hcong : (3 : ℤ) ^ b0 ≡ σ [ZMOD 2 ^ (n + 1)] := by
      rw [← hσ]; exact three_modeq n b0
    rw [phi_rows m n σ τ b0 hp1 hcong]
    exact Submodule.sub_mem _ (hmem b0 hb _) (hmem b0 hb _)

lemma card_Ssig_eq (L : ℕ) (hL : 1 ≤ L) : (Ssig L).card = ordL L := by
  unfold Ssig
  rw [Finset.card_image_of_injOn, Finset.card_range]
  intro b hb b' hb' h
  simp only [Finset.coe_range, Set.mem_Iio] at hb hb'
  haveI : NeZero (2 ^ L) := ⟨by positivity⟩
  have h2 : (3 : ZMod (2 ^ L)) ^ b = 3 ^ b' := ZMod.val_injective _ h
  by_cases h3 : 3 ≤ L
  · have ho : orderOf (3 : ZMod (2 ^ L)) = ordL L := by
      rw [OrderThree.orderOf_three L h3]; simp [ordL, h3]
    exact pow_injOn_Iio_orderOf (by rw [Set.mem_Iio, ho]; exact hb)
      (by rw [Set.mem_Iio, ho]; exact hb') h2
  · rcases (by omega : L = 1 ∨ L = 2) with rfl | rfl
    · simp [ordL] at hb hb'; omega
    · simp [ordL] at hb hb'
      interval_cases b <;> interval_cases b' <;> first | rfl | (exfalso; revert h2; decide)

lemma card_Idx (m : ℕ) (hm : 2 ≤ m) : (Idx m).card = FoldedCount.totalKeys m := by
  unfold Idx
  have hnot : (m, 0, 0) ∉ (range m).biUnion fun n =>
      ((Ssig (n + 1)) ×ˢ (range (2 ^ n))).image fun q => (n, q.1, q.2) := by
    intro h
    rw [mem_biUnion] at h
    obtain ⟨n, hn, h⟩ := h
    rw [mem_image] at h
    obtain ⟨q, _, hq⟩ := h
    have := congrArg Prod.fst hq
    simp at this
    have := mem_range.1 hn
    omega
  rw [Finset.card_insert_of_notMem hnot, Finset.card_biUnion]
  · have key : ∑ n ∈ range m, (image (fun q : ℕ × ℕ => (n, q.1, q.2))
        ((Ssig (n + 1)) ×ˢ (range (2 ^ n)))).card = ∑ n ∈ range m, ordL (n + 1) * 2 ^ n := by
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [Finset.card_image_of_injective, card_product, card_Ssig_eq _ (by omega), card_range]
      intro q q' h
      simp only [Prod.mk.injEq, true_and] at h
      exact Prod.ext h.1 h.2
    rw [key]
    have := sum_eq m hm
    omega
  · intro n _ n' _ hne
    show Disjoint _ _
    rw [Finset.disjoint_left]
    intro a ha hb
    rw [mem_image] at ha hb
    obtain ⟨q, _, rfl⟩ := ha
    obtain ⟨q', _, hq'⟩ := hb
    have := congrArg Prod.fst hq'
    simp at this
    exact hne this.symm

def foldedMat (m : ℕ) : Matrix (Fin (ordL m) × Fin (2 ^ m)) (Pt m) ℚ :=
  Matrix.of fun i c =>
    (if ((((i.2 : ℕ) : ℤ)) + 3 ^ (i.1 : ℕ) * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ)
      then (1 : ℚ) else 0)

lemma foldedMat_row (m : ℕ) :
    (foldedMat m).row = fun i : Fin (ordL m) × Fin (2 ^ m) => rowF m (i.1 : ℕ) ((i.2 : ℕ) : ℤ) := by
  funext i c; rfl

/-- Sharpness: the full family of rows `(3^b, t)`, `b < ordL m`, `t < 2^m` has rank exactly
`totalKeys m = (4^m+20)/6` over `ℚ`. -/
theorem folded_rank_eq (m : ℕ) (hm : 2 ≤ m) :
    (foldedMat m).rank = FoldedCount.totalKeys m := by
  apply le_antisymm
  · have h := folded_rank_le (ι := Fin (ordL m) × Fin (2 ^ m)) m hm
      (fun i => (i.1 : ℕ)) (fun i => ((i.2 : ℕ) : ℤ))
    unfold foldedMat
    exact h
  · rw [Matrix.rank_eq_finrank_span_row, foldedMat_row]
    have hli := V_linearIndependent m
    have h1 : Module.finrank ℚ (Submodule.span ℚ (Set.range fun i : Idx m => V m i)) = (Idx m).card := by
      rw [finrank_span_eq_card hli]; simp
    have hsub : Submodule.span ℚ (Set.range fun i : Idx m => V m i) ≤
        Submodule.span ℚ (Set.range
          (fun i : Fin (ordL m) × Fin (2 ^ m) => rowF m (i.1 : ℕ) ((i.2 : ℕ) : ℤ))) := by
      rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      exact V_mem m (by omega) i i.2
    rw [← card_Idx m hm, ← h1]
    exact Submodule.finrank_mono hsub

theorem folded_rank_eq_formula (m : ℕ) (hm : 2 ≤ m) : (foldedMat m).rank = (4 ^ m + 20) / 6 := by
  rw [folded_rank_eq m hm, FoldedCount.totalKeys_eq m hm]

end HaarRank
