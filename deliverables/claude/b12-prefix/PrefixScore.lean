/-! B12 (Claude, 26 Dec 2026): finite-prefix score identity for the shortcut map, core Lean only.
T x = x/2 (x even), (3x+1)/2 (x odd).  s x = +1 (odd) / -1 (even).
sc x L = sum of s over x_0..x_{L-1}  (= 2*odd_L(x) - L).
Bdd x := exists B, forall L, sc x L <= B   (i.e. h(x)=sup_L (2 odd_L - L) finite).
Proved: prefix decomposition, sup-recurrence h(x)=max(0, s x + h(T x)) in the form
(forall L, sc x L <= B) <-> (0 <= B and forall L, sc (T x) L <= B - s x),
Bdd x <-> Bdd (T x), and: if some iterate equals 1 then Bdd x (termination => finite h).
NOT proved here: the converse (finite h for all x => every orbit reaches 1; hand proof in
chatgpt REVIEW.md R4, needs the log estimate).  Not independently verified. -/
namespace PrefixScore

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2
def s (x : Nat) : Int := if x % 2 = 0 then -1 else 1

def orb : Nat → Nat → Nat
  | x, 0 => x
  | x, n + 1 => orb (T x) n

theorem orb_succ_right (x n : Nat) : orb x (n + 1) = T (orb x n) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => show orb (T x) (n + 1) = T (orb (T x) n); exact ih (T x)

def sc (x : Nat) : Nat → Int
  | 0 => 0
  | L + 1 => sc x L + s (orb x L)

theorem sc_succ_left (x L : Nat) : sc x (L + 1) = s x + sc (T x) L := by
  induction L with
  | zero => simp [sc, orb]
  | succ L ih =>
    have h : orb x (L + 1) = orb (T x) L := rfl
    show sc x (L + 1) + s (orb x (L + 1)) = s x + (sc (T x) L + s (orb (T x) L))
    rw [ih, h]; omega

def Bdd (x : Nat) : Prop := ∃ B : Int, ∀ L, sc x L ≤ B

theorem sup_rec (x : Nat) (B : Int) :
    (∀ L, sc x L ≤ B) ↔ (0 ≤ B ∧ ∀ L, sc (T x) L ≤ B - s x) := by
  constructor
  · intro h
    refine ⟨by simpa [sc] using h 0, fun L => ?_⟩
    have := h (L + 1); rw [sc_succ_left] at this; omega
  · rintro ⟨h0, h⟩ L
    cases L with
    | zero => simpa [sc] using h0
    | succ L => rw [sc_succ_left]; have := h L; omega

theorem bdd_iff_bdd_T (x : Nat) : Bdd x ↔ Bdd (T x) := by
  constructor
  · rintro ⟨B, hB⟩
    obtain ⟨_, h⟩ := (sup_rec x B).1 hB
    exact ⟨B - s x, h⟩
  · rintro ⟨B, hB⟩
    refine ⟨max 0 (B + s x), (sup_rec x _).2 ⟨by omega, fun L => ?_⟩⟩
    have := hB L; omega

theorem orb_add (x a b : Nat) : orb x (a + b) = orb (orb x a) b := by
  induction a generalizing x with
  | zero => simp [orb]
  | succ a ih => rw [Nat.succ_add]; exact ih (T x)

theorem sc_add (x a b : Nat) : sc x (a + b) = sc x a + sc (orb x a) b := by
  induction b with
  | zero => simp [sc]
  | succ b ih =>
    show sc x (a + b) + s (orb x (a + b)) = sc x a + (sc (orb x a) b + s (orb (orb x a) b))
    rw [ih, orb_add]; omega

theorem orb_one (j : Nat) : orb 1 (2 * j) = 1 ∧ orb 1 (2 * j + 1) = 2 := by
  induction j with
  | zero => simp [orb, T]
  | succ j ih =>
    have a : orb 1 (2 * (j + 1)) = T (orb 1 (2 * j + 1)) := by
      rw [← orb_succ_right]; congr 1
    have b : orb 1 (2 * (j + 1) + 1) = T (orb 1 (2 * (j + 1))) := orb_succ_right _ _
    have h2 : orb 1 (2 * (j + 1)) = 1 := by rw [a, ih.2]; simp [T]
    exact ⟨h2, by rw [b, h2]; simp [T]⟩

