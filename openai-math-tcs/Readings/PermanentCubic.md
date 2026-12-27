# A cubic permanent–determinant lower bound (result 108)

Declarations: ComparatorChallenges/PermanentCubic.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `permanent_cubic_lower_bounds`

All of the following hold:
- Let m and n be natural numbers. Suppose that 1408 ≤ m. Suppose that *permanent polynomial*(m) has a *border determinantal representation* of size n. Then m<sup>3</sup> / (5529600 · *exp*(1)) ≤ n.
- Let m and n be natural numbers. Suppose that 1408 ≤ m. Suppose that *permanent polynomial*(m) has an *exact determinantal representation* of size n. Then m<sup>3</sup> / (5529600 · *exp*(1)) ≤ n.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L33) · `OAI.PermanentBorder.permanent_cubic_lower_bounds`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y has a *border determinantal representation* of size X” stands for *border determinantal representation*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *border determinantal representation* | `OAI.PermanentBorder.HasBorderDeterminant` |
| *exact determinantal representation* | `OAI.PermanentBorder.HasExactDeterminant` |
| *exp* | `Real.exp` |
| *permanent polynomial* | `OAI.PermanentBorder.permanentPolynomial` |
