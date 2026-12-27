# Uniform sparsest cut: hardness and semidefinite gaps (result 117)

Declarations: ComparatorChallenges/UniformSparsestCut.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `mainGap`

There is c ∈ ℝ with the following properties:
- 0 < c.
- There are a sequence n of natural numbers and a function C assigning to each j ∈ ℕ an element of *capacity matrix*(n(j)) with the following properties:
  - 2 ≤ n(j) for every j ∈ ℕ.
  - n *tends to* (*filter at infinity*) along *filter at infinity*.
  - 0 < *Goemans-Linial value*(C(j)) for every j ∈ ℕ.
  - For all sufficiently large j ∈ ℕ, c · √*natural logarithm*(n(j)) / *natural logarithm*(*natural logarithm*(n(j)))<sup>3</sup> ≤ *integral optimum*(C(j)) / *Goemans-Linial value*(C(j)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L40) · `OAI.UniformSparsestCut.mainGap`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *tends to* Z along Y” stands for *tends to*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Goemans-Linial value* | `OAI.UniformSparsestCut.glValue` |
| *capacity matrix* | `OAI.UniformSparsestCut.Capacity` |
| *filter at infinity* | `Filter.atTop` |
| *integral optimum* | `OAI.UniformSparsestCut.OPT` |
| *natural logarithm* | `Real.log` |
| *tends to* | `Filter.Tendsto` |
