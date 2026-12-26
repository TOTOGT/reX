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

end PrefixScore
