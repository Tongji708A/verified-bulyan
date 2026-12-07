# Verified Bulyan Two-Stage Byzantine-Resilient Gradient Aggregation in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-bulyan/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-bulyan/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *The Hidden Vulnerability of Distributed Learning in Byzantium* by El Mahdi El Mhamdi, Rachid Guerraoui, and Sébastien Rouault (35th International Conference on Machine Learning — ICML 2018, PMLR Vol. 80, pp. 1353–1362), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Bulyan** (13 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `n ≥ 4f + 3` Double-Stage Quorum Arithmetic (`FourFPlusThreeQuorum.lean`)**: Proves `θ = n - 2f ≥ 2f + 3` and `β = θ - 2f ≥ 3`, ensuring at least `β - f ≥ 1` honest gradients survive even inside the worst-case `θ`-selection.
- **Coordinate-Wise Honest Bracketing (`CoordinateTrimmedBound.lean`)**: Proves discarding the `f` smallest and `f` largest scalars among `θ ≥ 2f + 1` inputs (with at most `f` corrupted) traps every retained scalar and their average inside `[honest_min, honest_max]`.
- **Eliminating `√d` High-Dimensional `L_2` Leverage (`DimensionalSqrtDLeverage.lean`)**: Proves `(√d * σ)^2 = d * σ^2` fits inside `d`-coordinate honest `L_2` variance while blowing up infinity norm by `√d`, which Bulyan's coordinate trim collapses back to `O(σ)`.
- **Krum `1,000×` Single-WeightHijack at `d = 10^6` Counterexample (`BulyanSoundnessExtractor.lean`)**: Machine-checks explicit `L_2`-valid / `L_∞`-catastrophic Byzantine gradient construction defeated by Bulyan.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Bulyan's ICML'18 `n ≥ 4f + 3` double-filtering arithmetic: selecting `θ = n - 2f` candidates via iterative Krum/GeoMed and then trimming `2f` extremes (`f` lowest + `f` highest) per coordinate leaves `β = θ - 2f = n - 4f ≥ 3` surviving gradients (`guaranteeing strictly positive honest majority inside every coordinate's trimmed window!`). | `bulyan_selection_count_at_least_two_f_plus_three`, `bulyan_trimmed_core_at_least_three`, `surviving_core_contains_strictly_positive_honest_vectors`, `concrete_f5_requires_23_workers` | [`FourFPlusThreeQuorum.lean`](VerifiedBulyan/FourFPlusThreeQuorum.lean) |
| Bulyan's coordinate-wise `β`-closest median/trimmed-mean bound: proving that when `β = θ - 2f > 0` and at most `f` of the `θ` selected vectors are Byzantine, every coordinate's `2f`-trimmed window is bracketed on **both** left and right by honest values `[h_min, h_max]`. | `sorted_order_statistic_honest_bracketing`, `trimmed_mean_immune_to_arbitrarily_extreme_top_and_bottom_outliers`, `untrimmed_sum_diverges_linearly_with_single_outlier` | [`CoordinateTrimmedBound.lean`](VerifiedBulyan/CoordinateTrimmedBound.lean) |
| Why `L_2`-norm defenses (`Krum` / `Multi-Krum` / `GeoMed`) suffer `O(√d)` single-coordinate poisoning in `d`-dimensional deep networks: an attacker concentrating the entire `L_2` ball slack `(d * σ^2)` into **one** weight coordinate achieves `√d * σ` shift (`1,000×` at `d = 10^6` parameters!), whereas Bulyan bounds every coordinate independently by `O(σ)`! | `single_coordinate_spike_matches_d_coordinate_uniform_l2_squared`, `million_parameter_model_gives_1000x_single_weight_leverage`, `bulyan_coordinate_trim_caps_spike_back_to_honest_sigma` | [`DimensionalSqrtDLeverage.lean`](VerifiedBulyan/DimensionalSqrtDLeverage.lean) |
| TWO ICML'18 counterexamples: (1) **`Krum` Single-Coordinate `√d` Poisoning (`At d = 1,000,000` Weights, Krum Accepts a Vector Shifting Parameter `w_0` by `1,000` Units While Honest Coordinates Lie in `[0, 1]`!)**, and (2) **`n = 4f + 2` Breakdown (`θ - 2f = 2` Insufficient for Majority Trimming When `f` Survivors Are Byzantine)**. | `krum_l2_ball_accepts_1000x_single_coordinate_poison_at_d_1e6`, `four_f_plus_two_leaves_only_two_after_double_trim`, `four_f_plus_zero_collapses_trimmed_window_to_empty` | [`BulyanSoundnessExtractor.lean`](VerifiedBulyan/BulyanSoundnessExtractor.lean) |

Total machine-checked declarations audited: **13** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why `n ≥ 2f + 3` Suffices for Krum in `1D` Yet Bulyan Demands `n ≥ 4f + 3` in High Dimensions ([`FourFPlusThreeQuorum.lean`](VerifiedBulyan/FourFPlusThreeQuorum.lean))**:
   - **Open Problem During Verification**: Why does Bulyan pay an extra `2f` worker threshold (`4f + 3` vs `2f + 3`)?
   - **Our Solution**: Stage 1 (`Krum` selection) already consumes `2f` margin (`picking θ = n - 2f` vectors, up to `f` of which can STILL be Byzantine!). Stage 2's coordinate-wise trimmed mean must then discard `f` low AND `f` high outliers (`2f` more!) while leaving a non-empty core `θ - 2f ≥ 3` (`hence n - 4f ≥ 3 ⇔ n ≥ 4f + 3`)!
2. **Why `L_2` Distance Alone Cannot Protect Million-Parameter Neural Nets ([`DimensionalSqrtDLeverage.lean`](VerifiedBulyan/DimensionalSqrtDLeverage.lean))**:
   - **Open Problem During Verification**: Honest SGD gradients have `E[‖g_i - g_j‖_2^2] = O(d σ^2)`.
   - **Our Solution**: Any `L_2`-only rule must tolerate radius `O(√d σ)`, letting an adversary dump the *entire* `√d σ` budget onto a single critical neuron bias!

## Scope

This repository mechanizes Bulyan's `n ≥ 4f + 3` two-stage quorum bounds, coordinate-wise trimmed-mean honest bracketing, `O(√d)` vs `O(1)` infinity-norm leverage analysis, and high-dimensional Krum single-coordinate poisoning counterexamples.

## Axiom Audit

[`VerifiedBulyan/Audit/Axioms.lean`](VerifiedBulyan/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedBulyan/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_bulyan,
  author       = {Xu, Hao},
  title        = {{Verified Bulyan}: A {Lean~4} Formalization of the `n ≥ 4f + 3` Double-Quorum Feasibility Bound, Coordinate-Wise Trimmed-Mean Elimination of `O(√d)` High-Dimensional Krum Poisoning Leeway, and Single-Coordinate `√d`-Leverage Attack Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-bulyan}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *The Hidden Vulnerability of Distributed Learning in Byzantium* by El Mahdi El Mhamdi, Rachid Guerraoui, and Sébastien Rouault (35th International Conference on Machine Learning — ICML 2018, PMLR Vol. 80, pp. 1353–1362). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
