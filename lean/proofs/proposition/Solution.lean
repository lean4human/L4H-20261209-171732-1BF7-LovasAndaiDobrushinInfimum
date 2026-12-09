-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.LovasAndaiDobrushinInfimum

open D5.S3.Quantum.Foundation.FiniteStateChannel (QuantumChannel)
open D5.S3.Quantum.QuantumChannels.LovasAndaiDobrushinInfimum
  (claim result classicalFiber dobrushin)

theorem wishpool_solution : wishpool_target_prop := by
  intro a f ha0 ha1 hf0 hf1
  have fixedResult := result
  unfold claim at fixedResult
  have fixed := fixedResult a f ha0 ha1 hf0 hf1
  refine ⟨?_, ?_⟩
  · obtain ⟨Q, hFiber, hValue⟩ := fixed.1
    let channel : LovasAndaiDobrushin.Channel :=
      ⟨Q.toCompletelyPositiveMap, Q.trace_preserving⟩
    exact ⟨channel, hFiber, hValue⟩
  · rintro _ ⟨Q, hFiber, rfl⟩
    let channel : QuantumChannel (Fin 2) (Fin 2) :=
      ⟨Q.toCompletelyPositiveMap, Q.trace_preserving⟩
    have hMember : dobrushin channel ∈ dobrushin '' classicalFiber a f :=
      ⟨channel, hFiber, rfl⟩
    exact fixed.2 hMember
