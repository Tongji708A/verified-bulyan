namespace VerifiedBulyan.FourFPlusThreeQuorum

/-- Bulyan selection size `θ = n - 2f` is at least `2f + 3` whenever `n ≥ 4f + 3`. -/
theorem bulyan_selection_count_at_least_two_f_plus_three (n f : Nat)
    (h : 4 * f + 3 ≤ n) :
    2 * f + 3 ≤ n - 2 * f := by
  omega

/-- After a second trim of `2f` vectors, the surviving core `β = θ - 2f` is at least `3`. -/
theorem bulyan_trimmed_core_at_least_three (n f : Nat)
    (h : 4 * f + 3 ≤ n) :
    3 ≤ (n - 2 * f) - 2 * f := by
  omega

/-- Inside the selection `θ = n - 2f`, at most `f` workers are Byzantine, so the honest
count `θ - f` is at least `f + 3` and therefore strictly larger than `f`. -/
theorem surviving_core_contains_strictly_positive_honest_vectors (n f : Nat)
    (h : 4 * f + 3 ≤ n) :
    let θ := n - 2 * f
    f + 3 ≤ θ - f ∧ f < θ - f := by
  omega

/-- The smallest Bulyan quorum for `f = 5` is `n = 23`, with selection `13` and core `3`. -/
theorem concrete_f5_requires_23_workers :
    4 * 5 + 3 = 23 ∧ 23 - 2 * 5 = 13 ∧ 13 - 2 * 5 = 3 := by
  decide

end VerifiedBulyan.FourFPlusThreeQuorum
