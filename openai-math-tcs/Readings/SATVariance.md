# Limiting random SAT thresholds, sharp variance and computability (result 235)

Declarations: ComparatorChallenges/SATVariance.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `variance_main`

Let k ≥ 3.

All of the following hold:
- There is C ∈ ℝ with the following properties:
  - 0 ≤ C.
  - For every n ≥ k, *variance*(*hitting time*, *clause stream law*(n, k)) ≤ C · n · (*natural logarithm*(*exp*(1) · n) if k = 3, and 1 otherwise).
- Let B ∈ ℝ. Suppose that 0 < B. Then there is C ∈ ℝ with the following properties:
  - 0 ≤ C.
  - For every n ≥ k, *variance*(*clipped hitting time*(B), *clause stream law*(n, k)) ≤ C · n · (*natural logarithm*(*exp*(1) · n) if k = 3, and 1 otherwise).
- There is c ∈ ℝ with the following properties:
  - 0 < c.
  - There is N ∈ ℕ, depending only on k and c, with the following property. Let n ≥ N with k ≤ n. Then c · n ≤ *variance*(*hitting time*, *clause stream law*(n, k)).
  - Let B ∈ ℝ. Suppose that *natural logarithm*(2) / (−*natural logarithm*(1 − ((2<sup>k</sup>)⁻¹))) < B. Then there is N ∈ ℕ, depending only on k, c and B, with the following property. Let n ≥ N with k ≤ n. Then c · n ≤ *variance*(*clipped hitting time*(B), *clause stream law*(n, k)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L54) · `OAI.RandomKSAT.variance_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *clause stream law* | `OAI.RandomKSAT.streamLaw` |
| *clipped hitting time* | `OAI.RandomKSAT.T` |
| *exp* | `Real.exp` |
| *hitting time* | `OAI.RandomKSAT.H` |
| *natural logarithm* | `Real.log` |
| *variance* | `ProbabilityTheory.variance` |
