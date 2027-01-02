import Std
namespace Discovery

-- Binary labels identify the two candidate settings for one skill.
def vote (a b c : Bool) : Bool := if a = b then a else c

theorem two_correct (truth a b c : Bool)
    (h : (a = truth ∧ b = truth) ∨ (a = truth ∧ c = truth) ∨
         (b = truth ∧ c = truth)) : vote a b c = truth := by
  cases truth <;> cases a <;> cases b <;> cases c <;> simp_all [vote]

theorem common_error (truth : Bool) :
    vote (!truth) (!truth) (!truth) ≠ truth := by
  cases truth <;> decide

theorem repeated_source (a b : Bool) : vote a b a = a := by
  cases a <;> cases b <;> decide

theorem correction (truth : Bool) :
    vote (!truth) truth truth = truth := by
  cases truth <;> decide

theorem fixed_hours (courses : Nat) (bound : courses ≤ 36) :
    (540 + 3 * 20 + 300) * courses ≤ 32400 := by omega

#print axioms two_correct
#print axioms common_error
#print axioms repeated_source
#print axioms correction
#print axioms fixed_hours
end Discovery
