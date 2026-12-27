# Glossary · Strongly polynomial-time linear programming (result 380)

Definitions of the labels in [the Hirsch readings](../Hirsch.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let Space be a type that is a *normed additive commutative group*. Assume that *normed space*(ℝ, Space).

### Setting B

Let Space be a type that is an *additive commutative group*. Assume that *module*(ℝ, Space).

## *chosen objective*

*chosen objective* is a field of *polytope with objective*: the entry of *polytope with objective* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L106) · `OAI.Geometry.Hirsch.Example.obj` · field of `OAI.Geometry.Hirsch.Example`

## *dimension*

Let poly be a *rational polytope*.

By definition, *dimension*(poly) = *affine dimension*(*point set*(poly)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L82) · `OAI.Geometry.Hirsch.Polytope.dimension`

## *maximizing vertex*

*maximizing vertex* is a field of *linear objective*: the entry of *linear objective* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L89) · `OAI.Geometry.Hirsch.Polytope.Objective.high` · field of `OAI.Geometry.Hirsch.Polytope.Objective`

## *minimizing vertex*

*minimizing vertex* is a field of *linear objective*: the entry of *linear objective* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L88) · `OAI.Geometry.Hirsch.Polytope.Objective.low` · field of `OAI.Geometry.Hirsch.Polytope.Objective`

## *number of facets*

Let poly be a *rational polytope*.

By definition, *number of facets*(poly) = *element count*(*facet set*(*point set*(poly))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L83) · `OAI.Geometry.Hirsch.Polytope.facetCount`

## *point set*

Let poly be a *rational polytope*.

By definition, *point set*(poly) = *solution set*(*defining system*(poly)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L80) · `OAI.Geometry.Hirsch.Polytope.body`

## *polytope vertex set*

Let poly be a *rational polytope*.

By definition, elements of *polytope vertex set*(poly) are elements of *vertex set*(*point set*(poly)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L81) · `OAI.Geometry.Hirsch.Polytope.V`

## *polytope with objective*

Let poly be a *rational polytope*. Let obj be an element of *linear objective*(poly).

Together, these make the *polytope with objective* whose *underlying polytope* is poly and whose *chosen objective* is obj.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L104) · `OAI.Geometry.Hirsch.Example`

## *rational polytope*

*Setting A.* Assume that *finite-dimensional*(ℝ, Space). Let Coord be a type. Let basis be an element of *basis*(Coord, ℝ, Space). Let Row be a type that is *finite*. Let sys be an element of *inequality system*(Space, Row).

Suppose that for every element row of Row, for every element coord of Coord, there is value ∈ ℚ such that *constraint functional*(sys, row)(basis(coord)) = *real value*(value). Suppose that for every element row of Row, there is value ∈ ℚ such that *constant term*(sys, row) = *real value*(value). Suppose that *solution set*(sys) *is compact*. Suppose that *solution set*(sys) is *nonempty*.

Together, these make the *rational polytope* whose *ambient space* is Space, whose *coordinate index type* is Coord, whose *coordinate basis* is basis, whose *inequality index type* is Row and whose *defining system* is sys.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L59) · `OAI.Geometry.Hirsch.Polytope`

## *relative gap*

Let poly be a *rational polytope*. Let obj be an element of *linear objective*(poly). Let L = *objective functional*(obj). Let first and last be elements of *polytope vertex set*(poly).

By definition, *relative gap*(obj, first, last) = |L(first) − L(last)| / (L(*maximizing vertex*(obj)) − L(*minimizing vertex*(obj))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L93) · `OAI.Geometry.Hirsch.Polytope.Objective.gap`

## *simple*

*Setting B.* Let body ⊆ Space.

By definition, body is *simple* if and only if the following holds.

Let point ∈ *extreme point set*(ℝ, body).

Then *element count*((the set of face ∈ *facet set*(body) such that point ∈ face)) = *affine dimension*(body).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L28) · `OAI.Geometry.Hirsch.Simple`

## *step distance*

Let poly be a *rational polytope*. Let k ∈ ℕ.

By definition, *step distance*(poly, k) = *graph distance*(*step graph*(*point set*(poly), k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L84) · `OAI.Geometry.Hirsch.Polytope.dist`

## *step graph*

*Setting A.* Let body ⊆ Space. Let k ∈ ℕ.

By definition, *step graph*(body, k) = *simple graph with adjacency*((first ∈ *vertex set*(body) ↦ the property last ∈ *vertex set*(body) ↦ first ≠ last and there is face ⊆ Space such that face is a *face* of body and *affine dimension*(face) ≤ k and (first : Space) ∈ face and (last : Space) ∈ face), *proof 1*(body, k), *proof 2*(body, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L51) · `OAI.Geometry.Hirsch.graph`

## *subpolynomial*

Let seq be a sequence of natural numbers.

By definition, seq is *subpolynomial* if and only if the following holds.

Let eps ∈ ℝ.

Suppose that 0 < eps.

Then for all sufficiently large n ∈ ℕ, in ℝ, seq(n) ≤ n<sup>eps</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L98) · `OAI.Geometry.Hirsch.Subpolynomial`

## *superpolynomial*

Let seq be a sequence of natural numbers.

By definition, seq is *superpolynomial* if and only if the following holds.

Let exponent ∈ ℝ.

Then for all sufficiently large n ∈ ℕ, in ℝ, n<sup>exponent</sup> ≤ seq(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L101) · `OAI.Geometry.Hirsch.Superpolynomial`

## *underlying polytope*

*underlying polytope* is a field of *polytope with objective*: the entry of *polytope with objective* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L105) · `OAI.Geometry.Hirsch.Example.poly` · field of `OAI.Geometry.Hirsch.Example`

