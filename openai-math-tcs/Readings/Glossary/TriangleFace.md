# Glossary · Approximate counting and entropy of perfect matchings (result 113)

Definitions of the labels in [the TriangleFace readings](../TriangleFace.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V and E be types in universes uV and uE, respectively. Assume that E is *finite*. Assume that equality on V is decidable. Let G be an element of *loopless multigraph*(V, E).

### Setting B

Let V and E be types in universes u_1 and u_2, respectively. Let G be an element of *loopless multigraph*(V, E).

### Setting C

Let V and E be types in universes uV and uE, respectively. Let G be an element of *loopless multigraph*(V, E).

### Setting D

Let V and E be types in universes uV and uE, respectively. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E).

## *cut mass*

*Setting A.* Let x be a function from E to ℝ. Let S be a finite set of elements of V.

By definition, *cut mass*(G, x, S) = (the sum of x(e) over all e ∈ *cut*(G, S)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L72) · `OAI.MatchingEntropyBounds.LooplessGraph.cutMass`

## *edge with local label*

*Setting B.* Let c be a function from E to {0, …, 2}. Let v be an element of V.

Suppose that c is a *local labelling* at v in G, and call this assumption hc.

Let i ∈ {0, …, 2}.

By definition, *edge with local label*(G, c, v, i) = *chosen witness*(hc(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L144) · `OAI.TriangleFace198.localEdge`

## *incident*

*Setting C.* Let v be an element of V. Let e be an element of E.

By definition, e is *incident* to v in G if and only if the following holds.

*first endpoint*(G, e) = v or *second endpoint*(G, e) = v.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L24) · `OAI.MatchingEntropyBounds.LooplessGraph.Incident`

## *local extension*

*Setting B.* Let c be a function from E to {0, …, 2}. Let v be an element of V.

Suppose that c is a *local labelling* at v in G.

By definition, *local extension*(G, c, v) = *linear map given by*(*additive map*((x ↦ *combined function*(x, (i ↦ x(*edge with local label*(G, c, v, i))))), *local extension additivity proof*(G, c, v)), *local extension homogeneity proof*(G, c, v)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L147) · `OAI.TriangleFace198.localExtension`

## *local labelling*

*Setting B.* Let v be an element of V. Let c be a function from E to {0, …, 2}.

By definition, c is a *local labelling* at v in G if and only if the following holds.

Let i ∈ {0, …, 2}.

Then (the property e ↦ e is *incident* to v in G and c(e) = i) is *satisfied by exactly one element*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L141) · `OAI.TriangleFace198.LocalLabels`

## *loopless multigraph*

Let V and E be types in universes uV and uE, respectively. Let left and right be functions from E to V.

Suppose that left(e) ≠ right(e) for every element e of E.

Together, these make the element of *loopless multigraph*(V, E) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L14) · `OAI.MatchingEntropyBounds.LooplessGraph`

## *minimal face*

Let A be a type that is an *additive commutative group*. Assume that *module*(ℝ, A). Let P ⊆ A. Let x be an element of A.

By definition, *minimal face*(P, x) = *intersection*(*faces containing*(P, x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L131) · `OAI.CanonicalFace198.minFace`

## *perfect matching polytope*

*Setting D.*

By definition, *perfect matching polytope*(G) = *convex hull*(ℝ)(*range*(*indicator vector*(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L41) · `OAI.MatchingEntropyBounds.LooplessGraph.polytope`

## *restriction to old edges*

Let E be a type.

By definition, *restriction to old edges*(E) = *linear map given by*(*additive map*((y ↦ (e ↦ y(*left injection*(e)))), *restriction additivity proof*), *restriction homogeneity proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L153) · `OAI.TriangleFace198.oldRestriction`

## *set of perfect matchings*

*Setting C.*

By definition, elements of *set of perfect matchings*(G) are members of (the set of finite sets M of elements of E such that M is a *perfect matching* of G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L33) · `OAI.MatchingEntropyBounds.LooplessGraph.Matching`

## *triangle vertices*

Let V be a type. Assume that equality on V is decidable. Let v be an element of V.

By definition, *triangle vertices*(v) = *image*(*triangle corner*(v), *full set*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L117) · `OAI.MatchingEntropyBounds.Refined.triangleVertices`

## *faces containing*

Let A be a type that is an *additive commutative group*. Assume that *module*(ℝ, A). Let P ⊆ A. Let x be an element of A.

By definition, *faces containing*(P, x) = {F ⊆ A : F is *convex* over (the type ℝ) and F is an *extreme subset* of P over (the type ℝ) and x ∈ F}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L128) · `OAI.CanonicalFace198.facesThrough`

## *perfect matching*

*Setting C.* Let M be a finite set of elements of E.

By definition, M is a *perfect matching* of G if and only if the following holds.

Let v be an element of V.

Then (the property e ↦ e ∈ M and e is *incident* to v in G) is *satisfied by exactly one element*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L30) · `OAI.MatchingEntropyBounds.LooplessGraph.IsPerfectMatching`

## *cut*

*Setting A.* Let S be a finite set of elements of V.

By definition, *cut*(G, S) = {x ∈ *full set* : x *crosses* S in G}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L66) · `OAI.MatchingEntropyBounds.LooplessGraph.cut`

