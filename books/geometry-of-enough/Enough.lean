import Std
namespace Enough

-- Quantities use integer subunits. The balance includes any local makeup.
theorem exact_return (start recovered withdrawn makeup : Nat)
    (balance : recovered + makeup = withdrawn) :
    start + recovered + makeup - withdrawn = start := by omega

-- Finite reserve cannot sustain a positive daily net loss indefinitely.
theorem finite_horizon (reserve loss : Nat) (positive : 0 < loss) :
    reserve < (reserve + 1) * loss := by
  have h := Nat.mul_le_mul_left (reserve + 1) positive
  simp only [Nat.mul_one] at h
  omega

-- Aggregate capacity only. Routing feasibility is a separate question.
theorem survives_site_loss (down : Nat) (small : down ≤ 2) :
    200 ≤ (12 - down) * 20 := by omega

theorem federation_deficit : 200 - (12 - 3) * 20 = 20 := by decide

theorem hub_overload (offered : Nat) (bound : offered ≤ 1200) :
    offered < 400 + 5 * 200 := by omega

#print axioms exact_return
#print axioms finite_horizon
#print axioms survives_site_loss
#print axioms federation_deficit
#print axioms hub_overload
end Enough