theorem sc_one (j : Nat) : sc 1 (2 * j) = 0 ∧ sc 1 (2 * j + 1) = 1 := by
  induction j with
  | zero => simp [sc, s, orb]
  | succ j ih =>
    have e : sc 1 (2 * (j + 1)) = sc 1 (2 * j + 1) + s (orb 1 (2 * j + 1)) := rfl
    have e2 : sc 1 (2 * (j + 1) + 1) = sc 1 (2 * (j + 1)) + s (orb 1 (2 * (j + 1))) := rfl
    have h2 : sc 1 (2 * (j + 1)) = 0 := by rw [e, ih.2, (orb_one j).2]; simp [s]
    exact ⟨h2, by rw [e2, h2, (orb_one (j + 1)).1]; simp [s]⟩

theorem sc_one_le (L : Nat) : sc 1 L ≤ 1 := by
  obtain ⟨j, rfl | rfl⟩ : ∃ j, L = 2 * j ∨ L = 2 * j + 1 := ⟨L / 2, by omega⟩
  · rw [(sc_one j).1]; omega
  · rw [(sc_one j).2]; omega

theorem s_le (x : Nat) : s x ≤ 1 := by unfold s; split <;> omega

theorem sc_le_len (x L : Nat) : sc x L ≤ (L : Int) := by
  induction L with
  | zero => simp [sc]
  | succ L ih => have := s_le (orb x L); show sc x L + s (orb x L) ≤ ((L + 1 : Nat) : Int); omega

/-- termination (some iterate equals 1) implies finite h (h(x) <= k+1). -/
theorem bdd_of_reaches_one (x k : Nat) (hk : orb x k = 1) : Bdd x := by
  refine ⟨(k : Int) + 1, fun L => ?_⟩
  by_cases h : L ≤ k
  · have := sc_le_len x L; omega
  · obtain ⟨j, rfl⟩ : ∃ j, L = k + j := ⟨L - k, by omega⟩
    rw [sc_add, hk]
    have := sc_le_len x k; have := sc_one_le j; omega


def cnt (x : Nat) : Nat → Nat
  | 0 => 0
  | L + 1 => cnt x L + (if orb x L % 2 = 0 then 0 else 1)

theorem sc_eq_cnt (x L : Nat) : sc x L = 2 * (cnt x L : Int) - L := by
  induction L with
  | zero => simp [sc, cnt]
  | succ L ih =>
    show sc x L + s (orb x L) = 2 * ((cnt x L + (if orb x L % 2 = 0 then 0 else 1) : Nat) : Int) - ((L + 1 : Nat) : Int)
    unfold s; split <;> simp_all <;> omega

/-- if no iterate is below x (x >= 2) then 2^(L+o) <= 7^o. -/
theorem growth (x : Nat) (hx : 2 ≤ x) (h : ∀ i, x ≤ orb x i) (L : Nat) :
    2 ^ L * 2 ^ cnt x L * orb x L ≤ 7 ^ cnt x L * x := by
  induction L with
  | zero => simp [cnt, orb]
  | succ L ih =>
    have hy := h L
    have e : orb x (L + 1) = T (orb x L) := orb_succ_right x L
    by_cases hp : orb x L % 2 = 0
    · have : orb x (L + 1) = orb x L / 2 := by rw [e]; simp [T, hp]
      have hc : cnt x (L + 1) = cnt x L := by simp [cnt, hp]
      rw [hc, this, Nat.pow_succ]
      have : 2 * (orb x L / 2) = orb x L := by omega
      calc 2 ^ L * 2 * 2 ^ cnt x L * (orb x L / 2) = 2 ^ L * 2 ^ cnt x L * (2 * (orb x L / 2)) := by ac_rfl
        _ = 2 ^ L * 2 ^ cnt x L * orb x L := by rw [this]
        _ ≤ _ := ih
    · have : orb x (L + 1) = (3 * orb x L + 1) / 2 := by rw [e]; simp [T, hp]
      have hc : cnt x (L + 1) = cnt x L + 1 := by simp [cnt, hp]
      have h4 : 4 * orb x (L + 1) ≤ 7 * orb x L := by omega
      rw [hc, Nat.pow_succ, Nat.pow_succ]
      calc 2 ^ L * 2 * (2 ^ cnt x L * 2) * orb x (L + 1) = 2 ^ L * 2 ^ cnt x L * (4 * orb x (L + 1)) := by have h22 : (4:Nat) = 2 * 2 := rfl; rw [h22]; ac_rfl
        _ ≤ 2 ^ L * 2 ^ cnt x L * (7 * orb x L) := Nat.mul_le_mul_left _ h4
        _ = 7 * (2 ^ L * 2 ^ cnt x L * orb x L) := by ac_rfl
        _ ≤ 7 * (7 ^ cnt x L * x) := Nat.mul_le_mul_left _ ih
        _ = 7 ^ cnt x L * 7 * x := by ac_rfl

