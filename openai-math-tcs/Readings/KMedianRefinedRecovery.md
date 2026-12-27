# The metric k-median approximation threshold and recovery (result 125)

Declarations: ComparatorChallenges/KMedianRefinedRecovery.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `refined_recovery`

Let bound be a *polynomial* over ℕ. Let ε and L₀ be real numbers. Let μ ∈ ℚ.

Suppose that 0 < ε. Suppose that 0 < L₀. Suppose that 0 < μ. Suppose that μ ≤ 1 / 4. Suppose that *real value*(μ) ≤ ε / 12.

Then there is a *fair-bit algorithm* A with the following properties:
- A has *polynomial work* on inputs bounded by bound.
- Let I be an *anchored integral instance*. Suppose that I is *polynomially bounded* by bound. Let ζ ∈ ℝ. Suppose that 0 < ζ. Suppose that ζ < 1. All of the following hold:
  - *output*(A, I, ζ, s) is *feasible* for *underlying instance*(I) for every element s of *seed*(A, I, ζ).
  - 1 − ζ ≤ *success probability*(A, I, ζ, (1 + 2 / *exp*(1) + ε) · *real value*(*cost*(*underlying instance*(I), *centers*(C)))) for every element C of *proxy certificate*(I, μ, L₀).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L153) · `OAI.MetricKMedianRecovery.RefinedRecovery.refined_recovery`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *feasible* for X” stands for *feasible*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *anchored integral instance* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input` |
| *centers* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.centers` |
| *cost* | `OAI.MetricKMedianRecovery.RationalMetricInput.cost` |
| *exp* | `Real.exp` |
| *fair-bit algorithm* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm` |
| *feasible* | `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible` |
| *output* | `OAI.MetricKMedianRecovery.RefinedRecovery.output` |
| *polynomial* | `Polynomial` |
| *polynomial work* | `OAI.MetricKMedianRecovery.RefinedRecovery.PolynomialWork` |
| *polynomially bounded* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.Bounded` |
| *proxy certificate* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate` |
| *real value* | `Rat.cast` |
| *seed* | `OAI.MetricKMedianRecovery.RefinedRecovery.Seed` |
| *success probability* | `OAI.MetricKMedianRecovery.RefinedRecovery.successProbability` |
| *underlying instance* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.metric` |
