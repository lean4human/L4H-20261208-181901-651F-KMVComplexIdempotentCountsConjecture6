import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.SetTheory.Cardinal.Finite

open scoped BigOperators

/-- All idempotent vectors for the structure matrix whose row `i` gives the
coefficients of the square of the `i`th natural basis vector. -/
def KMVConjecture6.Idempotents {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) :=
  {x : Fin n → ℂ // ∀ j : Fin n, x j = ∑ i : Fin n, M i j * (x i)^2}

/-- Kaygorodov–Martín González–Viruel, arXiv:2610.22248v1, §2.3, Conjecture 6. -/
def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, 0 < n → 2 ≤ m → m ≤ 2 ^ n →
    ∃ M : Matrix (Fin n) (Fin n) ℂ,
      M.det ≠ 0 ∧ Nat.card (KMVConjecture6.Idempotents M) = m
