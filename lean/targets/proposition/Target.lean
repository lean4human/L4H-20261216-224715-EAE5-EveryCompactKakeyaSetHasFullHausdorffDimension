import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    ∀ (K : Set (EuclideanSpace ℝ (Fin n))), IsCompact K →
      (∀ (v : EuclideanSpace ℝ (Fin n)), ‖v‖ = 1 →
        ∃ a : EuclideanSpace ℝ (Fin n),
          ∀ t : ℝ, t ∈ Set.Icc (0 : ℝ) 1 → a + t • v ∈ K) →
      MeasureTheory.dimH K = (n : ENNReal)
