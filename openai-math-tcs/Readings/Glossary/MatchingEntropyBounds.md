# Glossary · Approximate counting and entropy of perfect matchings (result 113)

Definitions of the labels in [the MatchingEntropyBounds readings](../MatchingEntropyBounds.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V and E be types in universes uV and uE, respectively. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E).

### Setting B

Let V and E be types in universes uV and uE, respectively. Let G be an element of *loopless multigraph*(V, E).

### Setting C

Let V and E be types in universes uV and uE, respectively. Assume that E is *finite*. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E).

## *complement entropy*

Let E be a finite type. Let x be a function from E to ℝ.

By definition, *complement entropy*(x) = *entropy*((e ↦ 1 − x(e))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L63) · `OAI.MatchingEntropyBounds.Refined.complementEntropy`

## *entropy*

Let ι be a finite type. Let p be a function from ι to ℝ.

By definition, *entropy*(p) = (the sum of *entropy term*(p(i)) over all elements i of ι).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L55) · `OAI.MatchingEntropyBounds.entropy`

## *loopless multigraph*

Let V and E be types in universes uV and uE, respectively. Let left and right be functions from E to V.

Suppose that left(e) ≠ right(e) for every element e of E.

Together, these make the element of *loopless multigraph*(V, E) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L14) · `OAI.MatchingEntropyBounds.LooplessGraph`

## *perfect matching polytope*

*Setting A.*

By definition, *perfect matching polytope*(G) = *convex hull*(ℝ)(*range*(*indicator vector*(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L41) · `OAI.MatchingEntropyBounds.LooplessGraph.polytope`

## *set of perfect matchings*

*Setting B.*

By definition, elements of *set of perfect matchings*(G) are members of (the set of finite sets M of elements of E such that M is a *perfect matching* of G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L33) · `OAI.MatchingEntropyBounds.LooplessGraph.Matching`

## *supremum entropy of matching laws*

*Setting C.* Let y be a function from E to ℝ.

By definition, *supremum entropy of matching laws*(G, y) = *supremum*((the image of *matching laws with marginals*(G, y) under *entropy*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L58) · `OAI.MatchingEntropyBounds.maxMatchingEntropy`

## *perfect matching*

*Setting B.* Let M be a finite set of elements of E.

By definition, M is a *perfect matching* of G if and only if the following holds.

Let v be an element of V.

Then (the property e ↦ e ∈ M and e is *incident* to v in G) is *satisfied by exactly one element*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L30) · `OAI.MatchingEntropyBounds.LooplessGraph.IsPerfectMatching`

## *matching laws with marginals*

*Setting C.* Let y be a function from E to ℝ.

By definition, *matching laws with marginals*(G, y) = (the set of p ∈ *probability simplex*(*set of perfect matchings*(G)) such that *edge marginal*(G, p) = y).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L52) · `OAI.MatchingEntropyBounds.LooplessGraph.feasibleLaws`

## *indicator vector*

*Setting A.* Let M be an element of *set of perfect matchings*(G). Let e be an element of E.

By definition, *indicator vector*(G, M, e) = (1 if e ∈ (M : (Finset E)), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L38) · `OAI.MatchingEntropyBounds.LooplessGraph.indicator`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L15) · `OAI.MatchingEntropyBounds.LooplessGraph.left` · field of `OAI.MatchingEntropyBounds.LooplessGraph`

## *mk*

*mk* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L14) · `OAI.MatchingEntropyBounds.LooplessGraph.mk` · constructor of `OAI.MatchingEntropyBounds.LooplessGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L16) · `OAI.MatchingEntropyBounds.LooplessGraph.right` · field of `OAI.MatchingEntropyBounds.LooplessGraph`

## *incident*

*Setting B.* Let v be an element of V. Let e be an element of E.

By definition, e is *incident* to v in G if and only if the following holds.

*first endpoint*(G, e) = v or *second endpoint*(G, e) = v.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L24) · `OAI.MatchingEntropyBounds.LooplessGraph.Incident`

## *edge marginal*

*Setting C.* Let p be a function from *set of perfect matchings*(G) to ℝ. Let e be an element of E.

By definition, *edge marginal*(G, p, e) = (the sum of (p(M) · *indicator vector*(G, M, e)) over all elements M of *set of perfect matchings*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L44) · `OAI.MatchingEntropyBounds.LooplessGraph.mean`

## *probability simplex*

Let Index be a finite type.

By definition, *probability simplex*(Index) = (the set of functions weights from Index to ℝ such that (0 ≤ weights(index) for every element index of Index) and (the sum of weights(index) over all elements index of Index) = 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L49) · `OAI.MatchingEntropyBounds.probabilitySimplex`

## Labels

| Label | Lean constant |
|---|---|
| *complement entropy* | `OAI.MatchingEntropyBounds.Refined.complementEntropy` |
| *convex hull* | `convexHull` |
| *edge marginal* | `OAI.MatchingEntropyBounds.LooplessGraph.mean` |
| *entropy* | `OAI.MatchingEntropyBounds.entropy` |
| *entropy term* | `Real.negMulLog` |
| *finite* | `Fintype` |
| *first endpoint* | `OAI.MatchingEntropyBounds.LooplessGraph.left` |
| *incident* | `OAI.MatchingEntropyBounds.LooplessGraph.Incident` |
| *indicator vector* | `OAI.MatchingEntropyBounds.LooplessGraph.indicator` |
| *loopless multigraph* | `OAI.MatchingEntropyBounds.LooplessGraph` |
| *matching laws with marginals* | `OAI.MatchingEntropyBounds.LooplessGraph.feasibleLaws` |
| *mk* | `OAI.MatchingEntropyBounds.LooplessGraph.mk` |
| *perfect matching* | `OAI.MatchingEntropyBounds.LooplessGraph.IsPerfectMatching` |
| *perfect matching polytope* | `OAI.MatchingEntropyBounds.LooplessGraph.polytope` |
| *probability simplex* | `OAI.MatchingEntropyBounds.probabilitySimplex` |
| *range* | `Set.range` |
| *satisfied by exactly one element* | `ExistsUnique` |
| *second endpoint* | `OAI.MatchingEntropyBounds.LooplessGraph.right` |
| *set of perfect matchings* | `OAI.MatchingEntropyBounds.LooplessGraph.Matching` |
| *supremum* | `SupSet.sSup` |
| *supremum entropy of matching laws* | `OAI.MatchingEntropyBounds.maxMatchingEntropy` |
