# Beyond the square-root exponent for depth-three circuits (result 112)

Declarations: ComparatorChallenges/DepthThree.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `exists_polynomial_time_language_depth_three_lower_bound`

There are a function L from lists of Booleans to Bool, a *deterministic multitape machine* M, C ∈ ℕ and a ∈ ℕ with the following properties:
- 0 < C.
- 0 < a.
- M *halts with answer* L(w) on w within C · (*length*(w) + 1)<sup>a</sup> steps for every list w of Booleans.
- Let A ∈ ℝ. Suppose that 0 < A. Then there is N ∈ ℕ, depending only on L, M, C, a and A, with the following property. Let n ≥ N. Let D be an element of *depth-three circuit*({0, …, n − 1}). Suppose that D *computes* (x ↦ L(*list of values*(x))). Then in ℝ, 2<sup>A · √n</sup> < the *circuit size* of D.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L133) · `OAI.DepthThreeLowerBound.exists_polynomial_time_language_depth_three_lower_bound`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *computes* Y” stands for *computes*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *circuit size* of X” stands for *circuit size*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *circuit size* | `OAI.DepthThreeLowerBound.Circuit3.gateCount` |
| *computes* | `OAI.DepthThreeLowerBound.Circuit3.Computes` |
| *depth-three circuit* | `OAI.DepthThreeLowerBound.Circuit3` |
| *deterministic multitape machine* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine` |
| *halts with answer* | `OAI.DepthThreeLowerBound.MultiTapeHaltsIn` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
