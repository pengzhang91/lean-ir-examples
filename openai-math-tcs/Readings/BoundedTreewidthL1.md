# Bounded-distortion L₁ embeddings of planar and bounded-treewidth graphs (result 089)

Declarations: ComparatorChallenges/BoundedTreewidthL1.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main_theorem`

Let k ≥ 2.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let V be a finite type with decidable equality. Assume that V is *nonempty*. Let G be an element of *simple graph*(V). Suppose that G is *connected*. Suppose that G has a *tree decomposition* of bag size at most k. Let ℓ be a function from ↥*edge set*(G) to ℝ. Suppose that 0 < ℓ(e) for every member e of *edge set*(G). Then G with edge lengths ℓ has an *embedding into finite-dimensional L₁* with distortion at most C.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BoundedTreewidthL1.lean#L43) · `OAI.BoundedTreewidthL1.main_theorem`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X has a *tree decomposition* of bag size at most Y” stands for *tree decomposition*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *connected* | `SimpleGraph.Connected` |
| *edge set* | `SimpleGraph.edgeSet` |
| *embedding into finite-dimensional L₁* | `OAI.BoundedTreewidthL1.HasL1Embedding` |
| *nonempty* | `Nonempty` |
| *simple graph* | `SimpleGraph` |
| *tree decomposition* | `OAI.BoundedTreewidthL1.HasTreeDecomposition` |
