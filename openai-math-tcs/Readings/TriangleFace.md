# Approximate counting and entropy of perfect matchings (result 113)

Declarations: ComparatorChallenges/TriangleFace.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `triangle_expansion_face`

Let V and E be types in universes uV and uE, respectively. Let O = *restriction to old edges*(E). Assume that V and E are *finite*. Assume that equality on V is decidable. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E). Let K = *perfect matching polytope*(G). Let v be an element of V.

Suppose that (the number of elements of ↥(the set of elements e of E such that e is *incident* to v in G)) = 3. Suppose that *set of perfect matchings*(G) is *nonempty*.

Then there is a function c from E to {0, …, 2} with the following property. c is a *local labelling* at v in G; call this fact hc.

Let H = *triangle expansion*(G, c, v). Let P = *perfect matching polytope*(H). Let f = *local extension*(G, c, v). Let Q be the set of y ∈ P such that *cut mass*(H, y, *triangle vertices*(v)) = 1.

All of the following hold:
- (the image of K under f) = Q.
- Q is *convex* over (the type ℝ).
- Q is an *extreme subset* of P over (the type ℝ).
- O(f(x)) = x for every function x from E to ℝ.
- f(O(y)) = y for every y ∈ Q.
- Let x be a function from E to ℝ. Let e be an element of E. Then *map application*(f, x, *left injection*(e)) = x(e).
- Let x be a function from E to ℝ. Let i ∈ {0, …, 2}. Then *map application*(f, x, *right injection*(i)) = x(*edge with local label*(G, c, v, i)).
- Let x be a function from E to ℝ. Suppose that x(e) = 1 / 3 for every element e of E. Let e be an element of E ⊕ {0, …, 2}. Then *map application*(f, x, e) = 1 / 3.
- *minimal face*(P, f(x)) = (the image of *minimal face*(K, x) under f) for every x ∈ K.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L169) · `OAI.TriangleFace198.triangle_expansion_face`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *convex* over X” stands for *convex*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *convex* | `Convex` |
| *cut mass* | `OAI.MatchingEntropyBounds.LooplessGraph.cutMass` |
| *edge with local label* | `OAI.TriangleFace198.localEdge` |
| *extreme subset* | `IsExtreme` |
| *finite* | `Fintype` |
| *incident* | `OAI.MatchingEntropyBounds.LooplessGraph.Incident` |
| *left injection* | `Sum.inl` |
| *local extension* | `OAI.TriangleFace198.localExtension` |
| *local labelling* | `OAI.TriangleFace198.LocalLabels` |
| *loopless multigraph* | `OAI.MatchingEntropyBounds.LooplessGraph` |
| *map application* | `DFunLike.coe` |
| *minimal face* | `OAI.CanonicalFace198.minFace` |
| *nonempty* | `Nonempty` |
| *perfect matching polytope* | `OAI.MatchingEntropyBounds.LooplessGraph.polytope` |
| *restriction to old edges* | `OAI.TriangleFace198.oldRestriction` |
| *right injection* | `Sum.inr` |
| *set of perfect matchings* | `OAI.MatchingEntropyBounds.LooplessGraph.Matching` |
| *triangle expansion* | `OAI.MatchingEntropyBounds.Refined.triangleExpansion` |
| *triangle vertices* | `OAI.MatchingEntropyBounds.Refined.triangleVertices` |
