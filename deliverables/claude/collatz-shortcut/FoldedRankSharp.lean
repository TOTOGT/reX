import Mathlib

/-!
Sharpness of the folded-rank bound, part 1: the Haar spanning vectors are pairwise orthogonal
(real inner product on `ZMod (2^m) × ZMod (2^m)`), hence linearly independent.
Each orthogonality is a sign flip under a translation of the group.
-/
namespace Sharp
open Finset

abbrev G (m : ℕ) := ZMod (2 ^ m) × ZMod (2 ^ m)

noncomputable def red (m L : ℕ) (h : L ≤ m) : ZMod (2 ^ m) →+* ZMod (2 ^ L) :=
  ZMod.castHom (pow_dvd_pow 2 h) (ZMod (2 ^ L))

noncomputable def Psi (n τ : ℕ) (w : ZMod (2 ^ (n + 1))) : ℝ :=
  (if w = (τ : ZMod (2 ^ (n + 1))) then 1 else 0) -
    (if w = (τ : ZMod (2 ^ (n + 1))) + 2 ^ n then 1 else 0)

lemma two_pow_self (L : ℕ) : (2 : ZMod (2 ^ L)) ^ L = 0 := by
  have := ZMod.natCast_self (2 ^ L); push_cast at this; exact this

lemma H2 (n : ℕ) : (2 : ZMod (2 ^ (n + 1))) ^ n + 2 ^ n = 0 := by
  calc (2 : ZMod (2 ^ (n + 1))) ^ n + 2 ^ n = 2 ^ (n + 1) := by ring
    _ = 0 := two_pow_self (n + 1)

lemma Psi_shift (n τ : ℕ) (w : ZMod (2 ^ (n + 1))) : Psi n τ (w + 2 ^ n) = - Psi n τ w := by
  have h2 := H2 n
  have e1 : (w + 2 ^ n = (τ : ZMod (2 ^ (n + 1)))) ↔ (w = τ + 2 ^ n) := by
    constructor <;> intro h
    · linear_combination h - h2
    · linear_combination h + h2
  have e2 : (w + 2 ^ n = (τ : ZMod (2 ^ (n + 1))) + 2 ^ n) ↔ (w = τ) := by
    constructor <;> intro h
    · linear_combination h
    · linear_combination h
  unfold Psi
  simp only [e1, e2]
  ring

lemma two_pow_ne (n : ℕ) : (2 : ZMod (2 ^ (n + 1))) ^ n ≠ 0 := by
  intro h
  have : ((2 ^ n : ℕ) : ZMod (2 ^ (n + 1))) = 0 := by push_cast; exact h
  rw [ZMod.natCast_eq_zero_iff] at this
  have := Nat.le_of_dvd (by positivity) this
  have h2 : 2 ^ n < 2 ^ (n + 1) := Nat.pow_lt_pow_right (by norm_num) (by omega)
  omega

lemma natcast_eq (n a b : ℕ) (ha : a < 2 ^ (n + 1)) (hb : b < 2 ^ (n + 1)) :
    ((a : ZMod (2 ^ (n + 1))) = b) ↔ a = b := by
  rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb]

