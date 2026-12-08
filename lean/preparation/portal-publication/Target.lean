import Mathlib.Analysis.Matrix.Order

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- The quotients in §5.12, with the usual unnormalized matrix trace. -/
def afQuotientValues {n : ℕ} (rho : Matrix (Fin n) (Fin n) ℂ) : Set ℝ :=
  {q | ∃ A B : Matrix (Fin n) (Fin n) ℂ,
    A.PosSemidef ∧ B.IsHermitian ∧ A + Complex.I • B ≠ 0 ∧
      q = (rho * A).trace.re / (rho * CFC.abs (A + Complex.I • B)).trace.re}

/-- The Alhasan–Fawwaz violation quantity a(ρ). -/
noncomputable def afConstant {n : ℕ} (rho : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  sSup (afQuotientValues rho)

/-- Abed, Nikolaeva and Novikov, §11.2(5), fixed-dimensional boundedness. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n →
    ∃ C : ℝ, 0 ≤ C ∧
      ∀ rho : Matrix (Fin n) (Fin n) ℂ, rho.PosDef →
        (afQuotientValues rho).Nonempty ∧
        IsLUB (afQuotientValues rho) (afConstant rho) ∧ afConstant rho ≤ C
