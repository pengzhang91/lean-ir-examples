# The sharp exponential scale of edit-distance distortion (result 099)

Declarations: ComparatorChallenges/BinaryEditLower.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `binary_lower_bound`

There is c ∈ ℝ with the following properties:
- 0 < c.
- There is d₀ ∈ ℕ, depending only on c, with the following property. Let d ≥ d₀. There is n ∈ ℕ with the following properties:
  - 1 ≤ n.
  - n ≤ d.
  - There is a finite set W of elements of *fixed-length word*(the type Bool, n) such that 2 ≤ #W and *exponential scale*(c, d) ≤ the *edit-distance ℓ₁ distortion* of W.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L51) · `OAI.TreeEdit.binary_lower_bound`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *edit-distance ℓ₁ distortion* of X” stands for *edit-distance ℓ₁ distortion*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *edit-distance ℓ₁ distortion* | `OAI.TreeEdit.BinaryLower.binarySetDistortion` |
| *exponential scale* | `OAI.TreeEdit.BinaryLower.growth` |
| *fixed-length word* | `OAI.TreeEdit.Word` |
