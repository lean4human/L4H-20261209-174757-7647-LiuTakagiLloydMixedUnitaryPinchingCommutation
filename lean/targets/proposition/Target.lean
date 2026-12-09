import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker

abbrev LiuTakagiLloydPinching.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ

abbrev LiuTakagiLloydPinching.JointMatrix :=
  Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

open LiuTakagiLloydPinching

/-- Finite convex mixtures of unitary conjugations. -/
def LiuTakagiLloydPinching.IsMixedUnitary (φ : QubitMatrix → QubitMatrix) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (u : Fin k → QubitMatrix),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j = 1) ∧
    (∀ j, u j ∈ unitaryGroup (Fin 2) ℂ) ∧
    ∀ a, φ a = ∑ j, (p j : ℂ) • (u j * a * star (u j))

/-- Mixtures of complete depolarization with unitary or antiunitary action on states. -/
def LiuTakagiLloydPinching.IsIsotropic (φ : QubitMatrix → QubitMatrix) : Prop :=
  ∃ γ ∈ Set.Icc (0 : ℝ) 1, ∃ u ∈ unitaryGroup (Fin 2) ℂ,
    (∀ a, φ a = ((1 - γ : ℝ) : ℂ) • (u * a * star u) +
      (γ : ℂ) • (a.trace / 2) • 1) ∨
    (∀ a, φ a = ((1 - γ : ℝ) : ℂ) • (u * aᵀ * star u) +
      (γ : ℂ) • (a.trace / 2) • 1)

/-- The partial trace over the second qubit. -/
noncomputable def LiuTakagiLloydPinching.partialTraceRight (ρ : JointMatrix) : QubitMatrix :=
  fun a c => ∑ b : Fin 2, ρ (a, b) (c, b)

/-- The action of the channel on the first qubit. -/
def LiuTakagiLloydPinching.localMap (φ : QubitMatrix → QubitMatrix)
    (ρ : JointMatrix) : JointMatrix :=
  fun a c => φ (fun i j => ρ (i, a.2) (j, c.2)) a.1 c.1

/-- A Hermitian qubit matrix with two distinct eigenvalues. -/
def LiuTakagiLloydPinching.IsNondegenerate (a : QubitMatrix) : Prop :=
  ∃ h : a.IsHermitian, Function.Injective h.eigenvalues

/-- Pinching by the rank-one spectral projectors of the first marginal, tensored with identity. -/
noncomputable def LiuTakagiLloydPinching.pinchA (ρ : JointMatrix) : JointMatrix := by
  classical
  exact if h : (partialTraceRight ρ).IsHermitian then
    let P : Fin 2 → JointMatrix := fun i =>
      let p : QubitMatrix := fun a c =>
        h.eigenvectorBasis i a * star (h.eigenvectorBasis i c)
      p ⊗ₖ (1 : QubitMatrix)
    ∑ i, P i * ρ * P i
  else ρ

def wishpool_target_prop : Prop :=
  ∀ (φ : QubitMatrix → QubitMatrix), IsMixedUnitary φ → ¬ IsIsotropic φ →
    ∃ ρ : JointMatrix,
      ρ.PosSemidef ∧ ρ.trace = 1 ∧ IsNondegenerate (partialTraceRight ρ) ∧
      IsNondegenerate (φ (partialTraceRight ρ)) ∧
      pinchA (localMap φ ρ) ≠ localMap φ (pinchA ρ)