lemma Psi_orth (n τ τ' : ℕ) (hτ : τ < 2 ^ n) (hτ' : τ' < 2 ^ n) (hne : τ ≠ τ')
    (w : ZMod (2 ^ (n + 1))) : Psi n τ w * Psi n τ' w = 0 := by
  have h2 : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
  have hp : (2 : ZMod (2 ^ (n + 1))) ^ n = ((2 ^ n : ℕ) : ZMod (2 ^ (n + 1))) := by push_cast; rfl
  have hA : ¬ ((τ : ZMod (2 ^ (n + 1))) = τ') := by
    rw [natcast_eq n _ _ (by omega) (by omega)]; exact hne
  have hB : ¬ ((τ : ZMod (2 ^ (n + 1))) = τ' + 2 ^ n) := by
    rw [hp, ← Nat.cast_add, natcast_eq n _ _ (by omega) (by omega)]; omega
  have hC : ¬ ((τ : ZMod (2 ^ (n + 1))) + 2 ^ n = τ') := by
    rw [hp, ← Nat.cast_add, natcast_eq n _ _ (by omega) (by omega)]; omega
  have hD : ¬ ((τ : ZMod (2 ^ (n + 1))) + 2 ^ n = τ' + 2 ^ n) := by
    intro h; apply hA; linear_combination h
  unfold Psi
  by_cases a1 : w = τ <;> by_cases a2 : w = (τ : ZMod (2 ^ (n + 1))) + 2 ^ n <;>
    by_cases b1 : w = τ' <;> by_cases b2 : w = (τ' : ZMod (2 ^ (n + 1))) + 2 ^ n <;>
    simp_all

lemma sum_flip {α : Type*} [AddCommGroup α] [Fintype α] (f : α → ℝ) (d : α)
    (h : ∀ c, f (c + d) = - f c) : ∑ c, f c = 0 := by
  have h1 : ∑ c, f (c + d) = ∑ c, f c :=
    Fintype.sum_equiv (Equiv.addRight d) _ _ (fun _ => rfl)
  simp only [h, Finset.sum_neg_distrib] at h1
  linarith

noncomputable def Phi (m n σ τ : ℕ) (c : G m) : ℝ :=
  if hn : n + 1 ≤ m then
    Psi n τ (red m (n + 1) hn c.2 - (σ : ZMod (2 ^ (n + 1))) * red m (n + 1) hn c.1)
  else 0

lemma Phi_add {m n : ℕ} (hn : n + 1 ≤ m) (σ τ : ℕ) (c d : G m) :
    Phi m n σ τ (c + d) = Psi n τ ((red m (n + 1) hn c.2 - (σ : ZMod (2 ^ (n + 1))) * red m (n + 1) hn c.1) +
      (red m (n + 1) hn d.2 - (σ : ZMod (2 ^ (n + 1))) * red m (n + 1) hn d.1)) := by
  simp only [Phi, dif_pos hn, Prod.fst_add, Prod.snd_add, map_add]
  congr 1; ring

lemma Phi_eq {m n : ℕ} (hn : n + 1 ≤ m) (σ τ : ℕ) (c : G m) :
    Phi m n σ τ c = Psi n τ (red m (n + 1) hn c.2 - (σ : ZMod (2 ^ (n + 1))) * red m (n + 1) hn c.1) := by
  unfold Phi; rw [dif_pos hn]

lemma red_two_pow {m L : ℕ} (h : L ≤ m) (k : ℕ) : red m L h ((2 : ZMod (2 ^ m)) ^ k) = (2 : ZMod (2 ^ L)) ^ k := by
  rw [map_pow, map_ofNat]

lemma Phi_shift_flip {m n : ℕ} (hn : n + 1 ≤ m) (σ τ : ℕ) (c : G m) :
    Phi m n σ τ (c + (0, (2 : ZMod (2 ^ m)) ^ n)) = - Phi m n σ τ c := by
  rw [Phi_add hn, Phi_eq hn, ← Psi_shift]
  simp [red_two_pow]

lemma pow_two_zero {a n : ℕ} (h : a + 1 ≤ n) : (2 : ZMod (2 ^ (a + 1))) ^ n = 0 :=
  pow_eq_zero_of_le h (two_pow_self (a + 1))

lemma Phi_shift_keep {m n n' : ℕ} (hn' : n' + 1 ≤ m) (h : n' + 1 ≤ n) (σ τ : ℕ) (c : G m) :
    Phi m n' σ τ (c + (0, (2 : ZMod (2 ^ m)) ^ n)) = Phi m n' σ τ c := by
  rw [Phi_add hn', Phi_eq hn']
  simp [red_two_pow, pow_two_zero h]


lemma exists_mul_eq (n : ℕ) (d : ZMod (2 ^ (n + 1))) (hd : d ≠ 0) :
    ∃ x : ZMod (2 ^ (n + 1)), d * x = 2 ^ n := by
  have hv : d.val ≠ 0 := fun h => hd ((ZMod.val_eq_zero d).1 h)
  obtain ⟨e, u, hu, hdu⟩ := Nat.exists_eq_two_pow_mul_odd hv
  have hlt : d.val < 2 ^ (n + 1) := ZMod.val_lt d
  have he : e ≤ n := by
    by_contra hcon
    have h1 : 2 ^ (n + 1) ≤ 2 ^ e := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ e ≤ d.val := by
      rw [hdu]; exact Nat.le_mul_of_pos_right _ hu.pos
    omega
  have hcop2 : Nat.Coprime 2 u := by
    rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_two]
    have := Nat.odd_iff.1 hu
    omega
  have hcop : Nat.Coprime u (2 ^ (n + 1)) := (Nat.Coprime.pow_left _ hcop2).symm
  let U := ZMod.unitOfCoprime u hcop
  have hd' : d = 2 ^ e * (u : ZMod (2 ^ (n + 1))) := by
    rw [← ZMod.natCast_zmod_val d, hdu]; push_cast; ring
  refine ⟨2 ^ (n - e) * ((U⁻¹ : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1))), ?_⟩
  have hU : ((U : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1))) = u := ZMod.coe_unitOfCoprime u hcop
  have hUU : ((U : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1))) *
      ((U⁻¹ : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1))) = 1 := Units.mul_inv U
  rw [hU] at hUU
  have hpow : (2 : ZMod (2 ^ (n + 1))) ^ e * 2 ^ (n - e) = 2 ^ n := by
    rw [← pow_add]; congr 1; omega
  rw [hd']
  calc (2 : ZMod (2 ^ (n + 1))) ^ e * (u : ZMod (2 ^ (n + 1))) *
        (2 ^ (n - e) * ((U⁻¹ : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1))))
      = (2 ^ e * 2 ^ (n - e)) * ((u : ZMod (2 ^ (n + 1))) * ((U⁻¹ : (ZMod (2 ^ (n + 1)))ˣ) : ZMod (2 ^ (n + 1)))) := by ring
    _ = 2 ^ n := by rw [hpow, hUU, mul_one]

