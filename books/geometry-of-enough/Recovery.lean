import Std
namespace Recovery

def dial (t x : Nat) := if x < t then x + 2 else x + 5

-- Fixed query tree. High at x means the switch is at or below x.
def infer (f : Nat → Nat) : Nat :=
  if f 5 = 10 then
    if f 4 = 9 then (if f 3 = 8 then 3 else 4) else 5
  else
    if f 7 = 12 then (if f 6 = 11 then 6 else 7) else 8

theorem identifies (t : Nat) (lo : 3 ≤ t) (hi : t ≤ 8) :
    infer (dial t) = t := by
  have cases6 : t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 ∨ t = 8 := by omega
  rcases cases6 with h | h | h | h | h | h <;> subst t <;> decide

theorem transfer (t x : Nat) (lo : 3 ≤ t) (hi : t ≤ 8) :
    dial (infer (dial t)) x = dial t x := by
  rw [identifies t lo hi]

theorem archive_ambiguous :
    dial 3 0 = dial 8 0 ∧ dial 3 10 = dial 8 10 ∧ dial 3 5 ≠ dial 8 5 := by decide

theorem stale : dial (infer (dial 3)) 4 ≠ dial 6 4 := by decide

#print axioms identifies
#print axioms transfer
#print axioms archive_ambiguous
#print axioms stale
end Recovery
