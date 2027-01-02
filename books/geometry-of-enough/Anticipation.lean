import Std
namespace Anticipation

theorem adjusted (t p d : Nat) :
    t + p ≤ d ↔ p ≤ d ∧ t ≤ d - p := by omega

theorem shift (early later : Nat) :
    900 * (early + 1) + 900 * later =
    900 * early + 900 * (later + 1) := by omega

-- Willing specialists are absent for m skills. A rig course can cover at most one.
theorem shortage (m seats covered : Nat) (limited : covered ≤ seats)
    (tooFew : seats < m) : 0 < m - covered := by omega

-- Daily post-duty study capacity in tenths of a minute.
theorem two_slots (rate : Nat) (floorRate : 1182 ≤ rate) :
    360000 ≤ (365 - 2 * 30) * rate := by omega

theorem third_not_guaranteed : (365 - 3 * 30) * 1182 < 360000 := by decide

#print axioms adjusted
#print axioms shift
#print axioms shortage
#print axioms two_slots
#print axioms third_not_guaranteed
end Anticipation
