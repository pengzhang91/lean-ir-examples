# Bounded-distortion L₁ embeddings of planar and bounded-treewidth graphs (result 089)

Declarations: ComparatorChallenges/PlanarL1.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `planar_graph_metrics_embed_L1`

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let n ∈ ℕ. Let G be an element of *simple graph*({0, …, n − 1}). Let length be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ. Suppose that G is *connected*. Suppose that G is *planar*. Suppose that for all elements of {0, …, n − 1} u and v, length(u, v) = length(v, u). Suppose that for all elements of {0, …, n − 1} u and v, if u and v are *adjacent* in G, then 0 < length(u, v). Then there are a type Ω, an element measurable of *measurable space*(Ω), an element μ of *measure*(Ω) and a function f from {0, …, n − 1} to ↥*Lebesgue space*(ℝ, 1, μ), depending only on C, n, G and length, with the following property. Let x and y be elements of {0, …, n − 1}. Then *graph distance*(G, length, x, y) ≤ ‖f(x) − f(y)‖ and ‖f(x) − f(y)‖ ≤ C · *graph distance*(G, length, x, y).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PlanarL1.lean#L46) · `OAI.PlanarL1.planar_graph_metrics_embed_L1`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y and Z are *adjacent* in X” stands for *adjacent*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Lebesgue space* | `MeasureTheory.Lp` |
| *adjacent* | `SimpleGraph.Adj` |
| *connected* | `SimpleGraph.Connected` |
| *graph distance* | `OAI.PlanarL1.graphDistance` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *planar* | `OAI.PlanarL1.IsPlanar` |
| *simple graph* | `SimpleGraph` |
