import Mathlib
import ShortcutSelection
import ZeroSum
import TableInv
import TableZsum
import EndpointTable
import Certificate
import CertifiedEndpoint

/-!
The constant of generate.cpp / m24.cpp.  C_B = (1 - 3^(-B) 2^k) mod 2^(k+m) (stored shifted right by k-64) makes the
program's target t = (3^B mod 2^m) * ceil((C_B + sum_h 3^h A_pos)/2^k) equal to the endpoint residue T^k x mod 2^m
(not T^k x + 1).  Here I is any natural with 3^B * I = 1 mod 2^m (the program uses the inverse mod 2^(k+m)), Cb any natural
congruent to 1 - I 2^k mod 2^(k+m).
-/
namespace EndpointC
open ZeroSum TableInv TableZsum EndpointTable CertifiedEndpoint

theorem cdiv_eq_of (a b : ℕ) (n : ℤ) (hb : 0 < b) (h1 : (a : ℤ) ≤ b * n) (h2 : (b : ℤ) * (n - 1) < a) :
    ((cdiv a b : ℕ) : ℤ) = n := by
  have hbz : (0 : ℤ) < b := by exact_mod_cast hb
  have hn0 : 0 ≤ n := by
    by_contra hc
    push Not at hc
    have : (b : ℤ) * n < 0 := mul_neg_of_pos_of_neg hbz hc
    have : (0 : ℤ) ≤ a := Nat.cast_nonneg _
    linarith
  obtain ⟨n', rfl⟩ : ∃ n' : ℕ, n = n' := ⟨n.toNat, (Int.toNat_of_nonneg hn0).symm⟩
  have e1 : a ≤ b * n' := by exact_mod_cast h1
  have e2 : cdiv a b ≤ n' := (cdiv_le_iff hb).2 e1
  have e3 : a ≤ b * cdiv a b := (cdiv_le_iff hb).1 le_rfl
  have e4 : n' ≤ cdiv a b := by
    by_contra hc
    push Not at hc
    have hc' : cdiv a b + 1 ≤ n' := hc
    have h5 : ((b * (cdiv a b + 1) : ℕ) : ℤ) ≤ ((b * n' : ℕ) : ℤ) := by exact_mod_cast Nat.mul_le_mul_left _ hc'
    have h6 : (a : ℤ) ≤ b * (cdiv a b : ℤ) := by exact_mod_cast e3
    push_cast at h5 h2
    nlinarith
  exact_mod_cast le_antisymm e2 e4

theorem endpoint_with_C (m : ℕ) (w : List Bool) (x : ℤ) (h : ShortcutSelection.follows w x)
    (hx0 : 0 ≤ x) (hx1 : x < 2 ^ w.length) (I Cb : ℕ)
    (hI : ((3 : ℤ) ^ ShortcutSelection.odd w * I) ≡ 1 [ZMOD 2 ^ m])
    (hC : (Cb : ℤ) ≡ 1 - (I : ℤ) * 2 ^ w.length [ZMOD 2 ^ (w.length + m)]) :
    ShortcutSelection.Tn w.length x ≡ 3 ^ ShortcutSelection.odd w *
      (cdiv (Cb + _root_.wsum (zl (w.length + m) w 0 0)) (2 ^ w.length) : ℕ) [ZMOD 2 ^ m] := by
  set k := w.length with hk
  obtain ⟨q, hq1, hq2⟩ := endpoint_table m w x h
  set S : ℕ := _root_.wsum (zl (k + m) w 0 0) with hSdef
  have hsz : (TableZsum.tsum (k + m) w 0 0 : ℤ) = (S : ℤ) := by rw [hSdef, wsum_zl]
  rw [hsz] at hq1
  obtain ⟨j', hj⟩ := (Int.modEq_iff_dvd.1 hC)
  have hCb : (Cb : ℤ) = 1 - (I : ℤ) * 2 ^ k - 2 ^ (k + m) * j' := by linarith
  set n : ℤ := q - I - 2 ^ m * j' with hn
  have hkz : (0 : ℤ) < 2 ^ k := by positivity
  have hkey : (Cb : ℤ) + S = 2 ^ k * n - x := by
    rw [hCb, hn]
    have : (2 : ℤ) ^ (k + m) = 2 ^ k * 2 ^ m := pow_add 2 k m
    rw [this]
    linear_combination hq1
  have hb : 0 < 2 ^ k := by positivity
  have hcd := cdiv_eq_of (Cb + S) (2 ^ k) n hb
    (by push_cast; rw [hkey]; linarith) (by push_cast; rw [hkey]; linarith)
  rw [hcd]
  -- 3^B * n = 3^B q - 3^B I - 3^B 2^m j'  = (T+1) - 1 mod 2^m
  have e1 : (3 : ℤ) ^ ShortcutSelection.odd w * n = 3 ^ ShortcutSelection.odd w * q
      - 3 ^ ShortcutSelection.odd w * I - 2 ^ m * (3 ^ ShortcutSelection.odd w * j') := by rw [hn]; ring
  have e2 : (3 : ℤ) ^ ShortcutSelection.odd w * n ≡ (ShortcutSelection.Tn k x + 1) - 1 [ZMOD 2 ^ m] := by
    rw [e1]
    have h3 : (3 : ℤ) ^ ShortcutSelection.odd w * q ≡ ShortcutSelection.Tn k x + 1 [ZMOD 2 ^ m] := hq2.symm
    have h4 := (h3.sub hI)
    have h5 : (2 : ℤ) ^ m * (3 ^ ShortcutSelection.odd w * j') ≡ 0 [ZMOD 2 ^ m] :=
      Int.modEq_zero_iff_dvd.2 (dvd_mul_right _ _)
    simpa using h4.sub h5
  have : (ShortcutSelection.Tn k x + 1) - 1 = ShortcutSelection.Tn k x := by ring
  rw [this] at e2
  exact e2.symm

/-- The program's acceptance test certifies the residue: with S0 = 2^(k-g), P = 2^g and the stored (shifted) constant Cb / S0. -/
theorem certified_endpoint_C (m g : ℕ) (w : List Bool) (x : ℤ) (h : ShortcutSelection.follows w x)
    (hg : g ≤ w.length) (hx0 : 0 ≤ x) (hx1 : x < 2 ^ w.length) (I Cb : ℕ)
    (hI : ((3 : ℤ) ^ ShortcutSelection.odd w * I) ≡ 1 [ZMOD 2 ^ m])
    (hC : (Cb : ℤ) ≡ 1 - (I : ℤ) * 2 ^ w.length [ZMOD 2 ^ (w.length + m)])
    (hq : cdiv (Cb / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0)) (2 ^ g)
        = cdiv ((Cb / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0))
              + (1 + wtot (zl (w.length + m) w 0 0))) (2 ^ g)) :
    ShortcutSelection.Tn w.length x ≡ 3 ^ ShortcutSelection.odd w *
      (cdiv (Cb / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0)) (2 ^ g) : ℕ) [ZMOD 2 ^ m] := by
  have h1 := endpoint_with_C m w x h hx0 hx1 I Cb hI hC
  have hSP : 2 ^ (w.length - g) * 2 ^ g = 2 ^ w.length := by rw [← pow_add]; congr 1; omega
  have hc := certified_ceil (2 ^ (w.length - g)) (2 ^ g) Cb (by positivity) (by positivity) (zl (w.length + m) w 0 0) hq
  rw [hSP] at hc
  rw [hc] at h1
  exact h1

end EndpointC

#print axioms EndpointC.endpoint_with_C
#print axioms EndpointC.certified_endpoint_C
