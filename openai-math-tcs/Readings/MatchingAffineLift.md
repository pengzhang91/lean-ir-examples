# Exponential semidefinite complexity of perfect matching (result 126)

Declarations: ComparatorChallenges/MatchingAffineLift.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `affine_lift_lower_bound`

Let C ∈ ℝ.

Suppose that 0 < C.

Then there is n₀ ∈ ℕ with the following properties:
- 4 ≤ n₀.
- Let n ≥ n₀. Suppose that n is *even*. Let r ∈ ℕ. Suppose that the perfect matching polytope on n vertices has an *exact affine semidefinite lift* of size r. Then in ℝ, n<sup>C</sup> < r.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L27) · `OAI.PerfectMatchingPSD.affine_lift_lower_bound`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “the perfect matching polytope on X vertices has an *exact affine semidefinite lift* of size Y” stands for *exact affine semidefinite lift*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *even* | `Even` |
| *exact affine semidefinite lift* | `OAI.PerfectMatchingPSD.HasAffineLift` |
