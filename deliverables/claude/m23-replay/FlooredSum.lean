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

#print axioms interval_of_sum
