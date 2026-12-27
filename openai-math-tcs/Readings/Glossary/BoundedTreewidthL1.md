# Glossary · Bounded-distortion L₁ embeddings of planar and bounded-treewidth graphs (result 089)

Definitions of the labels in [the BoundedTreewidthL1 readings](../BoundedTreewidthL1.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V be a type. Let G be an element of *simple graph*(V). Let ℓ be a function from ↥*edge set*(G) to ℝ.

## *embedding into finite-dimensional L₁*

*Setting A.* Let C ∈ ℝ.

By definition, G with edge lengths ℓ has an *embedding into finite-dimensional L₁* with distortion at most C if and only if the following holds.

There are m ∈ ℕ and a function F from V to *Lp product*(1, (f ∈ {0, …, m − 1} ↦ the type ℝ)), depending only on V, G, ℓ and C, with the following property.

Let u and v be elements of V.

Then *shortest path distance*(G, ℓ, u, v) ≤ ‖F(u) − F(v)‖ and ‖F(u) − F(v)‖ ≤ C · *shortest path distance*(G, ℓ, u, v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BoundedTreewidthL1.lean#L29) · `OAI.BoundedTreewidthL1.HasL1Embedding`

## *tree decomposition*

Let V be a type. Let G be an element of *simple graph*(V). Assume that equality on V is decidable. Let k ∈ ℕ.

By definition, G has a *tree decomposition* of bag size at most k if and only if the following holds.

There are n ∈ ℕ, an element T of *simple graph*({0, …, n − 1}) and a function bag from {0, …, n − 1} to finite sets of elements of V with the following properties:
- T *is a tree*.
- Let v be an element of V. Then there is t ∈ {0, …, n − 1} such that v ∈ bag(t).
- Let u and v be elements of V. Suppose that u and v are *adjacent* in G. Then there is t ∈ {0, …, n − 1} such that u, v ∈ bag(t).
- *induced subgraph*({t ∈ {0, …, n − 1} : v ∈ bag(t)}, T) is *connected* for every element v of V.
- #bag(t) ≤ k for every t ∈ {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BoundedTreewidthL1.lean#L21) · `OAI.BoundedTreewidthL1.HasTreeDecomposition`

## *shortest path distance*

*Setting A.* Let u and v be elements of V.

By definition, *shortest path distance*(G, ℓ, u, v) = the *infimum* of {r ∈ ℝ : there is an element p of *walk*(G, u, v) such that p *is a path* and *walk length*(G, ℓ, p) = r}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BoundedTreewidthL1.lean#L18) · `OAI.BoundedTreewidthL1.shortestPathDistance`

## *walk length*

*Setting A.* Let v be an element of V.

All of the following hold:
- *walk length*(G, ℓ, *empty walk*(G, v)) = 0.
- Let v_1 and v_2 be elements of V. Suppose that v and v_2 are *adjacent* in G, and call this assumption h. Let p be an element of *walk*(G, v_2, v_1). Then *walk length*(G, ℓ, *prepended walk*(v, p)) = ℓ(⟨*unordered pair*(v, v_2)⟩) + *walk length*(G, ℓ, p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BoundedTreewidthL1.lean#L13) · `OAI.BoundedTreewidthL1.walkLength`

## Labels

| Label | Lean constant |
|---|---|
| *Lp product* | `PiLp` |
| *adjacent* | `SimpleGraph.Adj` |
| *connected* | `SimpleGraph.Connected` |
| *edge set* | `SimpleGraph.edgeSet` |
| *embedding into finite-dimensional L₁* | `OAI.BoundedTreewidthL1.HasL1Embedding` |
| *empty walk* | `SimpleGraph.Walk.nil` |
| *induced subgraph* | `SimpleGraph.induce` |
| *infimum* | `InfSet.sInf` |
| *is a path* | `SimpleGraph.Walk.IsPath` |
| *is a tree* | `SimpleGraph.IsTree` |
| *prepended walk* | `SimpleGraph.Walk.cons` |
| *shortest path distance* | `OAI.BoundedTreewidthL1.shortestPathDistance` |
| *simple graph* | `SimpleGraph` |
| *tree decomposition* | `OAI.BoundedTreewidthL1.HasTreeDecomposition` |
| *unordered pair* | `Sym2.mk` |
| *walk* | `SimpleGraph.Walk` |
| *walk length* | `OAI.BoundedTreewidthL1.walkLength` |
