import Mathlib

/-- Weighted floored sum of a list of (weight, value) pairs at scale S. -/
def fsum (S : ℕ) : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (w, a) :: t => w * (a / S) + fsum S t

def wsum : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (w, a) :: t => w * a + wsum t

def wtot : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (w, _) :: t => w + wtot t

/-- S * floored sum <= exact weighted sum. -/
theorem fsum_le (S : ℕ) (l : List (ℕ × ℕ)) : S * fsum S l ≤ wsum l := by
  induction l with
  | nil => simp [fsum, wsum]
  | cons p t ih =>
    obtain ⟨w, a⟩ := p
    simp only [fsum, wsum]
    have h1 : S * (a / S) ≤ a := Nat.mul_div_le a S
    calc S * (w * (a / S) + fsum S t) = w * (S * (a / S)) + S * fsum S t := by ring
      _ ≤ w * a + wsum t := Nat.add_le_add (Nat.mul_le_mul_left w h1) ih

/-- exact weighted sum < S * (floored sum + total weight), S > 0. -/
theorem wsum_lt (S : ℕ) (hS : 0 < S) (l : List (ℕ × ℕ)) : wsum l ≤ S * (fsum S l + wtot l) := by
  induction l with
  | nil => simp [fsum, wsum, wtot]
  | cons p t ih =>
    obtain ⟨w, a⟩ := p
    simp only [fsum, wsum, wtot]
    have h1 : a < S * (a / S + 1) := by
      have := Nat.lt_mul_div_succ a hS
      simpa [Nat.mul_comm] using this
    have h2 : w * a ≤ S * (w * (a / S) + w) := by
      calc w * a ≤ w * (S * (a / S + 1)) := Nat.mul_le_mul_left w h1.le
        _ = S * (w * (a / S) + w) := by ring
    calc w * a + wsum t ≤ S * (w * (a / S) + w) + S * (fsum S t + wtot t) := Nat.add_le_add h2 ih
      _ = S * (w * (a / S) + fsum S t + (w + wtot t)) := by ring

/-- Interval for X = C + sum w_h a_h with lo = C/S + fsum and E = 1 + total weight:
S*lo <= X < S*(lo+E). -/
theorem interval_of_sum (S C : ℕ) (hS : 0 < S) (l : List (ℕ × ℕ)) :
    S * (C / S + fsum S l) ≤ C + wsum l ∧ C + wsum l < S * ((C / S + fsum S l) + (1 + wtot l)) := by
  have hC1 : S * (C / S) ≤ C := Nat.mul_div_le C S
  have hC2 : C < S * (C / S + 1) := by
    have := Nat.lt_mul_div_succ C hS
    simpa [Nat.mul_comm] using this
  have h3 := fsum_le S l
  have h4 := wsum_lt S hS l
  constructor
  · calc S * (C / S + fsum S l) = S * (C / S) + S * fsum S l := by ring
      _ ≤ C + wsum l := Nat.add_le_add hC1 h3
  · -- C + wsum l < S*(C/S+1) + S*(fsum + wtot)   (strict from C)
    calc C + wsum l < S * (C / S + 1) + S * (fsum S l + wtot l) := Nat.add_lt_add_of_lt_of_le hC2 h4
      _ = S * ((C / S + fsum S l) + (1 + wtot l)) := by ring


/-- Ceiling division on naturals. -/
def cdiv (a b : ℕ) : ℕ := (a + b - 1) / b

theorem cdiv_le_iff {a b n : ℕ} (hb : 0 < b) : cdiv a b ≤ n ↔ a ≤ b * n := by
  unfold cdiv
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul hb]
  constructor
  · intro h
    have : a + b - 1 < n.succ * b := h
    rw [Nat.succ_mul] at this
    rw [Nat.mul_comm]; omega
  · intro h
    show a + b - 1 < n.succ * b
    rw [Nat.succ_mul]
    have : b * n = n * b := Nat.mul_comm _ _
    omega

/-- Interval ceiling certificate (A7): if S*lo <= X < S*(lo+E) and ceil(lo/P) = ceil((lo+E)/P) with P = 2^g,
then ceil(X/(S*P)) equals that common value.  Pure naturals, no floating point. -/
theorem interval_ceil (S P lo E X : ℕ) (hS : 0 < S) (hP : 0 < P)
    (h1 : S * lo ≤ X) (h2 : X < S * (lo + E))
    (hq : cdiv lo P = cdiv (lo + E) P) : cdiv X (S * P) = cdiv lo P := by
  have hSP : 0 < S * P := Nat.mul_pos hS hP
  apply le_antisymm
  · rw [cdiv_le_iff hSP]
    have h3 : lo + E ≤ P * cdiv (lo + E) P := (cdiv_le_iff hP).1 le_rfl
    rw [← hq] at h3
    calc X ≤ S * (lo + E) := h2.le
      _ ≤ S * (P * cdiv lo P) := Nat.mul_le_mul_left S h3
      _ = S * P * cdiv lo P := by ring
  · rw [cdiv_le_iff hP]
    have h3 : X ≤ S * P * cdiv X (S * P) := (cdiv_le_iff hSP).1 le_rfl
    have h4 : S * lo ≤ S * (P * cdiv X (S * P)) := by
      calc S * lo ≤ X := h1
        _ ≤ S * P * cdiv X (S * P) := h3
        _ = S * (P * cdiv X (S * P)) := by ring
    exact Nat.le_of_mul_le_mul_left h4 hS

/-- Reduction mod M is compatible: the certified ceiling fixes the endpoint residue (3^B mod M) * ceil mod M. -/
theorem residue_of_ceil (r M : ℕ) (X S P lo E : ℕ) (hS : 0 < S) (hP : 0 < P)
    (h1 : S * lo ≤ X) (h2 : X < S * (lo + E)) (hq : cdiv lo P = cdiv (lo + E) P) :
    (r * cdiv X (S * P)) % M = (r * cdiv lo P) % M := by
  rw [interval_ceil S P lo E X hS hP h1 h2 hq]


/-- End-to-end arithmetic of the m=23 interval certificate (without the number-theoretic table facts):
for X = C + sum_h w_h * A_h, with lo = C/S + sum w_h (A_h/S), E = 1 + sum w_h, S,P > 0:
if ceil(lo/P) = ceil((lo+E)/P) then ceil(X/(S*P)) = ceil(lo/P). -/
theorem certified_ceil (S P C : ℕ) (hS : 0 < S) (hP : 0 < P) (l : List (ℕ × ℕ))
    (hq : cdiv (C / S + fsum S l) P = cdiv ((C / S + fsum S l) + (1 + wtot l)) P) :
    cdiv (C + wsum l) (S * P) = cdiv (C / S + fsum S l) P := by
  obtain ⟨h1, h2⟩ := interval_of_sum S C hS l
  exact interval_ceil S P _ _ _ hS hP h1 h2 hq

#print axioms certified_ceil
