import Mathlib

/-!
Combined file: parity-word affine composition (ParityAffine) + arithmetic core (PeriodicCriterion) + their link:
`eventually_periodic_iff`.  Hypothesis `w ≠ []`; `u` arbitrary.

Affine composition along a parity word for the shortcut map `T(x) = x/2` (x even), `(3x+1)/2` (x odd) on `ℤ`.
For a word `w : List Bool` (true = odd step) put `n = |w|`, `b = #true`, and `d(w)` recursively.
Main theorem: `x` follows `w` and ends at `y`  iff  `3^b * x + d = 2^n * y`  (all integers x, y).
In particular this is the equation `A x = U y - D` used in the eventually periodic criterion, with `D = d`.
-/

namespace PeriodicCriterion

theorem criterion (A U D E q : ℤ) (hq : q ≠ 0) (hc : IsCoprime U q) :
    (∃ x y : ℤ, A * x = U * y - D ∧ q * y = E) ↔ A * q ∣ U * E - D * q := by
  constructor
  · rintro ⟨x, y, h1, h2⟩
    refine ⟨x, ?_⟩
    have : U * E - D * q = A * q * x := by
      rw [← h2]; linear_combination (-q) * h1
    rw [this]
  · rintro ⟨k, hk⟩
    have h1 : q ∣ U * E := by
      have : U * E = q * (A * k + D) := by linear_combination hk
      exact ⟨_, this⟩
    have h2 : q ∣ E := hc.symm.dvd_of_dvd_mul_left h1
    obtain ⟨y, hy⟩ := h2
    refine ⟨k, y, ?_, hy.symm⟩
    have : q * (A * k) = q * (U * y - D) := by
      rw [hy] at hk; linear_combination (-1 : ℤ) * hk
    exact mul_left_cancel₀ hq this

