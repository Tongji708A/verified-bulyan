namespace VerifiedBulyan.BulyanSoundnessExtractor

/-- At dimension `10^6` and honest scale `σ = 1`, the squared Euclidean threshold is
`d · σ² = 1000000`. A poison vector with coordinate `0` equal to `1000` and every other
coordinate equal to `0` still meets that threshold with no slack, while coordinate `0`
is shifted by a factor of `1000`. -/
theorem krum_l2_ball_accepts_1000x_single_coordinate_poison_at_d_1e6 :
    (1000 : Nat) * 1000 + 999999 * 0 ≤ 1000000 ∧ 1000 = 1000 * 1 := by
  decide

/-- The quorum `n = 4f + 2` with `f = 2` (so `n = 10`) leaves a trimmed core of size `2`,
which is strictly below the Bulyan requirement `β ≥ 3`. -/
theorem four_f_plus_two_leaves_only_two_after_double_trim :
    let f : Nat := 2
    let n : Nat := 4 * f + 2
    n = 10 ∧ (n - 2 * f) - 2 * f = 2 ∧ 2 < 3 := by
  decide

/-- The boundary `n = 4f` with `f = 2` (so `n = 8`) makes the twice-trimmed window empty. -/
theorem four_f_plus_zero_collapses_trimmed_window_to_empty :
    ((8 : Nat) - 2 * 2) - 2 * 2 = 0 := by
  decide

end VerifiedBulyan.BulyanSoundnessExtractor
