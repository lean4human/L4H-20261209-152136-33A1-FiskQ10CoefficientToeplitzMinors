import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! Steve Fisk, arXiv:0808.1850v1, Question 10 and matrix (5). -/

/-- The outer variable is `y` and the coefficient variable is `x`. -/
def FiskQuestion10.Upper (f : Polynomial (Polynomial ℝ)) : Prop :=
  ∀ (x y : ℂ), x ∈ UpperHalfPlane.upperHalfPlaneSet →
    y ∈ UpperHalfPlane.upperHalfPlaneSet →
    f.eval₂ (Polynomial.eval₂RingHom (algebraMap ℝ ℂ) x) y ≠ 0

/-- The class `P₂⁺` in Definition 1. -/
def FiskQuestion10.PositiveUpper (f : Polynomial (Polynomial ℝ)) : Prop :=
  FiskQuestion10.Upper f ∧ ∀ (i j : ℕ), (f.coeff j).coeff i ≠ 0 →
    0 < (f.coeff j).coeff i

/-- The complex roots lie in the closed left half plane. The root multiset
convention admits identically zero minors. -/
def FiskQuestion10.HurwitzStable (p : Polynomial ℝ) : Prop :=
  ∀ z : ℂ, z ∈ (p.map (algebraMap ℝ ℂ)).roots → z.re ≤ 0

/-- Matrix (5) uses zero-based indices. -/
noncomputable def FiskQuestion10.toeplitz (f : Polynomial (Polynomial ℝ)) :
    Matrix ℕ ℕ (Polynomial ℝ) :=
  fun r c => if r ≤ c then f.coeff (c - r) else 0

/-- The determinant keeps the selected rows and columns in their given order. -/
noncomputable def FiskQuestion10.minor (f : Polynomial (Polynomial ℝ)) (n : ℕ)
    (R C : Fin n → ℕ) : Polynomial ℝ :=
  Matrix.det (fun i j : Fin n => FiskQuestion10.toeplitz f (R i) (C j))

/-- Every finite ordered minor of the coefficient-Toeplitz matrix is stable. -/
def wishpool_target_prop : Prop :=
  ∀ f : Polynomial (Polynomial ℝ), FiskQuestion10.PositiveUpper f →
    ∀ (n : ℕ) (R : Fin n → ℕ) (C : Fin n → ℕ),
      StrictMono R → StrictMono C → FiskQuestion10.HurwitzStable (FiskQuestion10.minor f n R C)
