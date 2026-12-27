# Glossary · Bounded-distortion L₁ embeddings of planar and bounded-treewidth graphs (result 089)

Definitions of the labels in [the PlanarL1 readings](../PlanarL1.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V be a type. Let G be an element of *simple graph*(V). Let length be a function from V and V to ℝ.

## *graph distance*

*Setting A.* Let u and v be elements of V.

By definition, *graph distance*(G, length, u, v) = the *infimum* of *range*((p ∈ *walk*(G, u, v) ↦ *walk length*(length, p))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PlanarL1.lean#L27) · `OAI.PlanarL1.graphDistance`

## *walk length*

*Setting A.* Let u be an element of V.

All of the following hold:
- *walk length*(length, *empty walk*(G, u)) = 0.
- Let v and w be elements of V. Suppose that u and w are *adjacent* in G. Let p be an element of *walk*(G, w, v). Then *walk length*(length, *prepended walk*(u, p)) = length(u, w) + *walk length*(length, p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PlanarL1.lean#L21) · `OAI.PlanarL1.walkLength`

## Labels without a checked definition

- *planar* `OAI.PlanarL1.IsPlanar`: no reading yet (ValueError: a function whose arguments include a proof or an instance and whose values are data, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *adjacent* | `SimpleGraph.Adj` |
| *empty walk* | `SimpleGraph.Walk.nil` |
| *graph distance* | `OAI.PlanarL1.graphDistance` |
| *infimum* | `InfSet.sInf` |
| *prepended walk* | `SimpleGraph.Walk.cons` |
| *range* | `Set.range` |
| *simple graph* | `SimpleGraph` |
| *walk* | `SimpleGraph.Walk` |
| *walk length* | `OAI.PlanarL1.walkLength` |
