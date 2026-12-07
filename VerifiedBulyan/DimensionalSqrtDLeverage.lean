import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace VerifiedBulyan.DimensionalSqrtDLeverage

/-- Honest noise of size `σ` on every coordinate has squared `L_2` mass
`d * (σ * σ)`. A spike `s = k * σ` on coordinate 0, with `k * k = d` and zeros
elsewhere, has the same squared length `s * s`, while coordinate 0 moves by
`k * σ`. -/
theorem single_coordinate_spike_matches_d_coordinate_uniform_l2_squared
    (d k σ s : ℤ) (hk : k * k = d) (hs : s = k * σ) :
    s * s = d * (σ * σ) ∧ s = k * σ := by
  refine ⟨?_, hs⟩
  rw [hs, ← hk]
  ring

/-- At one million coordinates, `k = 1000` satisfies `k * k = d` and `k > 1`,
so one weight can move a thousand times farther than `σ` inside the same
squared `L_2` ball. -/
theorem million_parameter_model_gives_1000x_single_weight_leverage :
    (1000 : ℤ) * 1000 = 1000000 ∧ (1000 : ℤ) > 1 := by
  decide

/-- A coordinate kept inside `[−σ, σ]` stays strictly below the spike height
`k * σ` whenever `k > 1` and `σ > 0`. -/
theorem bulyan_coordinate_trim_caps_spike_back_to_honest_sigma
    (σ y k : ℤ) (hσ0 : 0 ≤ σ) (hylo : -σ ≤ y) (hyhi : y ≤ σ)
    (hk : k > 1) (hσ : σ > 0) : y < k * σ := by
  have hband : -σ ≤ y ∧ y ≤ σ := And.intro hylo hyhi
  have hone : (1 : ℤ) * σ < k * σ := by nlinarith [hk, hσ, hσ0]
  nlinarith [hone, hband.2, hσ0]

end VerifiedBulyan.DimensionalSqrtDLeverage
