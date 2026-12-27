# Polynomial removal fails for ordered binary matrices (result 190)

Declarations: ComparatorChallenges/MatrixRemoval.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `no_polynomial_removal_bound`

Let c and C be real numbers.

Suppose that 0 < c. Suppose that 0 < C.

Then there is n ∈ ℕ with the following properties:
- 1 ≤ n.
- There is ε ∈ ℝ with the following properties:
  - 0 < ε.
  - ε < 1.
  - There is an element A of *binary matrix*(n) such that *normalized edit distance*(A) ≥ ε and *number of induced ordered copies*(*explicit pattern*, A) < c · *real power*(ε, C) · n<sup>132</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L63) · `OAI.Problem348.no_polynomial_removal_bound`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *binary matrix* | `OAI.Problem348.BinaryMatrix` |
| *explicit pattern* | `OAI.Problem348.fixedH` |
| *normalized edit distance* | `OAI.Problem348.fixedDistance` |
| *number of induced ordered copies* | `OAI.Problem348.copyCount` |
| *real power* | `Real.rpow` |
