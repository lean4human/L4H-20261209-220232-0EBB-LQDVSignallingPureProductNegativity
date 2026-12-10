import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder Kronecker MatrixOrder

/-- Trace preservation of a bundled completely positive map. -/
def LiuQiuDahlstenVedral.TracePreserving {A B : Type*}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (p : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ)) : Prop :=
  ∀ x : CStarMatrix A A ℂ, Matrix.trace (p x) = Matrix.trace x

/-- Express a completely positive map as a linear map on ordinary matrices. -/
noncomputable def LiuQiuDahlstenVedral.matrixAction {A B : Type*}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (p : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ)) :
    Matrix A A ℂ →ₗ[ℂ] Matrix B B ℂ :=
  CStarMatrix.ofMatrixₗ.symm.toLinearMap.comp
    (p.toLinearMap.comp CStarMatrix.ofMatrixₗ.toLinearMap)

/-- Partial trace over the second tensor factor. -/
noncomputable def LiuQiuDahlstenVedral.partialTraceRight {A B : Type*} [Fintype B]
    (x : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun i j => ∑ b, x (i, b) (j, b)

/-- Signalling from B to A means the A-output marginal has no CPTP factorization
through the A-input marginal. -/
def LiuQiuDahlstenVedral.IsSignallingBA {A₁ B₁ A₂ B₂ : Type*}
    [Fintype A₁] [DecidableEq A₁] [Fintype B₁] [DecidableEq B₁]
    [Fintype A₂] [DecidableEq A₂] [Fintype B₂] [DecidableEq B₂]
    (p : CompletelyPositiveMap
      (CStarMatrix (A₁ × B₁) (A₁ × B₁) ℂ) (CStarMatrix (A₂ × B₂) (A₂ × B₂) ℂ)) :
    Prop :=
  ¬ ∃ t : CompletelyPositiveMap (CStarMatrix A₁ A₁ ℂ) (CStarMatrix A₂ A₂ ℂ),
    LiuQiuDahlstenVedral.TracePreserving t ∧
    ∀ x : Matrix (A₁ × B₁) (A₁ × B₁) ℂ,
      LiuQiuDahlstenVedral.partialTraceRight (LiuQiuDahlstenVedral.matrixAction p x) =
        LiuQiuDahlstenVedral.matrixAction t (LiuQiuDahlstenVedral.partialTraceRight x)

/-- The input-transposed Choi–Jamiołkowski matrix from Eq. (4). -/
noncomputable def LiuQiuDahlstenVedral.cjMatrix {A B : Type*}
    [Fintype A] [DecidableEq A]
    (p : Matrix A A ℂ →ₗ[ℂ] Matrix B B ℂ) : Matrix (A × B) (A × B) ℂ :=
  ∑ i, ∑ j, Matrix.single j i (1 : ℂ) ⊗ₖ p (Matrix.single i j 1)

/-- The two-time pseudo-density matrix from Eq. (5), traced over A₁ and B₂. -/
noncomputable def LiuQiuDahlstenVedral.pdmBA {A₁ B₁ A₂ B₂ : Type*}
    [Fintype A₁] [DecidableEq A₁] [Fintype B₁] [DecidableEq B₁]
    [Fintype A₂] [DecidableEq A₂] [Fintype B₂] [DecidableEq B₂]
    (p : CompletelyPositiveMap
      (CStarMatrix (A₁ × B₁) (A₁ × B₁) ℂ) (CStarMatrix (A₂ × B₂) (A₂ × B₂) ℂ))
    (a : A₁ → ℂ) (b : B₁ → ℂ) : Matrix (B₁ × A₂) (B₁ × A₂) ℂ :=
  let m := LiuQiuDahlstenVedral.cjMatrix (LiuQiuDahlstenVedral.matrixAction p)
  let ρ := (vecMulVec a (star a) ⊗ₖ vecMulVec b (star b)) ⊗ₖ
    (1 : Matrix (A₂ × B₂) (A₂ × B₂) ℂ)
  let r := (1 / 2 : ℂ) • (m * ρ + ρ * m)
  let reorder := fun x : (A₁ × B₂) × (B₁ × A₂) => ((x.1.1, x.2.1), (x.2.2, x.1.2))
  fun i j => ∑ k : A₁ × B₂, (r.submatrix reorder reorder) (k, i) (k, j)

/-- The trace norm, written using the positive square root of Xᴴ * X. -/
noncomputable def LiuQiuDahlstenVedral.traceNorm {A : Type*} [Fintype A]
    (x : Matrix A A ℂ) : ℝ :=
  open Classical MatrixOrder in
  RCLike.re (CFC.sqrt (xᴴ * x)).trace

/-- The pure-product-input conjecture following Theorem 3 in arXiv:2303.10544v4. -/
def wishpool_target_prop : Prop :=
  ∀ (A₁ B₁ A₂ B₂ : Type*)
    [Fintype A₁] [DecidableEq A₁] [Fintype B₁] [DecidableEq B₁]
    [Fintype A₂] [DecidableEq A₂] [Fintype B₂] [DecidableEq B₂]
    [Nonempty A₁] [Nonempty B₁] [Nonempty A₂] [Nonempty B₂]
    (p : CompletelyPositiveMap
      (CStarMatrix (A₁ × B₁) (A₁ × B₁) ℂ) (CStarMatrix (A₂ × B₂) (A₂ × B₂) ℂ)),
    LiuQiuDahlstenVedral.TracePreserving p →
    LiuQiuDahlstenVedral.IsSignallingBA p →
    ∃ (a : A₁ → ℂ) (b : B₁ → ℂ), star a ⬝ᵥ a = 1 ∧ star b ⬝ᵥ b = 1 ∧
      0 < LiuQiuDahlstenVedral.traceNorm (LiuQiuDahlstenVedral.pdmBA p a b)ᴴ - 1
