# The sharp exponential scale of edit-distance distortion (result 099)

Declarations: ComparatorChallenges/EditDistance.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `edit_distance_main`

There are c, C ∈ ℝ with the following properties:
- 0 < c.
- 0 < C.
- There is d₀ ∈ ℕ, depending only on c and C, with the following property. Let d ≥ d₀. Let E = *exponential scale*(c, d). Let K = *exponential scale*(C, d). All of the following hold:
  - Let Alpha be a finite type. Suppose that 2 ≤ (the number of elements of Alpha). Then E ≤ *edit distortion*(Alpha, d) and *edit distortion*(Alpha, d) ≤ K.
  - length cap d has a *binary witness* with constant c.
  - E ≤ *supremum over alphabets*(d).
  - *supremum over alphabets*(d) ≤ K.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L67) · `OAI.edit_distance_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “length cap Y has a *binary witness* with constant X” stands for *binary witness*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *binary witness* | `OAI.EditDistortion.BinaryWitness` |
| *edit distortion* | `OAI.EditDistortion.E` |
| *exponential scale* | `OAI.EditDistortion.exponentScale` |
| *supremum over alphabets* | `OAI.EditDistortion.alphabetSup` |
