import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∃ (V : Type u) (G : SimpleGraph V),
    (∀ S : Set V, G.IsClique S → S.Countable) ∧
      ∀ c : Sym2 V → ℕ, ∃ S : Set V, G.IsClique S ∧ S.Infinite ∧
        ∃ k : ℕ, ∀ x ∈ S, ∀ y ∈ S, x ≠ y → c s(x, y) = k
