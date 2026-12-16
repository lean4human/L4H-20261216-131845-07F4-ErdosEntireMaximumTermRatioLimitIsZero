import Target
import MathlibExt.Analysis.Complex.MaximumTermRatioLimit

open Filter

private theorem modulus_eq_sphere (f : ℂ → ℂ) (r : ℝ) :
    erdosMaximumModulus f r = ⨆ z : Metric.sphere (0 : ℂ) r, ‖f z.val‖ := by
  unfold erdosMaximumModulus
  have hs : {z : ℂ | ‖z‖ = r} = Metric.sphere (0 : ℂ) r := by
    ext z
    simp
  exact congrArg (fun s : Set ℂ => ⨆ z : s, ‖f z.val‖) hs

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨a, L, ha, hinf, hlim, hL⟩ :=
    MathlibExt.Analysis.Complex.MaximumTermRatioLimit.exists_counterexample
  let f : ℂ → ℂ := fun z => ∑' n, a n * z ^ n
  have hs (N : ℕ) : ∃ n : ℕ, N < n ∧ a n ≠ 0 := by
    obtain ⟨n, hn, hn'⟩ := hinf.exists_notMem_finset (Finset.range (N + 1))
    refine ⟨n, ?_, hn⟩
    simp only [Finset.mem_range, not_lt] at hn'
    omega
  apply hL (h a f (fun z => (ha z).hasSum) hs L ?_)
  simpa only [erdosMaximumTerm, modulus_eq_sphere, f] using hlim
