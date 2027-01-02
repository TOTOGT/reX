import Mathlib

/-!
# T21: recursive rank identity, formalized (claude, 2026-12-24)

For a finite key set `S` of `Z_{2h} x Z_{2h}` (keys `(a,t)`, rows = indicator of the graph `y = a x + t`),
`rk (2h) S = #{(a, t mod h)} + rk h (P' S)` whenever `h` is a power of two (`recrank_pow2`), and for any `h`
under the hypothesis `hd` of `recrank`.  Real-valued proof: pair-sums are pullbacks from level `h`;
antiperiodic test functionals `f(y - a0 x)` split off one dimension per class `(a, t mod h)`.
-/

open Finset

namespace RecRank

/-- row of the key `k = (a,t)`: indicator of the graph `y = a*x + t` on `Z_n x Z_n`. -/
def row (n : ℕ) (k : ZMod n × ZMod n) : ZMod n × ZMod n → ℚ :=
  fun p => if p.2 = k.1 * p.1 + k.2 then 1 else 0

/-- row space of a key set. -/
noncomputable def V (n : ℕ) (S : Finset (ZMod n × ZMod n)) : Submodule ℚ (ZMod n × ZMod n → ℚ) :=
  Submodule.span ℚ (row n '' (S : Set (ZMod n × ZMod n)))

/-- rank of a key set. -/
noncomputable def rk (n : ℕ) (S : Finset (ZMod n × ZMod n)) : ℕ := Module.finrank ℚ (V n S)

variable (h : ℕ) [NeZero h]

/-- reduction mod h -/
def π : ZMod (2 * h) →+* ZMod h := ZMod.castHom (dvd_mul_left h 2) (ZMod h)

lemma two_h : (h : ZMod (2 * h)) + h = 0 := by
  have : ((2 * h : ℕ) : ZMod (2 * h)) = 0 := ZMod.natCast_self _
  push_cast at this
  rw [← two_mul]; exact this

lemma h_ne : (h : ZMod (2 * h)) ≠ 0 := by
  intro hh
  rw [ZMod.natCast_eq_zero_iff] at hh
  have := Nat.le_of_dvd (NeZero.pos h) hh
  have := NeZero.pos h
  omega

lemma π_natCast (n : ℕ) : π h (n : ZMod (2 * h)) = (n : ZMod h) := by
  simp [π]

lemma π_h : π h (h : ZMod (2 * h)) = 0 := by
  rw [π_natCast]; exact ZMod.natCast_self h

lemma π_eq_zero_iff (z : ZMod (2 * h)) : π h z = 0 ↔ z = 0 ∨ z = (h : ZMod (2 * h)) := by
  constructor
  · intro hz
    have hz' : π h ((z.val : ℕ) : ZMod (2 * h)) = 0 := by rwa [ZMod.natCast_zmod_val]
    rw [π_natCast, ZMod.natCast_eq_zero_iff] at hz'
    obtain ⟨c, hc⟩ := hz'
    have hlt := ZMod.val_lt z
    have hpos := NeZero.pos h
    have hc2 : c < 2 := by
      by_contra hcc
      push_neg at hcc
      have : h * 2 ≤ h * c := Nat.mul_le_mul_left h hcc
      omega
    interval_cases c
    · left
      have : z.val = 0 := by omega
      rw [← ZMod.natCast_zmod_val z, this]; simp
    · right
      have : z.val = h := by omega
      rw [← ZMod.natCast_zmod_val z, this]
  · rintro (rfl | rfl)
    · simp
    · exact π_h h

lemma π_surj (τ : ZMod h) : ∃ z, π h z = τ :=
  ⟨((τ.val : ℕ) : ZMod (2 * h)), by rw [π_natCast, ZMod.natCast_zmod_val]⟩

/-- the pullback of a function on `Z_h x Z_h` -/
noncomputable def Pb : (ZMod h × ZMod h → ℚ) →ₗ[ℚ] (ZMod (2 * h) × ZMod (2 * h) → ℚ) :=
  LinearMap.funLeft ℚ ℚ (fun p : ZMod (2 * h) × ZMod (2 * h) => (π h p.1, π h p.2))