## *example mk*

*example mk* is the constructor of *polytope with objective*: the entry of *polytope with objective* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L104) · `OAI.Geometry.Hirsch.Example.mk` · constructor of `OAI.Geometry.Hirsch.Example`

## *face*

*Setting B.* Let body and face be subsets of Space.

By definition, face is a *face* of body if and only if the following holds.

face is *convex* over (the type ℝ) and is an *extreme subset* of body over (the type ℝ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L19) · `OAI.Geometry.Hirsch.IsFace`

## *coordinate index type*

*coordinate index type* is a field of *rational polytope*: the entry of *rational polytope* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L64) · `OAI.Geometry.Hirsch.Polytope.Coord` · field of `OAI.Geometry.Hirsch.Polytope`

## *linear objective*

Let poly be a *rational polytope*. Let lin be an element of *linear map*(*identity ring homomorphism*(ℝ), *ambient space*(poly), ℝ). Let low and high be elements of *polytope vertex set*(poly).

Suppose that for every point ∈ *point set*(poly), lin(low) ≤ lin(point) ≤ lin(high). Suppose that lin(low) < lin(high).

Together, these make the element of *linear objective*(poly) whose *objective functional* is lin, whose *minimizing vertex* is low and whose *maximizing vertex* is high.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L86) · `OAI.Geometry.Hirsch.Polytope.Objective`

## *objective functional*

*objective functional* is a field of *linear objective*: the entry of *linear objective* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L87) · `OAI.Geometry.Hirsch.Polytope.Objective.lin` · field of `OAI.Geometry.Hirsch.Polytope.Objective`

## *inequality index type*

*inequality index type* is a field of *rational polytope*: the entry of *rational polytope* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L66) · `OAI.Geometry.Hirsch.Polytope.Row` · field of `OAI.Geometry.Hirsch.Polytope`

## *ambient space*

*ambient space* is a field of *rational polytope*: the entry of *rational polytope* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L60) · `OAI.Geometry.Hirsch.Polytope.Space` · field of `OAI.Geometry.Hirsch.Polytope`

## *coordinate basis*

*coordinate basis* is a field of *rational polytope*: the entry of *rational polytope* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L65) · `OAI.Geometry.Hirsch.Polytope.basis` · field of `OAI.Geometry.Hirsch.Polytope`

## *polytope mk*

*polytope mk* is the constructor of *rational polytope*: the entry of *rational polytope* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L59) · `OAI.Geometry.Hirsch.Polytope.mk` · constructor of `OAI.Geometry.Hirsch.Polytope`

## *defining system*

*defining system* is a field of *rational polytope*: the entry of *rational polytope* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L68) · `OAI.Geometry.Hirsch.Polytope.sys` · field of `OAI.Geometry.Hirsch.Polytope`

## *inequality system*

*Setting B.* Let Row be a type. Let normal be a function from Row to *linear map*(*identity ring homomorphism*(ℝ), Space, ℝ). Let rhs be a function from Row to ℝ.

Together, these make the element of *inequality system*(Space, Row) whose *constraint functional* is normal and whose *constant term* is rhs.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L31) · `OAI.Geometry.Hirsch.System`

## *solution set*

*Setting B.* Let Row be a type. Let sys be an element of *inequality system*(Space, Row).

By definition, *solution set*(sys) = (the set of elements point of Space such that *constant term*(sys, row) ≤ *constraint functional*(sys, row)(point) for every element row of Row).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L39) · `OAI.Geometry.Hirsch.System.body`

## *constraint functional*

*constraint functional* is a field of *inequality system*: the entry of *inequality system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L32) · `OAI.Geometry.Hirsch.System.normal` · field of `OAI.Geometry.Hirsch.System`

## *constant term*

*constant term* is a field of *inequality system*: the entry of *inequality system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L33) · `OAI.Geometry.Hirsch.System.rhs` · field of `OAI.Geometry.Hirsch.System`

## *vertex set*

*Setting A.* Let body ⊆ Space.

By definition, elements of *vertex set*(body) are members of *extreme point set*(ℝ, body).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L49) · `OAI.Geometry.Hirsch.Vertex`

## *affine dimension*

*Setting B.* Let face ⊆ Space.

