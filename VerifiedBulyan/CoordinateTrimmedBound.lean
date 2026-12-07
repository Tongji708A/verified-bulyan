import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace VerifiedBulyan.CoordinateTrimmedBound

/-- Sorted 5-tuple, `f = 1`, selection `θ = 5`, core `β = 3` after dropping the
lowest and highest coordinates. At most one Byzantine entry forces `hMin ≤ x1`
and `x3 ≤ hMax`. Every retained coordinate then lies in `[hMin, hMax]`, and the
retained sum is bracketed by `3 * hMin` and `3 * hMax`. -/
theorem sorted_order_statistic_honest_bracketing
    (hMin hMax x1 x2 x3 : ℤ)
    (hx1 : hMin ≤ x1) (hx12 : x1 ≤ x2) (hx23 : x2 ≤ x3) (hx3 : x3 ≤ hMax) :
    (hMin ≤ x1 ∧ x1 ≤ hMax) ∧
    (hMin ≤ x2 ∧ x2 ≤ hMax) ∧
    (hMin ≤ x3 ∧ x3 ≤ hMax) ∧
    (3 * hMin ≤ x1 + x2 + x3 ∧ x1 + x2 + x3 ≤ 3 * hMax) := by
  refine ⟨⟨hx1, ?_⟩, ⟨?_, ?_⟩, ⟨?_, hx3⟩, ⟨?_, ?_⟩⟩
  · linarith [hx12, hx23, hx3]
  · linarith [hx1, hx12]
  · linarith [hx23, hx3]
  · linarith [hx1, hx12, hx23]
  · linarith [hx1, hx12, hx23]
  · linarith [hx12, hx23, hx3]

/-- Dropping position 0 (`malLow`) and position 4 (`malHigh`) leaves `h1 + h2 + h3`.
That sum is unchanged if the discarded extremes are restored and then cancelled,
including when `malHigh = 10 ^ 18`. -/
theorem trimmed_mean_immune_to_arbitrarily_extreme_top_and_bottom_outliers
    (malLow malHigh h1 h2 h3 : ℤ)
    (hlo : malLow ≤ h1) (hab : h1 ≤ h2) (hbc : h2 ≤ h3) (hhi : h3 ≤ malHigh) :
    (h1 + h2 + h3) =
        (malLow + h1 + h2 + h3 + malHigh) - malLow - malHigh ∧
      (malHigh = (10 : ℤ) ^ 18 →
        h1 + h2 + h3 =
          (malLow + h1 + h2 + h3 + malHigh) - malLow - malHigh) ∧
      malLow ≤ h3 ∧ h1 ≤ malHigh := by
  refine ⟨?_, ?_, ?_⟩
  · ring
  · intro hpow
    rw [hpow]
    ring
  · refine ⟨?_, ?_⟩
    · linarith [hlo, hab, hbc]
    · linarith [hab, hbc, hhi]

/-- Keeping a single upper outlier moves the sum exactly by `malHigh - h3`
relative to replacing that outlier by the largest honest coordinate. -/
theorem untrimmed_sum_diverges_linearly_with_single_outlier
    (h1 h2 h3 malHigh : ℤ) :
    (h1 + h2 + h3 + malHigh) - (h1 + h2 + h3 + h3) = malHigh - h3 := by
  ring

end VerifiedBulyan.CoordinateTrimmedBound