lemma Pb_apply (g : ZMod h × ZMod h → ℚ) (p : ZMod (2 * h) × ZMod (2 * h)) :
    Pb h g p = g (π h p.1, π h p.2) := rfl

lemma Pb_inj : Function.Injective (Pb h) := by
  apply LinearMap.funLeft_injective_of_surjective
  rintro ⟨u, v⟩
  obtain ⟨a, ha⟩ := π_surj h u
  obtain ⟨b, hb⟩ := π_surj h v
  exact ⟨(a, b), by simp [ha, hb]⟩

lemma graph_iff (a t x y : ZMod (2 * h)) :
    (y = a * x + t ∨ y = a * x + (t + h)) ↔ π h y = π h a * π h x + π h t := by
  constructor
  · rintro (rfl | rfl) <;> simp [π_h, map_add, map_mul]
  · intro hy
    have : π h (y - (a * x + t)) = 0 := by simp [map_sub, map_add, map_mul, hy]
    rw [π_eq_zero_iff] at this
    rcases this with h0 | h0
    · left; exact sub_eq_zero.mp h0
    · right; rw [← add_assoc]; exact sub_eq_iff_eq_add.mp h0 |>.trans (by ring)

lemma row_add (a t : ZMod (2 * h)) :
    row (2 * h) (a, t) + row (2 * h) (a, t + h) = Pb h (row h (π h a, π h t)) := by
  funext p
  simp only [row, Pb_apply, Pi.add_apply]
  have key := graph_iff h a t p.1 p.2
  by_cases h1 : p.2 = a * p.1 + t
  · have h2 : ¬ (p.2 = a * p.1 + (t + h)) := by
      intro h2
      have e : a * p.1 + t = a * p.1 + (t + h) := h1.symm.trans h2
      have e2 : t = t + h := add_left_cancel e
      have : (h : ZMod (2 * h)) = 0 := by linear_combination (-1 : ZMod (2 * h)) * e2
      exact h_ne h this
    have h3 : π h p.2 = π h a * π h p.1 + π h t := key.mp (Or.inl h1)
    simp [h1, h2, h3, h_ne h]
  · by_cases h2 : p.2 = a * p.1 + (t + h)
    · have h3 : π h p.2 = π h a * π h p.1 + π h t := key.mp (Or.inr h2)
      simp [h1, h2, h3, h_ne h]
    · have h3 : ¬ π h p.2 = π h a * π h p.1 + π h t := fun h3 => (key.mpr h3).elim h1 h2
      simp [h1, h2, h3, h_ne h]


/-- lift of a residue mod h to `Z_{2h}` -/
def lift (τ : ZMod h) : ZMod (2 * h) := ((τ.val : ℕ) : ZMod (2 * h))

lemma π_lift (τ : ZMod h) : π h (lift h τ) = τ := by
  simp [lift, π_natCast, ZMod.natCast_zmod_val]

/-- antiperiodic test function attached to a residue class mod h -/
def f (τ : ZMod h) (z : ZMod (2 * h)) : ℚ :=
  (if z = lift h τ then 1 else 0) - (if z = lift h τ + h then 1 else 0)

lemma f_shift (τ : ZMod h) (z : ZMod (2 * h)) : f h τ (z + h) = - f h τ z := by
  have h2 := two_h h
  have e1 : z + h = lift h τ ↔ z = lift h τ + h := by
    constructor
    · intro e; linear_combination e - h2
    · intro e; linear_combination e + h2
  have e2 : z + h = lift h τ + h ↔ z = lift h τ := by
    constructor
    · intro e; linear_combination e
    · intro e; linear_combination e
  simp only [f, e1, e2]; ring

