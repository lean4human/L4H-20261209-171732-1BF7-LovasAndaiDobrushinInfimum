import Mathlib

open Matrix
open scoped CStarAlgebra ComplexOrder MatrixOrder

/-- A qubit state is a positive semidefinite complex matrix of trace one. -/
def LovasAndaiDobrushin.State :=
  {ρ : CStarMatrix (Fin 2) (Fin 2) ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A qubit channel is a completely positive complex-linear map preserving trace. -/
structure LovasAndaiDobrushin.Channel where
  toCompletelyPositiveMap :
    CompletelyPositiveMap (CStarMatrix (Fin 2) (Fin 2) ℂ) (CStarMatrix (Fin 2) (Fin 2) ℂ)
  trace_preserving : ∀ X : CStarMatrix (Fin 2) (Fin 2) ℂ,
    Matrix.trace (toCompletelyPositiveMap X) = Matrix.trace X

/-- The action of a qubit channel in matrix coordinates. -/
noncomputable def LovasAndaiDobrushin.act
    (Q : LovasAndaiDobrushin.Channel) (X : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  CStarMatrix.ofMatrix.symm (Q.toCompletelyPositiveMap (CStarMatrix.ofMatrix X))

/-- The classical fiber from equation (2) and §3.3 of Lovas and Andai. -/
noncomputable def LovasAndaiDobrushin.classicalFiber (a f : ℝ) :
    Set LovasAndaiDobrushin.Channel :=
  {Q | LovasAndaiDobrushin.act Q (Matrix.single 0 0 1) 0 0 = (a : ℂ) ∧
       LovasAndaiDobrushin.act Q (Matrix.single 0 0 1) 1 1 = 1 - (a : ℂ) ∧
       LovasAndaiDobrushin.act Q (Matrix.single 1 1 1) 0 0 = (f : ℂ) ∧
       LovasAndaiDobrushin.act Q (Matrix.single 1 1 1) 1 1 = 1 - (f : ℂ)}

/-- The trace norm of a complex matrix, Tr[√(Xᴴ X)]. -/
noncomputable def LovasAndaiDobrushin.traceNorm (X : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  RCLike.re (CFC.sqrt (Xᴴ * X)).trace

/-- The supremum of trace-norm ratios over pairs of qubit states. Lean sends 0 / 0 to 0. -/
noncomputable def LovasAndaiDobrushin.dobrushin (Q : LovasAndaiDobrushin.Channel) : ℝ :=
  sSup {x : ℝ | ∃ ρ σ : LovasAndaiDobrushin.State,
    x = LovasAndaiDobrushin.traceNorm
          (CStarMatrix.ofMatrix.symm (Q.toCompletelyPositiveMap ρ.1) -
           CStarMatrix.ofMatrix.symm (Q.toCompletelyPositiveMap σ.1)) /
        LovasAndaiDobrushin.traceNorm
          (CStarMatrix.ofMatrix.symm ρ.1 - CStarMatrix.ofMatrix.symm σ.1)}

/-- Lovas–Andai Conjecture 1, with attainment of the infimum. -/
def wishpool_target_prop : Prop :=
  ∀ a f : ℝ, 0 ≤ a → a ≤ 1 → 0 ≤ f → f ≤ 1 →
    IsLeast (LovasAndaiDobrushin.dobrushin '' LovasAndaiDobrushin.classicalFiber a f) |a - f|
