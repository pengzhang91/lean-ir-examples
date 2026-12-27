# Glossary · Deterministic construction of strong thin spanning trees (result 174)

Definitions of the labels in [the StrongThinTree readings](../StrongThinTree.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and m be natural numbers. Let G be an element of *loopless multigraph*(n, m). Let T be a finite set of elements of {0, …, m − 1}.

## *strong thin-tree bound*

By definition, *strong thin-tree bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let k ≥ 1. Let n and m be natural numbers. Suppose that 2 ≤ n. Let G be an element of *loopless multigraph*(n, m). Suppose that G is k-*edge-connected*. Then there is a finite set T of elements of {0, …, m − 1} with the following properties:
  - T is a *spanning tree* of G.
  - Let S be a finite set of elements of {0, …, n − 1}. Suppose that S is *nonempty*. Suppose that S ≠ *full set*. Then #*cut*(G, T, S) ≤ (C / k) · #*cut*(G, *full set*, S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L31) · `OAI.StrongThinTree.MainStatement`

## *loopless multigraph*

Let n and m be natural numbers. Let left and right be functions from {0, …, m − 1} to {0, …, n − 1}.

Suppose that left(e) ≠ right(e) for every e ∈ {0, …, m − 1}.

Together, these make the element of *loopless multigraph*(n, m) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L7) · `OAI.StrongThinTree.MultiGraph`

## *edge-connected*

Let n and m be natural numbers. Let G be an element of *loopless multigraph*(n, m). Let k ∈ ℕ.

By definition, G is k-*edge-connected* if and only if the following holds.

Let S be a finite set of elements of {0, …, n − 1}.

Suppose that S is *nonempty*. Suppose that S ≠ *full set*.

Then k ≤ #*cut*(G, *full set*, S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L25) · `OAI.StrongThinTree.MultiGraph.EdgeConnected`

## *spanning tree*

*Setting A.*

By definition, T is a *spanning tree* of G if and only if the following holds.

All of the following hold:
- T *connects* G.
- For every e ∈ T, it is not the case that *without element*(T, e) *connects* G.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L22) · `OAI.StrongThinTree.MultiGraph.SpanningTree`

## *cut*

*Setting A.* Let S be a finite set of elements of {0, …, n − 1}.

By definition, *cut*(G, T, S) = {e ∈ T : (*first endpoint*(G, e) ∈ S and *second endpoint*(G, e) ∉ S) or (*second endpoint*(G, e) ∈ S and *first endpoint*(G, e) ∉ S)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L14) · `OAI.StrongThinTree.MultiGraph.cut`

## *connects*

*Setting A.*

By definition, T *connects* G if and only if the following holds.

Let S be a finite set of elements of {0, …, n − 1}.

Suppose that S is *nonempty*. Suppose that S ≠ *full set*.

Then *cut*(G, T, S) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L19) · `OAI.StrongThinTree.MultiGraph.Connected`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L8) · `OAI.StrongThinTree.MultiGraph.left` · field of `OAI.StrongThinTree.MultiGraph`

## *multigraph with endpoints*

*multigraph with endpoints* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L7) · `OAI.StrongThinTree.MultiGraph.mk` · constructor of `OAI.StrongThinTree.MultiGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/StrongThinTree.lean#L9) · `OAI.StrongThinTree.MultiGraph.right` · field of `OAI.StrongThinTree.MultiGraph`

## Labels

| Label | Lean constant |
|---|---|
| *connects* | `OAI.StrongThinTree.MultiGraph.Connected` |
| *cut* | `OAI.StrongThinTree.MultiGraph.cut` |
| *edge-connected* | `OAI.StrongThinTree.MultiGraph.EdgeConnected` |
| *first endpoint* | `OAI.StrongThinTree.MultiGraph.left` |
| *full set* | `Finset.univ` |
| *loopless multigraph* | `OAI.StrongThinTree.MultiGraph` |
| *multigraph with endpoints* | `OAI.StrongThinTree.MultiGraph.mk` |
| *nonempty* | `Finset.Nonempty` |
| *second endpoint* | `OAI.StrongThinTree.MultiGraph.right` |
| *spanning tree* | `OAI.StrongThinTree.MultiGraph.SpanningTree` |
| *strong thin-tree bound* | `OAI.StrongThinTree.MainStatement` |
| *without element* | `Finset.erase` |
