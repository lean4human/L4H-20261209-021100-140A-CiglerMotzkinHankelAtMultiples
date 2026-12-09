import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open Polynomial

/-- Weights of Motzkin paths of length `r` ending at height `k`, by (1.1).
The incoming up-step contributes zero at height zero. -/
noncomputable def CiglerConjecture14.motzkin : ℕ → ℕ → ℤ[X]
  | 0, k => if k = 0 then 1 else 0
  | r + 1, k =>
      (if k = 0 then 0 else CiglerConjecture14.motzkin r (k - 1)) +
        X * CiglerConjecture14.motzkin r k + CiglerConjecture14.motzkin r (k + 1)

/-- The size-`s` Hankel determinant in (1.4) for column `k` and shift `m`.
The determinant at size zero is the empty determinant. -/
noncomputable def CiglerConjecture14.hankel (k m s : ℕ) : ℤ[X] :=
  (Matrix.of fun i j : Fin s => CiglerConjecture14.motzkin (m + i.val + j.val) k).det

/-- The Lucas polynomials in (1.16), with initial values 2 and X. -/
noncomputable def CiglerConjecture14.lucas : ℕ → ℤ[X]
  | 0 => 2
  | 1 => X
  | r + 2 => X * CiglerConjecture14.lucas (r + 1) - CiglerConjecture14.lucas r

/-- The generalized Fibonacci polynomials in (1.24), indexed from zero.
The value at one follows from the paper's initial value 0 at index -1. -/
noncomputable def CiglerConjecture14.fib (k : ℕ) : ℕ → ℤ[X]
  | 0 => 1
  | 1 => CiglerConjecture14.lucas (k + 1)
  | n + 2 =>
      CiglerConjecture14.lucas (k + 1) * CiglerConjecture14.fib k (n + 1) -
        CiglerConjecture14.fib k n

/-- Cigler, arXiv:2204.09910v4, Conjecture 1.4, first equality in (1.33). -/
def wishpool_target_prop : Prop :=
  ∀ k n : ℕ, 0 < k →
    (-1 : ℤ[X]) ^ ((k + 1).choose 2 * n) * CiglerConjecture14.hankel k 2 ((k + 1) * n) =
      CiglerConjecture14.fib k n ^ 2
