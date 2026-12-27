# Threshold repetition for entangled games (result 277)

Declarations: ComparatorChallenges/EntangledGames.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `threshold_parallel_repetition`

There is κ ∈ ℝ with the following properties:
- 0 < κ.
- Let x, y, a and b be natural numbers. Let G be an element of *two-player game*(x, y, a, b). Let v = *entangled value*(G). Suppose that v < 1. Let δ ∈ ℝ. Suppose that 0 < δ. Suppose that δ < 1 − v. Let k ≥ 1. Let E = *exp*((−κ · δ<sup>13</sup> / (1 + *natural logarithm*((a + 1) · (b + 1)))) · k). All of the following hold:
  - *threshold winning probability*(G, δ, S) ≤ E for every element S of *repeated-game strategy*(x, y, a, b, k).
  - *threshold value*(k, G, δ) ≤ E.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L64) · `OAI.ThresholdParallelRepetition.threshold_parallel_repetition`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *entangled value* | `OAI.ThresholdParallelRepetition.entangledValue` |
| *exp* | `Real.exp` |
| *natural logarithm* | `Real.log` |
| *repeated-game strategy* | `OAI.ThresholdParallelRepetition.RepeatedStrategy` |
| *threshold value* | `OAI.ThresholdParallelRepetition.thresholdValue` |
| *threshold winning probability* | `OAI.ThresholdParallelRepetition.thresholdProbability` |
| *two-player game* | `OAI.ThresholdParallelRepetition.Game` |
