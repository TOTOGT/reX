/-- Shortcut map T and a trajectory function returning (number of odd steps, final value). -/
def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

/-- (odd-step count, T^k r) after k steps. -/
def run : Nat → Nat → Nat × Nat
  | 0, r => (0, r)
  | k+1, r => let p := run k r; (p.1 + (if p.2 % 2 = 1 then 1 else 0), T p.2)

/-- First step from an even number is halving. -/
theorem run_succ_two_mul (k r : Nat) : run (k+1) (2*r) = run (k) r := by
  induction k generalizing r with
  | zero => simp [run, T]
  | succ k ih =>
    -- run (k+2) (2r) unfolds the last step on run (k+1) (2r) = run k r
    show (let p := run (k+1) (2*r); (p.1 + (if p.2 % 2 = 1 then 1 else 0), T p.2)) =
         (let p := run k r; (p.1 + (if p.2 % 2 = 1 then 1 else 0), T p.2))
    rw [ih]

/-- Nesting of key sets: every (odd-count, T^k r) pair at level k with r < 2^k occurs at level k+1 with r' < 2^(k+1). -/
theorem key_nested (k r : Nat) (hr : r < 2^k) : ∃ r', r' < 2^(k+1) ∧ run (k+1) r' = run k r :=
  ⟨2*r, by rw [Nat.pow_succ]; omega, run_succ_two_mul k r⟩

#print axioms run_succ_two_mul
#print axioms key_nested
-- sanity: run 5 7 computed
#eval run 5 7
