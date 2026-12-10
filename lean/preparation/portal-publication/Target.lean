import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let K {G : Type} [AddGroup G] (S : Finset G) (a : ℝ)
      (v w : {v : G // v ∈ S}) : ℝ := by
    classical
    exact if h : v = w then (1 - a) * (1 / (S.card : ℝ)) + a else (1 - a) * (1 / (S.card : ℝ))
  let positionSpeed {G : Type} [AddGroup G] (S : Finset G) (a : ℝ) :
      Matrix (G × {v : G // v ∈ S}) (G × {v : G // v ∈ S}) ℝ := by
    classical
    exact fun p q => if q.1 = p.1 + p.2.1 then K S a p.2 q.2 else 0
  let randomWalk {G : Type} [AddGroup G] (S : Finset G) : Matrix G G ℝ := by
    classical
    exact fun x y => if h : y - x ∈ S then 1 / (S.card : ℝ) else 0
  let meanZero {α : Type} [Fintype α] (w : α → ℝ) (f : α → ℂ) : Prop :=
    ∑ x, (w x : ℂ) * f x = 0
  let eigenvaluesMeanZero {α : Type} [Fintype α]
      (A : Matrix α α ℝ) (w : α → ℝ) : Set ℂ :=
    {θ | ∃ f : α → ℂ,
        (∃ x, f x ≠ 0) ∧ meanZero w f ∧
        ∀ i, (∑ j, (A i j : ℂ) * f j) = θ * f i}
  let spectralRadiusOnMeanZero {α : Type} [Fintype α]
      (A : Matrix α α ℝ) (w : α → ℝ) : ℝ :=
    sSup (Set.image (fun θ : ℂ => ‖θ‖) (eigenvaluesMeanZero A w))
  let spectralGapOnMeanZero {α : Type} [Fintype α]
      (A : Matrix α α ℝ) (w : α → ℝ) : ℝ :=
    1 - spectralRadiusOnMeanZero A w
  let lambdaM {G : Type} [Fintype G] [AddGroup G] (S : Finset G) (a : ℝ) : ℝ := by
    classical
    letI : Fintype (G × {v : G // v ∈ S}) := Fintype.ofFinite (G × {v : G // v ∈ S})
    exact spectralGapOnMeanZero (positionSpeed S a) (fun (_p : G × {v : G // v ∈ S}) =>
      1 / ((Fintype.card G * S.card : ℕ) : ℝ))
  let lambdaL {G : Type} [Fintype G] [AddGroup G] (S : Finset G) : ℝ :=
    spectralGapOnMeanZero (randomWalk S) (fun _x => 1 / (Fintype.card G : ℝ))

  ∀ n : ℕ, 2 ≤ n →
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ c₁ < c₂ ∧
      ∀ (G : Type) [Fintype G] [AddCommGroup G] (S : Finset G),
        S.card = n →
        (∀ v, v ∈ S → -v ∈ S) →
        AddSubgroup.closure (S : Set G) = ⊤ →
          ∃ a₀ : ℝ,
            0 ≤ a₀ ∧ a₀ ≤ 1 ∧
            MonotoneOn (fun a => lambdaM S a) (Set.Icc 0 a₀) ∧
            AntitoneOn (fun a => lambdaM S a) (Set.Icc a₀ 1) ∧
            c₁ * Real.sqrt (lambdaL S) ≤ lambdaM S a₀ ∧
            lambdaM S a₀ ≤ c₂ * Real.sqrt (lambdaL S)