lemma f_zero (τ : ZMod h) (z : ZMod (2 * h)) (hz : π h z ≠ τ) : f h τ z = 0 := by
  have a1 : ¬ z = lift h τ := by
    rintro rfl; exact hz (π_lift h τ)
  have a2 : ¬ z = lift h τ + h := by
    rintro rfl; apply hz; simp [π_lift, π_h]
  simp [f, a1, a2]

lemma f_pm (τ : ZMod h) (z : ZMod (2 * h)) (hz : π h z = τ) : f h τ z = 1 ∨ f h τ z = -1 := by
  have : π h (z - lift h τ) = 0 := by simp [hz, π_lift]
  rw [π_eq_zero_iff] at this
  rcases this with e | e
  · have : z = lift h τ := sub_eq_zero.mp e
    left; simp [f, this, h_ne h]
  · have : z = lift h τ + h := by linear_combination e
    right
    have h3 : ¬ lift h τ + (h : ZMod (2*h)) = lift h τ := by
      intro e'; apply h_ne h; linear_combination e'
    simp [f, this, h3]

/-- the functional family -/
noncomputable def Lam0 : (ZMod (2 * h) × ZMod (2 * h) → ℚ) →ₗ[ℚ]
    (ZMod (2 * h) × ZMod h → ℚ) where
  toFun v := fun p => ∑ x, ∑ y, v (x, y) * f h p.2 (y - p.1 * x)
  map_add' v w := by
    funext p; simp [add_mul, Finset.sum_add_distrib]
  map_smul' c v := by
    funext p; simp [Finset.mul_sum, mul_assoc]

lemma Lam0_apply (v : ZMod (2 * h) × ZMod (2 * h) → ℚ) (p : ZMod (2 * h) × ZMod h) :
    Lam0 h v p = ∑ x, ∑ y, v (x, y) * f h p.2 (y - p.1 * x) := rfl

lemma sum_anti (F : ZMod (2 * h) → ℚ) (hF : ∀ y, F (y + h) = - F y) : ∑ y, F y = 0 := by
  have e : ∑ y, F y = ∑ y, F (y + h) :=
    (Equiv.sum_comp (Equiv.addRight (h : ZMod (2 * h))) F).symm
  have e2 : ∑ y, F (y + h) = - ∑ y, F y := by simp [hF]
  linarith

lemma Lam0_Pb (g : ZMod h × ZMod h → ℚ) : Lam0 h (Pb h g) = 0 := by
  funext p
  rw [Lam0_apply]
  simp only [Pi.zero_apply]
  apply Finset.sum_eq_zero
  intro x _
  apply sum_anti
  intro y
  simp only [Pb_apply, map_add]
  have : y + h - p.1 * x = (y - p.1 * x) + h := by ring
  rw [this, f_shift, π_h]; simp

