# A superquadratic separation of sensitivity and block sensitivity (result 132)

Declarations: ComparatorChallenges/SensitivitySeparation.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `quantitative_separation`

Let d ≥ 1.

There are n ∈ ℕ and a function f from ({0, …, n − 1} → Bool) to Bool with the following properties:
- 0 < n.
- f((the constant function *false*)) = *false*.
- There are functions x and y from {0, …, n − 1} to Bool with the following property. f(x) ≠ f(y).
- In ℝ, 2<sup>d</sup> / (4 · (d + 2)<sup>2</sup>) ≤ *block sensitivity*(f) / *sensitivity*(f)<sup>2</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SensitivitySeparation.lean#L30) · `OAI.Paper320.quantitative_separation`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *block sensitivity* | `OAI.Paper320.blockSensitivity` |
| *false* | `Bool.false` |
| *sensitivity* | `OAI.Paper320.sensitivity` |
