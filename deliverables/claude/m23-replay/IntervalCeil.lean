import Mathlib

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

#print axioms interval_ceil
