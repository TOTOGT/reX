import Mathlib
import ShortcutSelection

namespace OneZero
open ShortcutSelection

lemma odd_le' : ∀ l : List Bool, odd l ≤ l.length
  | [] => by simp [odd]
  | c :: l => by
    have := odd_le' l
    simp only [odd, List.length_cons]; split_ifs <;> omega

lemma all_true' : ∀ l : List Bool, odd l = l.length → l = List.replicate l.length true
  | [], _ => rfl
  | c :: l, h => by
    have hl := odd_le' l
    simp only [odd, List.length_cons] at h
    have hc : c = true := by
      cases c
      · simp at h; omega
      · rfl
    subst hc
    simp only [if_true] at h
    have h' : odd l = l.length := by omega
    rw [all_true' l h']
    simp [List.replicate_succ]

/-- A word with exactly one `false` is determined by the position of that `false`. -/
lemma one_false : ∀ (l l' : List Bool), l.length = l'.length → odd l + 1 = l.length →
    odd l' + 1 = l'.length → l.idxOf false = l'.idxOf false → l = l' := by
  intro l
  induction l with
  | nil => intro l' _ h; simp [odd] at h
  | cons a t ih =>
    intro l' hlen h1 h2 hid
    cases l' with
    | nil => simp at hlen
    | cons a' t' =>
      simp only [List.length_cons, odd] at hlen h1 h2
      have hlt : t.length = t'.length := by omega
      have hot := odd_le' t
      have hot' := odd_le' t'
      cases a <;> cases a'
      · -- both false: tails all true
        simp at h1 h2
        have e1 := all_true' t (by omega)
        have e2 := all_true' t' (by omega)
        rw [e1, e2, hlt]
      · simp [List.idxOf_cons] at hid
      · simp [List.idxOf_cons] at hid
      · -- both true
        simp at h1 h2
        have hid' : t.idxOf false = t'.idxOf false := by
          simpa [List.idxOf_cons] using hid
        have := ih t' hlt (by omega) (by omega) hid'
        rw [this]

end OneZero
