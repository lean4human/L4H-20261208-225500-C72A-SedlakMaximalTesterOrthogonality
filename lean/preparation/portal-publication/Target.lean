import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Kronecker

open scoped BigOperators ComplexOrder

abbrev SedlakTester.Input (d₀ : ℕ) := Matrix (Fin d₀) (Fin d₀) ℂ

abbrev SedlakTester.Effect (d₀ d₁ : ℕ) :=
  Matrix (Fin d₁ × Fin d₀) (Fin d₁ × Fin d₀) ℂ

def SedlakTester.IsDensity {d₀ : ℕ} (ρ : Input d₀) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

def SedlakTester.HasNormalization {d₀ d₁ : ℕ} {ι : Type} [Fintype ι]
    (A : ι → Effect d₀ d₁) (ρ : Input d₀) : Prop :=
  (∀ j, (A j).PosSemidef) ∧ ∑ j, A j = Matrix.kronecker (1 : Input d₁) ρ

def SedlakTester.IsTester {d₀ d₁ : ℕ} {ι : Type} [Fintype ι]
    (A : ι → Effect d₀ d₁) : Prop :=
  (∀ j, (A j).PosSemidef) ∧
    ∃ ρ : Input d₀, IsDensity ρ ∧ ∑ j, A j = Matrix.kronecker (1 : Input d₁) ρ

/-- Independent noise testers, with the same mixing weight, yield joint marginals. -/
def SedlakTester.CompatibleAt {d₀ d₁ p q : ℕ} (weight : ℝ)
    (A : Fin p → Effect d₀ d₁) (B : Fin q → Effect d₀ d₁) : Prop :=
  ∃ (E : Fin p → Effect d₀ d₁) (F : Fin q → Effect d₀ d₁)
    (C : Fin p × Fin q → Effect d₀ d₁),
    IsTester E ∧ IsTester F ∧ IsTester C ∧
      (∀ j, ∑ k, C (j, k) = (1 - weight) • A j + weight • E j) ∧
      (∀ k, ∑ j, C (j, k) = (1 - weight) • B k + weight • F k)

/-- Robustness of incompatibility in the mixing-weight convention of Definition 9. -/
noncomputable def SedlakTester.robustness {d₀ d₁ p q : ℕ}
    (A : Fin p → Effect d₀ d₁) (B : Fin q → Effect d₀ d₁) : ℝ :=
  sInf {weight : ℝ | 0 ≤ weight ∧ weight ≤ 1 ∧ CompatibleAt weight A B}

/-- The open implication in §V.C of arXiv:1511.00976v2. -/
def wishpool_target_prop : Prop :=
  ∀ (d₀ d₁ p q : ℕ), 0 < d₀ → 0 < d₁ → 0 < p → 0 < q →
    ∀ (A : Fin p → SedlakTester.Effect d₀ d₁) (B : Fin q → SedlakTester.Effect d₀ d₁)
      (ρ σ : SedlakTester.Input d₀),
      SedlakTester.IsDensity ρ → SedlakTester.IsDensity σ →
      SedlakTester.HasNormalization A ρ → SedlakTester.HasNormalization B σ →
      SedlakTester.robustness A B = (1 / 2 : ℝ) → ∀ j k, A j * B k = 0