theorem odd_lower (x : Nat) (hx : 2 ≤ x) (h : ∀ i, x ≤ orb x i) (L : Nat) :
    53 * L ≤ 96 * cnt x L := by
  have g := growth x hx h L
  have hl := h L
  have h1 : 2 ^ (L + cnt x L) ≤ 7 ^ cnt x L := by
    rw [Nat.pow_add]
    have : 2 ^ L * 2 ^ cnt x L * x ≤ 2 ^ L * 2 ^ cnt x L * orb x L := Nat.mul_le_mul_left _ hl
    have h2 : 2 ^ L * 2 ^ cnt x L * x ≤ 7 ^ cnt x L * x := Nat.le_trans this g
    exact Nat.le_of_mul_le_mul_right h2 (by omega)
  have h2 : (2 ^ (L + cnt x L)) ^ 53 ≤ (7 ^ cnt x L) ^ 53 := Nat.pow_le_pow_left h1 53
  have h3 : (7 ^ cnt x L) ^ 53 ≤ (2 ^ 149) ^ cnt x L := by
    rw [← Nat.pow_mul, Nat.mul_comm, Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  have h4 : 2 ^ ((L + cnt x L) * 53) ≤ 2 ^ (149 * cnt x L) := by
    have e1 : 2 ^ ((L + cnt x L) * 53) = (2 ^ (L + cnt x L)) ^ 53 := Nat.pow_mul _ _ _
    have e2 : 2 ^ (149 * cnt x L) = (2 ^ 149) ^ cnt x L := Nat.pow_mul _ _ _
    rw [e1, e2]; exact Nat.le_trans h2 h3
  have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 h4
  omega

/-- If every x has finite h, then no x >= 2 has all iterates >= x. -/
theorem exists_smaller (hall : ∀ x : Nat, 1 ≤ x → Bdd x) (x : Nat) (hx : 2 ≤ x) :
    ∃ i, orb x i < x := by
  refine Classical.byContradiction fun hno => ?_
  have hno : ∀ i, x ≤ orb x i := fun i => Nat.not_lt.1 (fun hh => hno ⟨i, hh⟩)
  obtain ⟨B, hB⟩ := hall x (by omega)
  have := odd_lower x hx hno (Int.toNat B * 10 + 100)
  have := hB (Int.toNat B * 10 + 100)
  rw [sc_eq_cnt] at this
  have := Int.self_le_toNat B
  omega


theorem T_pos (x : Nat) (hx : 1 ≤ x) : 1 ≤ T x := by
  unfold T; split <;> omega

theorem orb_pos (x : Nat) (hx : 1 ≤ x) (n : Nat) : 1 ≤ orb x n := by
  induction n generalizing x with
  | zero => exact hx
  | succ n ih => exact ih (T x) (T_pos x hx)

/-- finite h for every positive x implies every orbit reaches 1. -/
theorem reaches_one_of_all_bdd (hall : ∀ x : Nat, 1 ≤ x → Bdd x) :
    ∀ x : Nat, 1 ≤ x → ∃ k, orb x k = 1 := by
  intro x
  induction x using Nat.strongRecOn with
  | _ x ih =>
    intro hx
    by_cases h1 : x = 1
    · exact ⟨0, by simp [orb, h1]⟩
    · obtain ⟨i, hi⟩ := exists_smaller hall x (by omega)
      obtain ⟨k, hk⟩ := ih _ hi (orb_pos x hx i)
      exact ⟨i + k, by rw [orb_add]; exact hk⟩

/-- Equivalence: every positive x has finite h iff every positive orbit reaches 1. -/
theorem all_bdd_iff_all_reach_one :
    (∀ x : Nat, 1 ≤ x → Bdd x) ↔ (∀ x : Nat, 1 ≤ x → ∃ k, orb x k = 1) :=
  ⟨reaches_one_of_all_bdd, fun h x hx => let ⟨k, hk⟩ := h x hx; bdd_of_reaches_one x k hk⟩

end PrefixScore
