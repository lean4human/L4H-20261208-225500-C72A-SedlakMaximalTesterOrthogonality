-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.QuantumChannels.SedlakMaximalTesterOrthogonality

open D5.S3.Quantum.QuantumChannels.AncillaFreeTesterRobustnessEquality (IsTester)
open Trureturing.OpenProblems.SedlakMaximalTesterOrthogonality (result)

theorem wishpool_solution : wishpool_target_prop := by
  intro d₀ d₁ p q hd₀ hd₁ hp hq A B ρ σ hρ hσ hA hB hmax
  have testerA : IsTester A := ⟨hA.1, ρ, hρ, hA.2⟩
  have testerB : IsTester B := ⟨hB.1, σ, hσ, hB.2⟩
  have criterion := result d₀ d₁ p q hd₀ hd₁ hp hq A B ρ σ hρ hσ testerA testerB hA hB
  exact criterion.2.mp (criterion.1.mp hmax)
