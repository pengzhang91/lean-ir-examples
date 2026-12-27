# The metric k-median approximation threshold and recovery (result 125)

Declarations: ComparatorChallenges/KMedianRecovery.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `global_application`

There is σ ∈ ℝ with the following properties:
- 0 < σ.
- Let a ∈ ℝ. Suppose that 0 < a. Then there is a *fair-bit algorithm* A with the following properties:
  - Let I be a *rational pseudometric instance*. Let s be an element of *seed*(A, I). Then *output*(A, I, s) is *feasible* for I.
  - 1 − *real power*(↑(#*clients*(I) + #*facilities*(I)) + 2, −a) ≤ *success probability*(A, I, (2 − σ) · *real value*(*optimum*(I))) for every *rational pseudometric instance* I.
  - *expected cost*(A, I) ≤ (2 − σ) · *real value*(*optimum*(I)) for every *rational pseudometric instance* I.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L102) · `OAI.MetricKMedianRecovery.global_application`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *feasible* for X” stands for *feasible*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *clients* | `OAI.MetricKMedianRecovery.RationalMetricInput.clients` |
| *expected cost* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.expectedCost` |
| *facilities* | `OAI.MetricKMedianRecovery.RationalMetricInput.facilities` |
| *fair-bit algorithm* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm` |
| *feasible* | `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible` |
| *optimum* | `OAI.MetricKMedianRecovery.RationalMetricInput.optimum` |
| *output* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.output` |
| *rational pseudometric instance* | `OAI.MetricKMedianRecovery.RationalMetricInput` |
| *real power* | `Real.rpow` |
| *real value* | `Rat.cast` |
| *seed* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.Seed` |
| *success probability* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.successProbability` |