/-- Uniqueness of the starting value. -/
theorem unique (A U D E q x x' y y' : ℤ) (hA : A ≠ 0) (hq : q ≠ 0)
    (h1 : A * x = U * y - D) (h2 : q * y = E) (h1' : A * x' = U * y' - D) (h2' : q * y' = E) :
    x = x' ∧ y = y' := by
  have hy : y = y' := mul_left_cancel₀ hq (h2.trans h2'.symm)
  subst hy
  exact ⟨mul_left_cancel₀ hA (h1.trans h1'.symm), rfl⟩

/-- `q = 2^n - 3^b` is odd (and nonzero) for `n ≥ 1`. -/
theorem q_odd (n b : ℕ) (hn : 1 ≤ n) : Odd ((2 : ℤ) ^ n - 3 ^ b) := by
  have h2 : Even ((2 : ℤ) ^ n) := (Int.even_pow.2 ⟨even_two, by omega⟩)
  have h3 : Odd ((3 : ℤ) ^ b) := Odd.pow (by decide)
  exact h2.sub_odd h3

theorem q_ne_zero (n b : ℕ) (hn : 1 ≤ n) : (2 : ℤ) ^ n - 3 ^ b ≠ 0 := by
  obtain ⟨k, hk⟩ := q_odd n b hn
  omega

theorem coprime_two_pow_q (m n b : ℕ) (hn : 1 ≤ n) : IsCoprime ((2 : ℤ) ^ m) ((2 : ℤ) ^ n - 3 ^ b) := by
  obtain ⟨k, hk⟩ := q_odd n b hn
  have : IsCoprime (2 : ℤ) ((2 : ℤ) ^ n - 3 ^ b) := ⟨-k, 1, by rw [hk]; ring⟩
  exact this.pow_left

end PeriodicCriterion

namespace ParityAffine

/-- The shortcut map. -/
def T (x : ℤ) : ℤ := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

/-- `follows w x y`: the successive parities of `x, T x, ...` are `w` and `T^|w| x = y`. -/
def follows : List Bool → ℤ → ℤ → Prop
  | [], x, y => x = y
  | c :: w, x, y => x % 2 = (if c then 1 else 0) ∧ follows w (T x) y

def bb : List Bool → ℕ
  | [] => 0
  | true :: w => bb w + 1
  | false :: w => bb w

def dd : List Bool → ℤ
  | [] => 0
  | true :: w => 3 ^ bb w + 2 * dd w
  | false :: w => 2 * dd w

theorem follows_iff : ∀ (w : List Bool) (x y : ℤ),
    follows w x y ↔ 3 ^ bb w * x + dd w = 2 ^ w.length * y
  | [], x, y => by simp [follows, bb, dd]
  | true :: w, x, y => by
    have ih := follows_iff w
    constructor
    · rintro ⟨hx, h⟩
      have hx' : x % 2 = 1 := by simpa using hx
      obtain ⟨k, rfl⟩ : ∃ k, x = 2 * k + 1 := ⟨x / 2, by omega⟩
      have hT : T (2 * k + 1) = 3 * k + 2 := by unfold T; split_ifs <;> omega
      rw [hT, ih] at h
      simp only [bb, dd, List.length_cons]
      rw [pow_succ, pow_succ]
      linear_combination 2 * h
    · intro h
      simp only [bb, dd, List.length_cons] at h
      have hx : x % 2 = 1 := by
        have h2 : (2 : ℤ) ∣ 3 ^ bb w * (3 * x + 1) := by
          have : 3 ^ bb w * (3 * x + 1) = 2 ^ (w.length + 1) * y - 2 * dd w := by
            rw [pow_succ, pow_succ] at h; linear_combination h
          rw [this]
          exact dvd_sub (dvd_mul_of_dvd_left (dvd_pow_self 2 (by omega)) _) (dvd_mul_right _ _)
        have h3 : (2 : ℤ) ∣ 3 * x + 1 := by
          have hc : IsCoprime (2 : ℤ) (3 ^ bb w) := by
            have : IsCoprime (2 : ℤ) 3 := ⟨-1, 1, by norm_num⟩
            exact this.pow_right
          exact hc.dvd_of_dvd_mul_left h2
        omega
      refine ⟨by simpa using hx, ?_⟩
      obtain ⟨k, rfl⟩ : ∃ k, x = 2 * k + 1 := ⟨x / 2, by omega⟩
      have hT : T (2 * k + 1) = 3 * k + 2 := by unfold T; split_ifs <;> omega
      rw [hT, ih]
      rw [pow_succ, pow_succ] at h
      have : 3 ^ bb w * (3 * k + 2) + dd w = 2 ^ w.length * y := by
        have h2 : 2 * (3 ^ bb w * (3 * k + 2) + dd w) = 2 * (2 ^ w.length * y) := by
          linear_combination h
        exact mul_left_cancel₀ (by norm_num) h2
      exact this
  | false :: w, x, y => by
    have ih := follows_iff w
    constructor
    · rintro ⟨hx, h⟩
      have hx' : x % 2 = 0 := by simpa using hx
      obtain ⟨k, rfl⟩ : ∃ k, x = 2 * k := ⟨x / 2, by omega⟩
      have hT : T (2 * k) = k := by unfold T; split_ifs <;> omega
      rw [hT, ih] at h
      simp only [bb, dd, List.length_cons]
      rw [pow_succ]
      linear_combination 2 * h
    · intro h
      simp only [bb, dd, List.length_cons] at h
      have hx : x % 2 = 0 := by
        have h2 : (2 : ℤ) ∣ 3 ^ bb w * x := by
          have : 3 ^ bb w * x = 2 ^ (w.length + 1) * y - 2 * dd w := by
            rw [pow_succ] at h; linear_combination h
          rw [this]
          exact dvd_sub (dvd_mul_of_dvd_left (dvd_pow_self 2 (by omega)) _) (dvd_mul_right _ _)
        have hc : IsCoprime (2 : ℤ) (3 ^ bb w) := by
          have : IsCoprime (2 : ℤ) 3 := ⟨-1, 1, by norm_num⟩
          exact this.pow_right
        have := hc.dvd_of_dvd_mul_left h2
        omega
      refine ⟨by simpa using hx, ?_⟩
      obtain ⟨k, rfl⟩ : ∃ k, x = 2 * k := ⟨x / 2, by omega⟩
      have hT : T (2 * k) = k := by unfold T; split_ifs <;> omega
      rw [hT, ih]
      rw [pow_succ] at h
      have h2 : 2 * (3 ^ bb w * k + dd w) = 2 * (2 ^ w.length * y) := by
        linear_combination h
      exact mul_left_cancel₀ (by norm_num) h2

end ParityAffine

namespace ParityAffine
open PeriodicCriterion

/-- Integer `x` follows prefix `u` to some `y` which then follows the nonempty period `w` back to itself
iff `3^b(u) * (2^|w| - 3^b(w))` divides `2^|u| * d(w) - d(u) * (2^|w| - 3^b(w))`. -/
theorem eventually_periodic_iff (u w : List Bool) (hw : w ≠ []) :
    (∃ x y : ℤ, follows u x y ∧ follows w y y) ↔
      3 ^ bb u * (2 ^ w.length - 3 ^ bb w) ∣
        2 ^ u.length * dd w - dd u * (2 ^ w.length - 3 ^ bb w) := by
  have hn : 1 ≤ w.length := List.length_pos_iff.2 hw
  have hq := PeriodicCriterion.q_ne_zero w.length (bb w) hn
  have hc := PeriodicCriterion.coprime_two_pow_q u.length w.length (bb w) hn
  have key := PeriodicCriterion.criterion (3 ^ bb u) (2 ^ u.length) (dd u) (dd w)
    ((2 : ℤ) ^ w.length - 3 ^ bb w) hq hc
  rw [← key]
  constructor
  · rintro ⟨x, y, h1, h2⟩
    rw [follows_iff] at h1 h2
    exact ⟨x, y, by linear_combination h1, by linear_combination (-1 : ℤ) * h2⟩
  · rintro ⟨x, y, h1, h2⟩
    refine ⟨x, y, ?_, ?_⟩ <;> rw [follows_iff]
    · linear_combination h1
    · linear_combination (-1 : ℤ) * h2

end ParityAffine

namespace ParityAffine

/-- Parity word of length `n` of the orbit of `x`. -/
def word : ℕ → ℤ → List Bool
  | 0, _ => []
  | n + 1, x => decide (x % 2 = 1) :: word n (T x)

theorem length_word : ∀ n x, (word n x).length = n
  | 0, _ => rfl
  | n + 1, x => by simp [word, length_word n]

theorem follows_word : ∀ n x, follows (word n x) x (T^[n] x)
  | 0, x => by simp [word, follows]
  | n + 1, x => by
    refine ⟨?_, ?_⟩
    · by_cases h : x % 2 = 1
      · simp [word, h]
      · have h0 : x % 2 = 0 := by omega
        simp [word, h, h0]
    · simpa [word, Function.iterate_succ] using follows_word n (T x)

theorem word_eq : ∀ n (x z : ℤ), (∀ i, (T^[i] x) % 2 = (T^[i] z) % 2) → word n x = word n z
  | 0, _, _, _ => rfl
  | n + 1, x, z, h => by
    have h0 : x % 2 = z % 2 := by simpa using h 0
    have h1 : word n (T x) = word n (T z) :=
      word_eq n (T x) (T z) (fun i => by simpa [Function.iterate_succ] using h (i + 1))
    simp [word, h0, h1]

/-- Two integers with the same infinite parity sequence are equal (2-adic argument). -/
theorem eq_of_same_parities (x z : ℤ) (h : ∀ i, (T^[i] x) % 2 = (T^[i] z) % 2) : x = z := by
  have key : ∀ n : ℕ, (2 : ℤ) ^ n ∣ x - z := by
    intro n
    have hx := (follows_iff _ _ _).1 (follows_word n x)
    have hz := (follows_iff _ _ _).1 (follows_word n z)
    rw [word_eq n x z h, length_word] at hx
    rw [length_word] at hz
    have hd : 3 ^ bb (word n z) * (x - z) = 2 ^ n * (T^[n] x - T^[n] z) := by
      linear_combination hx - hz
    have hdv : (2 : ℤ) ^ n ∣ 3 ^ bb (word n z) * (x - z) := ⟨_, hd⟩
    have hc : IsCoprime ((2 : ℤ) ^ n) (3 ^ bb (word n z)) := by
      have : IsCoprime (2 : ℤ) 3 := ⟨-1, 1, by norm_num⟩
      exact (this.pow_left).pow_right
    exact hc.dvd_of_dvd_mul_left hdv
  by_contra hne
  have hne' : x - z ≠ 0 := sub_ne_zero.2 hne
  have hd := Int.natAbs_dvd_natAbs.2 (key (x - z).natAbs)
  rw [Int.natAbs_pow] at hd
  have h1 := Nat.le_of_dvd (Int.natAbs_pos.2 hne') (by simpa using hd)
  have h2 := Nat.lt_two_pow_self (n := (x - z).natAbs)
  omega

/-- If the parity sequence of `y` is periodic with period `p`, then `T^[p] y = y`. -/
theorem return_of_periodic_parities (y : ℤ) (p : ℕ)
    (h : ∀ i, (T^[i] (T^[p] y)) % 2 = (T^[i] y) % 2) : T^[p] y = y :=
  eq_of_same_parities _ _ h

end ParityAffine

namespace ParityAffine

theorem dd_nonneg : ∀ w : List Bool, 0 ≤ dd w
  | [] => le_refl _
  | true :: w => by have := dd_nonneg w; simp only [dd]; positivity
  | false :: w => by have := dd_nonneg w; simp only [dd]; positivity

theorem T_pos {x : ℤ} (h : 0 < x) : 0 < T x := by unfold T; split_ifs <;> omega

theorem follows_pos : ∀ (w : List Bool) (x y : ℤ), follows w x y → 0 < x → 0 < y
  | [], x, y, h, hx => by simp only [follows] at h; omega
  | c :: w, x, y, h, hx => follows_pos w _ _ h.2 (T_pos hx)

/-- A positive integer on a cycle with nonempty word `w` forces `3^b(w) < 2^|w|` (Terras-type sign condition). -/
theorem pos_cycle_cond (w : List Bool) (hw : w ≠ []) (y : ℤ) (hy : 0 < y) (h : follows w y y) :
    (3 : ℤ) ^ bb w < 2 ^ w.length := by
  have e := (follows_iff w y y).1 h
  have hd := dd_nonneg w
  have hb : (0 : ℤ) < 3 ^ bb w := by positivity
  have : 3 ^ bb w * y ≤ 2 ^ w.length * y := by linarith
  have := le_of_mul_le_mul_right this hy
  rcases this.lt_or_eq with h1 | h1
  · exact h1
  · -- 3^b = 2^n is impossible for n ≥ 1 (parity)
    exfalso
    have hn : 1 ≤ w.length := List.length_pos_iff.2 hw
    have := PeriodicCriterion.q_odd w.length (bb w) hn
    obtain ⟨k, hk⟩ := this
    omega

/-- Positive integer starting values stay positive along the prefix, so for a positive realization
`x > 0` of `u` then `w`, the period point `y > 0` and `3^b(w) < 2^|w|`. -/
theorem pos_realization (u w : List Bool) (hw : w ≠ []) (x y : ℤ) (hx : 0 < x)
    (hu : follows u x y) (hper : follows w y y) : 0 < y ∧ (3 : ℤ) ^ bb w < 2 ^ w.length :=
  have hy := follows_pos u x y hu hx
  ⟨hy, pos_cycle_cond w hw y hy hper⟩

end ParityAffine

#print axioms ParityAffine.follows_iff
#print axioms ParityAffine.eventually_periodic_iff
#print axioms ParityAffine.return_of_periodic_parities
#print axioms ParityAffine.pos_realization
