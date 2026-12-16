import Mathlib

noncomputable def erdosMaximumTerm (a : ℕ → ℂ) (r : ℝ) : ℝ :=
  ⨆ n : ℕ, ‖a n‖ * r ^ n

noncomputable def erdosMaximumModulus (f : ℂ → ℂ) (r : ℝ) : ℝ :=
  ⨆ z : {z : ℂ // ‖z‖ = r}, ‖f z.val‖

/-- Erdős, Some unsolved problems, Section IV, item 5, first question. -/
def wishpool_target_prop : Prop :=
  ∀ (a : ℕ → ℂ) (f : ℂ → ℂ),
    (∀ z : ℂ, HasSum (fun n : ℕ => a n * z ^ n) (f z)) →
    (∀ N : ℕ, ∃ n : ℕ, N < n ∧ a n ≠ 0) →
    ∀ L : ℝ,
      Filter.Tendsto
        (fun r : ℝ => erdosMaximumTerm a r / erdosMaximumModulus f r)
        Filter.atTop (nhds L) →
      L = 0