lemma Lam0_row (S : Finset (ZMod (2 * h) × ZMod (2 * h)))
    (hd : ∀ k ∈ S, ∀ k' ∈ S, k.1 ≠ k'.1 → ∃ x, (k.1 - k'.1) * x = (h : ZMod (2 * h)))
    (k : ZMod (2 * h) × ZMod (2 * h)) (hk : k ∈ S) (p : ZMod (2 * h) × ZMod h)
    (hp : ∃ k' ∈ S, k'.1 = p.1) :
    Lam0 h (row (2 * h) k) p = if k.1 = p.1 then (2 * h : ℚ) * f h p.2 k.2 else 0 := by
  rw [Lam0_apply]
  have step : ∀ x : ZMod (2 * h), ∑ y, row (2 * h) k (x, y) * f h p.2 (y - p.1 * x)
      = f h p.2 ((k.1 - p.1) * x + k.2) := by
    intro x
    simp only [row]
    rw [Finset.sum_eq_single (k.1 * x + k.2)]
    · simp; ring_nf
    · intro y _ hy; simp [hy]
    · simp
  simp only [step]
  by_cases e : k.1 = p.1
  · simp [e]
  · rw [if_neg e]
    obtain ⟨k', hk', hk'1⟩ := hp
    obtain ⟨x1, hx1⟩ := hd k hk k' hk' (by rw [hk'1]; exact e)
    rw [hk'1] at hx1
    have e1 : ∑ x, f h p.2 ((k.1 - p.1) * x + k.2) = ∑ x, f h p.2 ((k.1 - p.1) * (x + x1) + k.2) :=
      (Equiv.sum_comp (Equiv.addRight x1) (fun x => f h p.2 ((k.1 - p.1) * x + k.2))).symm
    have e2 : ∀ x : ZMod (2 * h), f h p.2 ((k.1 - p.1) * (x + x1) + k.2)
        = - f h p.2 ((k.1 - p.1) * x + k.2) := by
      intro x
      rw [← f_shift]; congr 1; linear_combination hx1
    simp only [e2, Finset.sum_neg_distrib] at e1
    linarith


/-- classes `(a, t mod h)` met by `S` -/
def cls (S : Finset (ZMod (2 * h) × ZMod (2 * h))) : Finset (ZMod (2 * h) × ZMod h) :=
  S.image (fun k => (k.1, π h k.2))

/-- the pair set `P'(S)` : classes met twice, reduced mod h -/
def Pp (S : Finset (ZMod (2 * h) × ZMod (2 * h))) : Finset (ZMod h × ZMod h) :=
  (S.filter (fun k : ZMod (2 * h) × ZMod (2 * h) => (k.1, k.2 + (h : ZMod (2 * h))) ∈ S)).image (fun k => (π h k.1, π h k.2))

variable (S : Finset (ZMod (2 * h) × ZMod (2 * h)))

lemma U_le_V : (V h (Pp h S)).map (Pb h) ≤ V (2 * h) S := by
  unfold V
  rw [Submodule.map_span, Submodule.span_le]
  rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
  simp only [Pp, Finset.mem_coe, Finset.mem_image, Finset.mem_filter] at hs
  obtain ⟨k, ⟨hk, hk2⟩, rfl⟩ := hs
  have := row_add h k.1 k.2
  have e : Pb h (row h (π h k.1, π h k.2)) = row (2 * h) k + row (2 * h) (k.1, k.2 + h) := by
    rw [← row_add]
  show _ ∈ (Submodule.span ℚ (row (2 * h) '' (S : Set _)) : Submodule ℚ _)
  rw [e]
  exact add_mem (Submodule.subset_span ⟨k, hk, rfl⟩) (Submodule.subset_span ⟨_, hk2, rfl⟩)

lemma exists_rep : ∃ g : (cls h S) → ZMod (2 * h) × ZMod (2 * h),
    ∀ p, g p ∈ S ∧ ((g p).1, π h (g p).2) = p.1 := by
  have : ∀ p : cls h S, ∃ k, k ∈ S ∧ (k.1, π h k.2) = p.1 := fun p => by
    have := p.2
    simpa [cls] using this
  choose g hg using this
  exact ⟨g, fun p => hg p⟩


lemma finrank_U : Module.finrank ℚ ((V h (Pp h S)).map (Pb h)) = rk h (Pp h S) := by
  exact (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective (Pb h) (Pb_inj h) (V h (Pp h S)))).symm

variable (hd : ∀ k ∈ S, ∀ k' ∈ S, k.1 ≠ k'.1 → ∃ x, (k.1 - k'.1) * x = (h : ZMod (2 * h)))

/-- the functional map restricted to the row space -/
noncomputable def Lamv : V (2 * h) S →ₗ[ℚ] (cls h S → ℚ) :=
  (LinearMap.funLeft ℚ ℚ (Subtype.val : cls h S → ZMod (2 * h) × ZMod h)).comp
    ((Lam0 h).comp (V (2 * h) S).subtype)

include hd in
lemma Lamv_surj : Function.Surjective (Lamv h S) := by
  obtain ⟨g, hg⟩ := exists_rep h S
  have mem : ∀ p, row (2 * h) (g p) ∈ V (2 * h) S := fun p =>
    Submodule.subset_span ⟨g p, (hg p).1, rfl⟩
  have val : ∀ p q : cls h S, Lamv h S ⟨row (2 * h) (g p), mem p⟩ q
      = if q = p then (2 * h : ℚ) * f h p.1.2 (g p).2 else 0 := by
    intro p q
    have hq : ∃ k' ∈ S, k'.1 = q.1.1 := by
      have := q.2
      simp only [cls, Finset.mem_image] at this
      obtain ⟨k', hk', e⟩ := this
      exact ⟨k', hk', by rw [← e]⟩
    have := Lam0_row h S hd (g p) (hg p).1 q.1 hq
    simp only [Lamv, LinearMap.comp_apply, LinearMap.funLeft_apply, Submodule.subtype_apply]
    rw [this]
    have hp1 : (g p).1 = p.1.1 := by
      have := (hg p).2; exact congrArg Prod.fst this
    have hp2 : π h (g p).2 = p.1.2 := by
      have := (hg p).2; exact congrArg Prod.snd this
    by_cases hqp : q = p
    · subst hqp
      simp [hp1]
    · have hne : ¬ ((g p).1 = q.1.1 ∧ q.1.2 = p.1.2) := by
        rintro ⟨e1, e2⟩
        apply hqp
        apply Subtype.ext
        exact Prod.ext (by rw [← e1, hp1]) (by rw [e2])
      rw [if_neg hqp]
      by_cases e1 : (g p).1 = q.1.1
      · rw [if_pos e1]
        have : π h (g p).2 ≠ q.1.2 := by
          intro e; apply hne; exact ⟨e1, by rw [← e, hp2]⟩
        rw [f_zero h _ _ this]; simp
      · rw [if_neg e1]
  intro w
  have sp : ∀ p : cls h S, f h p.1.2 (g p).2 = 1 ∨ f h p.1.2 (g p).2 = -1 := fun p =>
    f_pm h _ _ (by have := (hg p).2; exact congrArg Prod.snd this)
  have hh : (2 * h : ℚ) ≠ 0 := by
    have := NeZero.pos h
    positivity
  refine ⟨∑ p, (w p / ((2 * h : ℚ) * f h p.1.2 (g p).2)) • (⟨row (2 * h) (g p), mem p⟩ : V (2 * h) S), ?_⟩
  funext q
  rw [map_sum]
  simp only [Finset.sum_apply, map_smul, Pi.smul_apply, val, smul_eq_mul]
  rw [Finset.sum_eq_single q]
  · have : f h q.1.2 (g q).2 ≠ 0 := by rcases sp q with e | e <;> simp [e]
    have hh' : (h : ℚ) ≠ 0 := by exact_mod_cast NeZero.ne h
    simp only [if_true]
    field_simp
  · intro p _ hp
    rw [if_neg (Ne.symm hp)]; simp
  · simp


include hd in
lemma lower : (cls h S).card + rk h (Pp h S) ≤ rk (2 * h) S := by
  set U := (V h (Pp h S)).map (Pb h) with hU
  have h1 := LinearMap.finrank_range_add_finrank_ker (Lamv h S)
  have hr : LinearMap.range (Lamv h S) = ⊤ := LinearMap.range_eq_top.mpr (Lamv_surj h S hd)
  rw [hr, finrank_top, Module.finrank_fintype_fun_eq_card, Fintype.card_coe] at h1
  have hsub : U ≤ (LinearMap.ker (Lamv h S)).map (V (2 * h) S).subtype := by
    intro u hu
    have huV : u ∈ V (2 * h) S := U_le_V h S hu
    obtain ⟨g, _, rfl⟩ := hu
    refine ⟨⟨Pb h g, huV⟩, ?_, rfl⟩
    show Lamv h S ⟨Pb h g, huV⟩ = 0
    simp [Lamv, Lam0_Pb]
  have h2 : Module.finrank ℚ U ≤ Module.finrank ℚ (LinearMap.ker (Lamv h S)) := by
    calc Module.finrank ℚ U ≤ Module.finrank ℚ ((LinearMap.ker (Lamv h S)).map (V (2 * h) S).subtype) :=
          Submodule.finrank_mono hsub
      _ = _ := Submodule.finrank_map_subtype_eq _ _
  rw [finrank_U] at h2
  unfold rk at *
  omega

include hd in
lemma upper : rk (2 * h) S ≤ (cls h S).card + rk h (Pp h S) := by
  set U := (V h (Pp h S)).map (Pb h) with hU
  obtain ⟨g, hg⟩ := exists_rep h S
  let reps : Finset (ZMod (2 * h) × ZMod (2 * h)) := Finset.univ.image g
  let W : Submodule ℚ (ZMod (2 * h) × ZMod (2 * h) → ℚ) := Submodule.span ℚ (row (2 * h) '' (reps : Set _))
  have hVW : V (2 * h) S ≤ U ⊔ W := by
    unfold V
    rw [Submodule.span_le]
    rintro _ ⟨k, hk, rfl⟩
    have hcl : (k.1, π h k.2) ∈ cls h S := Finset.mem_image.mpr ⟨k, hk, rfl⟩
    set p : cls h S := ⟨_, hcl⟩
    obtain ⟨hg1, hg2⟩ := hg p
    set k0 := g p with hk0
    have hg2' : (k0.1, π h k0.2) = (k.1, π h k.2) := hg2
    have e1 : k0.1 = k.1 := (Prod.mk.inj hg2').1
    have e2 : π h k0.2 = π h k.2 := (Prod.mk.inj hg2').2
    have hk0W : row (2 * h) k0 ∈ W :=
      Submodule.subset_span ⟨k0, Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨p, Finset.mem_univ _, hk0.symm⟩), rfl⟩
    have : π h (k.2 - k0.2) = 0 := by simp [e2]
    rcases (π_eq_zero_iff h _).mp this with e | e
    · have : k = k0 := by
        apply Prod.ext (e1.symm)
        exact sub_eq_zero.mp e
      rw [this]
      exact Submodule.mem_sup_right hk0W
    · have ek : k = (k0.1, k0.2 + h) := by
        refine Prod.ext e1.symm ?_
        show k.2 = k0.2 + h
        linear_combination e
      have hpair : (k0.1, k0.2 + (h : ZMod (2 * h))) ∈ S := by rw [← ek]; exact hk
      have hP : (π h k0.1, π h k0.2) ∈ Pp h S :=
        Finset.mem_image.mpr ⟨k0, Finset.mem_filter.mpr ⟨hg1, hpair⟩, rfl⟩
      have hUm : Pb h (row h (π h k0.1, π h k0.2)) ∈ U :=
        ⟨_, Submodule.subset_span ⟨_, hP, rfl⟩, rfl⟩
      have : row (2 * h) k = Pb h (row h (π h k0.1, π h k0.2)) - row (2 * h) k0 := by
        rw [← row_add, ek]; ring
      rw [this]
      exact sub_mem (Submodule.mem_sup_left hUm) (Submodule.mem_sup_right hk0W)
  have hW : Module.finrank ℚ W ≤ (cls h S).card := by
    have : W = Submodule.span ℚ (((reps.image (row (2 * h)) : Finset _) : Set _)) := by
      simp [W, Finset.coe_image]
    rw [this]
    calc _ ≤ (reps.image (row (2 * h))).card := finrank_span_finset_le_card _
      _ ≤ reps.card := Finset.card_image_le
      _ ≤ (Finset.univ : Finset (cls h S)).card := Finset.card_image_le
      _ = (cls h S).card := by simp
  have := Submodule.finrank_mono hVW
  have h3 := Submodule.finrank_add_le_finrank_add_finrank U W
  rw [finrank_U] at h3
  unfold rk at *
  omega

include hd in
/-- **Recursive rank identity** (T21) -/
theorem recrank : rk (2 * h) S = (cls h S).card + rk h (Pp h S) :=
  le_antisymm (upper h S hd) (lower h S hd)


/-- In `Z_{2^(j+1)}` every nonzero element has a multiple equal to `2^j`. -/
lemma pow2_exists (j : ℕ) (d : ZMod (2 * 2 ^ j)) (hd : d ≠ 0) :
    ∃ x : ZMod (2 * 2 ^ j), d * x = ((2 ^ j : ℕ) : ZMod (2 * 2 ^ j)) := by
  have hn : d.val ≠ 0 := by rwa [ne_eq, ZMod.val_eq_zero]
  obtain ⟨e, u, hu, hn'⟩ := Nat.exists_eq_two_pow_mul_odd hn
  have hlt := ZMod.val_lt d
  have hej : e ≤ j := by
    by_contra hc
    push Not at hc
    have h1 : 2 ^ (j + 1) ≤ 2 ^ e := Nat.pow_le_pow_right (by norm_num) hc
    have h2 : 2 ^ e ≤ d.val := by rw [hn']; exact Nat.le_mul_of_pos_right _ hu.pos
    have : 2 * 2 ^ j = 2 ^ (j + 1) := by ring
    omega
  have hcop : Nat.Coprime u (2 * 2 ^ j) := by
    have : 2 * 2 ^ j = 2 ^ (j + 1) := by ring
    rw [this]
    have h2 : Nat.Coprime u 2 := by
      have : ¬ 2 ∣ u := by
        rintro ⟨c, hc⟩; obtain ⟨m, hm⟩ := hu; omega
      exact ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr this).symm
    exact Nat.Coprime.pow_right _ h2
  let uu := ZMod.unitOfCoprime u hcop
  refine ⟨((uu⁻¹ : (ZMod (2 * 2 ^ j))ˣ) : ZMod (2 * 2 ^ j)) * (2 : ZMod (2 * 2 ^ j)) ^ (j - e), ?_⟩
  have hd' : d = (2 : ZMod (2 * 2 ^ j)) ^ e * (u : ZMod (2 * 2 ^ j)) := by
    rw [← ZMod.natCast_zmod_val d, hn']; push_cast; ring
  have hu1 : (u : ZMod (2 * 2 ^ j)) * ((uu⁻¹ : (ZMod (2 * 2 ^ j))ˣ) : ZMod (2 * 2 ^ j)) = 1 := by
    have : ((uu : (ZMod (2 * 2 ^ j))ˣ) : ZMod (2 * 2 ^ j)) = (u : ZMod (2 * 2 ^ j)) := rfl
    rw [← this]; exact_mod_cast uu.mul_inv
  have hp : (2 : ZMod (2 * 2 ^ j)) ^ e * (2 : ZMod (2 * 2 ^ j)) ^ (j - e) = 2 ^ j := by
    rw [← pow_add]; congr 1; omega
  rw [hd']; push_cast
  calc (2 : ZMod (2 * 2 ^ j)) ^ e * (u : ZMod (2 * 2 ^ j)) *
        (((uu⁻¹ : (ZMod (2 * 2 ^ j))ˣ) : ZMod (2 * 2 ^ j)) * 2 ^ (j - e))
      = (2 ^ e * 2 ^ (j - e)) * ((u : ZMod (2 * 2 ^ j)) * ((uu⁻¹ : (ZMod (2 * 2 ^ j))ˣ) : ZMod (2 * 2 ^ j))) := by ring
    _ = 2 ^ j := by rw [hp, hu1, mul_one]

/-- Recursive rank identity for `h = 2^j`: the hypothesis `hd` is automatic. -/
theorem recrank_pow2 (j : ℕ) (S : Finset (ZMod (2 * 2 ^ j) × ZMod (2 * 2 ^ j))) :
    rk (2 * 2 ^ j) S = (cls (2 ^ j) S).card + rk (2 ^ j) (Pp (2 ^ j) S) := by
  apply recrank
  intro k _ k' _ hne
  have := pow2_exists j (k.1 - k'.1) (sub_ne_zero.mpr hne)
  simpa using this

end RecRank

#print axioms RecRank.recrank
#print axioms RecRank.recrank_pow2
