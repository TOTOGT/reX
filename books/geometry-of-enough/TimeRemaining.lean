import Std
namespace TimeRemaining

-- n whole diagnostic slots must end before the last learner starts practice.
theorem bottleneck (n slot practice reserve last : Nat)
    (serial : n * slot ≤ last) (onTime : last + practice ≤ reserve) :
    n * slot + practice ≤ reserve := by omega

-- Even the largest allowed daily offer (360 minutes) loses at least
-- 121.8 minutes to routine duties when aggregate offers are at most 1200 hours.
theorem practice_floor (days rate : Nat)
    (bound : rate ≤ 2382) (required : 360000 ≤ days * rate) :
    152 ≤ days := by
  have h := Nat.mul_le_mul_left days bound
  omega

theorem short_reserve (practice : Nat) (bound : 152 ≤ practice) :
    180 < 30 + practice := by omega

-- A is due first but B needs more practice. Both have dedicated volunteers.
theorem queue_example :
    (¬ (30 + 180 ≤ 240 ∧ 60 + 225 ≤ 270)) ∧
    (30 + 225 ≤ 270 ∧ 60 + 180 ≤ 240) := by decide

#print axioms bottleneck
#print axioms practice_floor
#print axioms short_reserve
#print axioms queue_example
end TimeRemaining