By definition, *affine dimension*(face) = *vector space dimension*(ℝ, the type ↥*vector span*(ℝ, face)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L23) · `OAI.Geometry.Hirsch.dim`

## *facet set*

*Setting B.* Let body ⊆ Space.

By definition, *facet set*(body) = {face ⊆ Space : face is a *face* of body and face is *nonempty* and *affine dimension*(face) + 1 = *affine dimension*(body)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L25) · `OAI.Geometry.Hirsch.facets`

## *objective mk*

*objective mk* is the constructor of *linear objective*: the entry of *linear objective* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L86) · `OAI.Geometry.Hirsch.Polytope.Objective.mk` · constructor of `OAI.Geometry.Hirsch.Polytope.Objective`

## *system mk*

*system mk* is the constructor of *inequality system*: the entry of *inequality system* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L31) · `OAI.Geometry.Hirsch.System.mk` · constructor of `OAI.Geometry.Hirsch.System`

## Labels

| Label | Lean constant |
|---|---|
| *additive commutative group* | `AddCommGroup` |
| *affine dimension* | `OAI.Geometry.Hirsch.dim` |
| *ambient space* | `OAI.Geometry.Hirsch.Polytope.Space` |
| *basis* | `Module.Basis` |
| *chosen objective* | `OAI.Geometry.Hirsch.Example.obj` |
| *constant term* | `OAI.Geometry.Hirsch.System.rhs` |
| *constraint functional* | `OAI.Geometry.Hirsch.System.normal` |
| *convex* | `Convex` |
| *coordinate basis* | `OAI.Geometry.Hirsch.Polytope.basis` |
| *coordinate index type* | `OAI.Geometry.Hirsch.Polytope.Coord` |
| *defining system* | `OAI.Geometry.Hirsch.Polytope.sys` |
| *dimension* | `OAI.Geometry.Hirsch.Polytope.dimension` |
| *element count* | `Set.ncard` |
| *example mk* | `OAI.Geometry.Hirsch.Example.mk` |
| *extreme point set* | `Set.extremePoints` |
| *extreme subset* | `IsExtreme` |
| *face* | `OAI.Geometry.Hirsch.IsFace` |
| *facet set* | `OAI.Geometry.Hirsch.facets` |
| *finite* | `Finite` |
| *finite-dimensional* | `FiniteDimensional` |
| *graph distance* | `SimpleGraph.dist` |
| *identity ring homomorphism* | `RingHom.id` |
| *inequality index type* | `OAI.Geometry.Hirsch.Polytope.Row` |
| *inequality system* | `OAI.Geometry.Hirsch.System` |
| *is compact* | `IsCompact` |
| *linear map* | `LinearMap` |
| *linear objective* | `OAI.Geometry.Hirsch.Polytope.Objective` |
| *maximizing vertex* | `OAI.Geometry.Hirsch.Polytope.Objective.high` |
| *minimizing vertex* | `OAI.Geometry.Hirsch.Polytope.Objective.low` |
| *module* | `Module` |
| *nonempty* | `Set.Nonempty` |
| *normed additive commutative group* | `NormedAddCommGroup` |
| *normed space* | `NormedSpace` |
| *number of facets* | `OAI.Geometry.Hirsch.Polytope.facetCount` |
| *objective functional* | `OAI.Geometry.Hirsch.Polytope.Objective.lin` |
| *objective mk* | `OAI.Geometry.Hirsch.Polytope.Objective.mk` |
| *point set* | `OAI.Geometry.Hirsch.Polytope.body` |
| *polytope mk* | `OAI.Geometry.Hirsch.Polytope.mk` |
| *polytope vertex set* | `OAI.Geometry.Hirsch.Polytope.V` |
| *polytope with objective* | `OAI.Geometry.Hirsch.Example` |
| *proof 1* | `OAI.Geometry.Hirsch.graph._proof_1` |
| *proof 2* | `OAI.Geometry.Hirsch.graph._proof_2` |
| *rational polytope* | `OAI.Geometry.Hirsch.Polytope` |
| *real value* | `Rat.cast` |
| *relative gap* | `OAI.Geometry.Hirsch.Polytope.Objective.gap` |
| *simple* | `OAI.Geometry.Hirsch.Simple` |
| *simple graph with adjacency* | `SimpleGraph.mk` |
| *solution set* | `OAI.Geometry.Hirsch.System.body` |
| *step distance* | `OAI.Geometry.Hirsch.Polytope.dist` |
| *step graph* | `OAI.Geometry.Hirsch.graph` |
| *subpolynomial* | `OAI.Geometry.Hirsch.Subpolynomial` |
| *superpolynomial* | `OAI.Geometry.Hirsch.Superpolynomial` |
| *system mk* | `OAI.Geometry.Hirsch.System.mk` |
| *underlying polytope* | `OAI.Geometry.Hirsch.Example.poly` |
| *vector space dimension* | `Module.finrank` |
| *vector span* | `vectorSpan` |
| *vertex set* | `OAI.Geometry.Hirsch.Vertex` |
