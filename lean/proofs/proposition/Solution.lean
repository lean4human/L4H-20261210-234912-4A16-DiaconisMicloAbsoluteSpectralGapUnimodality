-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Fourier.DiaconisMicloUnimodality

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Fourier.DiaconisMicloUnimodality.result ?_
  intro G _ _ S hcard hsymm hgen
  obtain ⟨c₁, c₂, hc₁, hc₂, hfamily⟩ := h S.card hcard
  obtain ⟨a₀, ha₀Lower, ha₀Upper, hmono, hanti, hlower, hupper⟩ :=
    hfamily G S rfl hsymm hgen
  exact ⟨a₀, ha₀Lower, ha₀Upper, hmono, hanti, c₁, c₂, hc₁, hc₂, hlower, hupper⟩
