-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.SignallingPureProductNegativity

open D5.S3.Quantum.Foundation.FiniteStateChannel (QuantumChannel)
open D5.S3.Quantum.QuantumChannels.SignallingPureProductNegativity (IsSignallingBA result)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A₁ B₁ A₂ B₂ _ _ _ _ _ _ _ _ _ _ _ _ p htp hsig
  let q : QuantumChannel (A₁ × B₁) (A₂ × B₂) := ⟨p, htp⟩
  have hq : IsSignallingBA q := by
    unfold IsSignallingBA
    rintro ⟨t, ht⟩
    exact hsig ⟨t.toCompletelyPositiveMap, t.trace_preserving, ht⟩
  exact result q hq
