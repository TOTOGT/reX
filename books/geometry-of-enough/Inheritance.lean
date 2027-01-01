import Std
namespace Inheritance

-- One skill, no outside teachers or reconstruction from records.
theorem extinction (holders : Nat → Nat)
    (capacity : ∀ t, holders (t+1) ≤ 2 * holders t)
    (t : Nat) (lost : holders t = 0) (n : Nat) : holders (t+n) = 0 := by
  induction n with
  | zero => exact lost
  | succ n ih =>
    have bound := capacity (t+n)
    rw [ih] at bound
    change holders (t+n+1) = 0
    omega

theorem no_volunteers (next willing : Nat) (consent : next ≤ willing)
    (empty : willing = 0) : next = 0 := by omega

theorem overlap (minutes : Nat) (offered : 240 ≤ minutes) :
    406 * 365 * minutes + 600 * 60 * 800 ≤ 800 * 365 * minutes := by omega

theorem training_budget (courses : Nat) (limit : courses ≤ 36) :
    300 * courses + 600 * courses ≤ 32400 := by omega

#print axioms extinction
#print axioms no_volunteers
#print axioms overlap
#print axioms training_budget
end Inheritance
