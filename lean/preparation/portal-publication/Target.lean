import Mathlib

open Matrix
open scoped MatrixOrder Matrix.Norms.L2Operator ComplexOrder NNReal

def WuWuUnifiedImaginarity.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

noncomputable def WuWuUnifiedImaginarity.entrywiseConj {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  fun i j => star (ρ i j)

/-- Unified relative entropy with spectral matrix powers. -/
noncomputable def WuWuUnifiedImaginarity.unifiedDivergence {d : ℕ} (α β : ℝ)
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (((ρ ^ α * σ ^ (1 - α)).trace.re) ^ β - 1) / ((α - 1) * β)

noncomputable def WuWuUnifiedImaginarity.imaginarityH {d : ℕ} (α β : ℝ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  WuWuUnifiedImaginarity.unifiedDivergence α β ρ (WuWuUnifiedImaginarity.entrywiseConj ρ)

noncomputable def WuWuUnifiedImaginarity.imaginarityE {d : ℕ} (α β : ℝ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  sInf {x | ∃ σ, WuWuUnifiedImaginarity.IsDensity σ ∧
    WuWuUnifiedImaginarity.entrywiseConj σ = σ ∧
    x = WuWuUnifiedImaginarity.unifiedDivergence α β ρ σ}

open WuWuUnifiedImaginarity in
/-- Wu and Wu, arXiv:2506.09799v1, §4, Example 1, p. 14. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 1 ≤ d → ∀ ρ : Matrix (Fin d) (Fin d) ℂ, IsDensity ρ →
    ∀ α ∈ Set.Ioo (0 : ℝ) 1, ∀ β ∈ Set.Ioc (0 : ℝ) 1,
      imaginarityE α β ρ ≤ imaginarityH α β ρ
