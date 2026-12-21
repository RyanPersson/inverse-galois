module

public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FinCases

/-! # Testing the tame relation for a split lift of a projective involution -/

@[expose] public section

namespace GaloisAtlas

open Matrix

/-- Let T be an order-four lift of a projective involution, written in an eigenbasis.
For invertible S, the two alternatives say that Frobenius fixes the two eigenlines
separately or exchanges them. This tests the matrix relation for tame inertia,
assuming the local group has already been identified. -/
theorem tame_relation_split_four {F : Type*} [Field F] (h2 : (2 : F) ≠ 0)
    {r : F} (hr : r ^ 2 = -1) {q : ℕ} (hq : q % 2 = 1) (S : Matrix (Fin 2) (Fin 2) F) :
    let T := diagonal ![r, -r]
    S * T = T ^ q * S ↔
      (q % 4 = 1 ∧ S 0 1 = 0 ∧ S 1 0 = 0) ∨ (q % 4 = 3 ∧ S 0 0 = 0 ∧ S 1 1 = 0) := by
  intro T
  have hsq : T ^ 2 = -1 := by
    rw [pow_two]
    have hrr : r * r = -1 := by rwa [← pow_two]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [T, hrr]
  have hfour : T ^ 4 = 1 := by
    rw [show 4 = 2 * 2 from rfl, pow_mul, hsq, neg_one_sq]
  have hpow : T ^ q = T ^ (q % 4) := by
    calc
      _ = T ^ (q % 4 + 4 * (q / 4)) := by rw [Nat.mod_add_div]
      _ = _ := by rw [pow_add, pow_mul, hfour, one_pow, mul_one]
  have ne : r ≠ 0 := by
    rintro rfl
    simp at hr
  have hz (x : F) : -(x * r) = x * r ↔ x = 0 := by
    rw [neg_eq_iff_add_eq_zero, ← two_mul, mul_eq_zero, mul_eq_zero]
    simp [h2, ne]
  have hz' (x : F) : x * r = -(x * r) ↔ x = 0 := (eq_comm.trans (hz x))
  rw [hpow]
  rcases (show q % 4 = 1 ∨ q % 4 = 3 by omega) with h | h
  · simp [h, T, ← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_diagonal,
      Matrix.diagonal_mul, mul_comm r, hz, hz']
  · rw [h, pow_succ, hsq, neg_one_mul, neg_mul]
    simp [T, ← Matrix.ext_iff, Fin.forall_fin_two, Matrix.mul_diagonal,
      Matrix.diagonal_mul, mul_comm r, hz']

end GaloisAtlas