## *indicator vector*

*Setting D.* Let M be an element of *set of perfect matchings*(G). Let e be an element of E.

By definition, *indicator vector*(G, M, e) = (1 if e ∈ (M : (Finset E)), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L38) · `OAI.MatchingEntropyBounds.LooplessGraph.indicator`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L15) · `OAI.MatchingEntropyBounds.LooplessGraph.left` · field of `OAI.MatchingEntropyBounds.LooplessGraph`

## *mk*

*mk* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L14) · `OAI.MatchingEntropyBounds.LooplessGraph.mk` · constructor of `OAI.MatchingEntropyBounds.LooplessGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L16) · `OAI.MatchingEntropyBounds.LooplessGraph.right` · field of `OAI.MatchingEntropyBounds.LooplessGraph`

## *reattached endpoint*

Let V be a type. Assume that equality on V is decidable. Let v be an element of V. Let i ∈ {0, …, 2}. Let w be an element of V.

By definition, *reattached endpoint*(v, i, w) = (*triangle corner*(v, i) if w = v, and *left injection*(w) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L94) · `OAI.MatchingEntropyBounds.Refined.reattach`

## *triangle corner*

Let V be a type. Let v be an element of V. Let i ∈ {0, …, 2}.

By definition, *triangle corner*(v, i) = *vector starting with*(*left injection*(v), *vector starting with*(*right injection*(0), *vector starting with*(*right injection*(1), *empty vector*)), i).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L90) · `OAI.MatchingEntropyBounds.Refined.triangleTip`

## *crosses*

*Setting C.* Let S be a finite set of elements of V. Let e be an element of E.

By definition, e *crosses* S in G if and only if the following holds.

Exactly one of the following holds:
- *first endpoint*(G, e) ∈ S.
- *second endpoint*(G, e) ∈ S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TriangleFace.lean#L59) · `OAI.MatchingEntropyBounds.LooplessGraph.Crosses`

## Labels without a checked definition

- *triangle expansion* `OAI.MatchingEntropyBounds.Refined.triangleExpansion`: no reading yet (ValueError: + on Fin is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *additive commutative group* | `AddCommGroup` |
| *additive map* | `AddHom.mk` |
| *chosen witness* | `Classical.choose` |
| *combined function* | `Sum.elim` |
| *convex* | `Convex` |
| *convex hull* | `convexHull` |
| *crosses* | `OAI.MatchingEntropyBounds.LooplessGraph.Crosses` |
| *cut* | `OAI.MatchingEntropyBounds.LooplessGraph.cut` |
| *cut mass* | `OAI.MatchingEntropyBounds.LooplessGraph.cutMass` |
| *edge with local label* | `OAI.TriangleFace198.localEdge` |
| *empty vector* | `Matrix.vecEmpty` |
| *extreme subset* | `IsExtreme` |
| *faces containing* | `OAI.CanonicalFace198.facesThrough` |
| *finite* | `Fintype` |
| *first endpoint* | `OAI.MatchingEntropyBounds.LooplessGraph.left` |
| *full set* | `Finset.univ` |
| *image* | `Finset.image` |
| *incident* | `OAI.MatchingEntropyBounds.LooplessGraph.Incident` |
| *indicator vector* | `OAI.MatchingEntropyBounds.LooplessGraph.indicator` |
| *intersection* | `Set.sInter` |
| *left injection* | `Sum.inl` |
| *linear map given by* | `LinearMap.mk` |
| *local extension* | `OAI.TriangleFace198.localExtension` |
| *local extension additivity proof* | `OAI.TriangleFace198.localExtension._proof_1` |
| *local extension homogeneity proof* | `OAI.TriangleFace198.localExtension._proof_2` |
| *local labelling* | `OAI.TriangleFace198.LocalLabels` |
| *loopless multigraph* | `OAI.MatchingEntropyBounds.LooplessGraph` |
| *minimal face* | `OAI.CanonicalFace198.minFace` |
| *mk* | `OAI.MatchingEntropyBounds.LooplessGraph.mk` |
| *module* | `Module` |
| *perfect matching* | `OAI.MatchingEntropyBounds.LooplessGraph.IsPerfectMatching` |
| *perfect matching polytope* | `OAI.MatchingEntropyBounds.LooplessGraph.polytope` |
| *range* | `Set.range` |
| *reattached endpoint* | `OAI.MatchingEntropyBounds.Refined.reattach` |
| *restriction additivity proof* | `OAI.TriangleFace198.oldRestriction._proof_1` |
| *restriction homogeneity proof* | `OAI.TriangleFace198.oldRestriction._proof_2` |
| *restriction to old edges* | `OAI.TriangleFace198.oldRestriction` |
| *right injection* | `Sum.inr` |
| *satisfied by exactly one element* | `ExistsUnique` |
| *second endpoint* | `OAI.MatchingEntropyBounds.LooplessGraph.right` |
| *set of perfect matchings* | `OAI.MatchingEntropyBounds.LooplessGraph.Matching` |
| *triangle corner* | `OAI.MatchingEntropyBounds.Refined.triangleTip` |
| *triangle vertices* | `OAI.MatchingEntropyBounds.Refined.triangleVertices` |
| *vector starting with* | `Matrix.vecCons` |