def dot {m : ℕ} (u v : G m → ℝ) : ℝ := ∑ c, u c * v c

lemma dot_comm {m : ℕ} (u v : G m → ℝ) : dot u v = dot v u := by
  simp [dot, mul_comm]

noncomputable def vec (m : ℕ) : Option (ℕ × ℕ × ℕ) → (G m → ℝ)
  | none => fun _ => 1
  | some (n, σ, τ) => Phi m n σ τ

def Good (m : ℕ) : Option (ℕ × ℕ × ℕ) → Prop
  | none => True
  | some (n, σ, τ) => n + 1 ≤ m ∧ σ < 2 ^ (n + 1) ∧ τ < 2 ^ n

lemma orth_const {m n σ τ : ℕ} (hn : n + 1 ≤ m) :
    dot (fun _ : G m => (1 : ℝ)) (Phi m n σ τ) = 0 := by
  unfold dot
  simp only [one_mul]
  exact sum_flip _ (0, (2 : ZMod (2 ^ m)) ^ n) (fun c => Phi_shift_flip hn σ τ c)

lemma orth_high {m n n' σ τ σ' τ' : ℕ} (hn : n + 1 ≤ m) (hn' : n' + 1 ≤ m) (h : n' + 1 ≤ n) :
    dot (Phi m n σ τ) (Phi m n' σ' τ') = 0 := by
  unfold dot
  refine sum_flip _ (0, (2 : ZMod (2 ^ m)) ^ n) (fun c => ?_)
  simp only [Phi_shift_flip hn, Phi_shift_keep hn' h]
  ring

lemma orth_sigma {m n σ σ' τ τ' : ℕ} (hn : n + 1 ≤ m) (hσ : σ < 2 ^ (n + 1)) (hσ' : σ' < 2 ^ (n + 1))
    (hne : σ ≠ σ') : dot (Phi m n σ τ) (Phi m n σ' τ') = 0 := by
  have hd : ((σ : ZMod (2 ^ (n + 1))) - σ') ≠ 0 := by
    intro h
    apply hne
    have : (σ : ZMod (2 ^ (n + 1))) = σ' := sub_eq_zero.1 h
    exact (natcast_eq n σ σ' hσ hσ').1 this
  obtain ⟨x, hx⟩ := exists_mul_eq n _ hd
  let a : ZMod (2 ^ m) := ((x.val : ℕ) : ZMod (2 ^ m))
  let b : ZMod (2 ^ m) := (σ : ZMod (2 ^ m)) * a
  have hra : red m (n + 1) hn a = x := by
    show red m (n + 1) hn ((x.val : ℕ) : ZMod (2 ^ m)) = x
    rw [map_natCast]; exact ZMod.natCast_zmod_val x
  have hrb : red m (n + 1) hn b = (σ : ZMod (2 ^ (n + 1))) * x := by
    show red m (n + 1) hn ((σ : ZMod (2 ^ m)) * a) = _
    rw [map_mul, map_natCast, hra]
  unfold dot
  refine sum_flip _ (a, b) (fun c => ?_)
  rw [Phi_add hn, Phi_add hn, Phi_eq hn, Phi_eq hn]
  simp only [hra, hrb]
  have h1 : (σ : ZMod (2 ^ (n + 1))) * x - σ * x = 0 := sub_self _
  have h2 : (σ : ZMod (2 ^ (n + 1))) * x - σ' * x = 2 ^ n := by
    rw [← hx]; ring
  show Psi n τ _ * Psi n τ' _ = _
  simp only [h1, h2, add_zero]
  rw [Psi_shift]
  ring

lemma orth_tau {m n σ τ τ' : ℕ} (hτ : τ < 2 ^ n) (hτ' : τ' < 2 ^ n) (hne : τ ≠ τ') :
    dot (Phi m n σ τ) (Phi m n σ τ') = 0 := by
  unfold dot
  refine Finset.sum_eq_zero (fun c _ => ?_)
  by_cases hn : n + 1 ≤ m
  · rw [Phi_eq hn, Phi_eq hn]; exact Psi_orth n τ τ' hτ hτ' hne _
  · simp [Phi, hn]

lemma orth {m : ℕ} {j k : Option (ℕ × ℕ × ℕ)} (hj : Good m j) (hk : Good m k) (hne : j ≠ k) :
    dot (vec m j) (vec m k) = 0 := by
  rcases j with _ | ⟨n, σ, τ⟩ <;> rcases k with _ | ⟨n', σ', τ'⟩
  · exact absurd rfl hne
  · exact orth_const hk.1
  · rw [dot_comm]; exact orth_const hj.1
  · obtain ⟨hn, hσ, hτ⟩ := hj
    obtain ⟨hn', hσ', hτ'⟩ := hk
    rcases lt_trichotomy n n' with hlt | rfl | hgt
    · rw [dot_comm]; exact orth_high hn' hn hlt
    · by_cases hs : σ = σ'
      · subst hs
        have : τ ≠ τ' := fun h => hne (by rw [h])
        exact orth_tau hτ hτ' this
      · exact orth_sigma hn hσ hσ' hs
    · exact orth_high hn hn' hgt

lemma self_pos {m : ℕ} {j : Option (ℕ × ℕ × ℕ)} (hj : Good m j) : 0 < dot (vec m j) (vec m j) := by
  rcases j with _ | ⟨n, σ, τ⟩
  · unfold dot vec
    have : (0 : ℝ) < ∑ c : G m, (1 : ℝ) * 1 := by
      simp only [mul_one, Finset.sum_const, nsmul_eq_mul, mul_one]
      exact_mod_cast Finset.card_pos.2 Finset.univ_nonempty
    exact this
  · obtain ⟨hn, hσ, hτ⟩ := hj
    unfold dot vec
    let c0 : G m := (0, ((τ : ℕ) : ZMod (2 ^ m)))
    have h0 : Phi m n σ τ c0 = 1 := by
      rw [Phi_eq hn]
      have hr : red m (n + 1) hn (c0.2) = (τ : ZMod (2 ^ (n + 1))) := by simp [c0, red]
      have h1 : red m (n + 1) hn (c0.1) = 0 := by simp [c0]
      rw [hr, h1]
      unfold Psi
      have hne : ¬ ((τ : ZMod (2 ^ (n + 1))) = τ + 2 ^ n) := by
        intro h
        apply two_pow_ne n
        linear_combination -h
      simp [hne]
    have hle : Phi m n σ τ c0 * Phi m n σ τ c0 ≤ ∑ c, Phi m n σ τ c * Phi m n σ τ c :=
      Finset.single_le_sum (f := fun c => Phi m n σ τ c * Phi m n σ τ c)
        (fun _ _ => mul_self_nonneg _) (Finset.mem_univ c0)
    rw [h0] at hle
    linarith

theorem linind (m : ℕ) (J : Finset (Option (ℕ × ℕ × ℕ))) (hJ : ∀ j ∈ J, Good m j) :
    LinearIndependent ℝ (fun j : J => vec m j) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg k
  have hsum : ∀ w : G m → ℝ, dot (∑ i : J, g i • vec m i) w = ∑ i : J, g i * dot (vec m i) w := by
    intro w
    unfold dot
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun c _ => by ring))
  have h1 : ∑ i : J, g i * dot (vec m i) (vec m k) = 0 := by
    rw [← hsum, hg]; simp [dot]
  rw [Finset.sum_eq_single k] at h1
  · have hp := self_pos (hJ k k.2)
    rcases mul_eq_zero.1 h1 with h | h
    · exact h
    · exact absurd h hp.ne'
  · intro i _ hik
    rw [orth (hJ i i.2) (hJ k k.2) (fun h => hik (Subtype.ext h)), mul_zero]
  · intro h; exact absurd (Finset.mem_univ k) h

end Sharp
