# Glossary · Hardness of coloring three-colorable graphs (result 106)

Definitions of the labels in [the IndependentSets readings](../IndependentSets.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *independent-set reduction*

Let δ ∈ ℝ. Let reduce be a function from lists of Booleans to *nonempty finite simple graph*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *adjacency-matrix encoding*, reduce).

Suppose that *stack alphabet*(the *underlying machine* of (the *computation data* of computation), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of computation)).

Let outputBound be a *polynomial* over ℕ.

Suppose that *length*(*adjacency-matrix encoding*(reduce(b))) ≤ (the value of outputBound at *length*(b)) for every list b of Booleans. Suppose that for every *three-CNF formula* φ, if φ is *satisfiable*, then reduce(*formula encoding*(φ)) is *three-colorable*. Suppose that for every *three-CNF formula* φ, if φ is not *satisfiable*, then *independence number*(reduce(*formula encoding*(φ))) < δ · (the *number of vertices* of reduce(*formula encoding*(φ))).

Together, these make the element of *independent-set reduction*(δ) whose *reduction map* is reduce, whose *polynomial-time computation* is computation and whose *output length bound* is outputBound.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L64) · `OAI.LargeIndependentSets.RealGraphReduction`

## *three-CNF formula*

Let clauses be a list of lists of *literals*.

Suppose that *length*(C) ≤ 3 for every C ∈ clauses.

Together, these make the *three-CNF formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L12) · `OAI.LargeIndependentSets.Formula`

## *satisfiable*

Let φ be a *three-CNF formula*.

By definition, φ is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on φ, with the following property.

Let C ∈ *clauses*(φ).

Then there is l ∈ C such that assignment(*variable index*(l)) = *polarity*(l).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L16) · `OAI.LargeIndependentSets.Formula.Satisfiable`

## *nonempty finite simple graph*

Let vertices ∈ ℕ.

Suppose that 0 < vertices.

Let adj be a function from {0, …, vertices − 1} and {0, …, vertices − 1} to Bool.

Suppose that for all elements of {0, …, vertices − 1} u and v, adj(u, v) = adj(v, u). Suppose that adj(u, u) = *false* for every u ∈ {0, …, vertices − 1}.

Together, these make the *nonempty finite simple graph* whose *number of vertices* is vertices and whose *adjacency* is adj.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L35) · `OAI.LargeIndependentSets.Graph`

## *three-colorable*

Let G be a *nonempty finite simple graph*.

By definition, G is *three-colorable* if and only if the following holds.

There is a function color from {0, …, (the *number of vertices* of G) − 1} to {0, …, 2}, depending only on G, with the following property.

Let u and v be elements of {0, …, (the *number of vertices* of G) − 1}.

Suppose that *adjacency*(G, u, v) = *true*.

Then color(u) ≠ color(v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L52) · `OAI.LargeIndependentSets.Graph.ThreeColorable`

## *independence number*

Let G be a *nonempty finite simple graph*.

By definition, *independence number*(G) = (the maximum of #x over all x ∈ {y ∈ *power set*(*full set*) : y is *independent* in G}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L49) · `OAI.LargeIndependentSets.Graph.independenceNumber`

## *number of vertices*

*number of vertices* is a field of *nonempty finite simple graph*: the entry of *nonempty finite simple graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L37) · `OAI.LargeIndependentSets.Graph.vertices` · field of `OAI.LargeIndependentSets.Graph`

## *polynomial-time computation*

*polynomial-time computation* is a field of *independent-set reduction*: the entry of *independent-set reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L67) · `OAI.LargeIndependentSets.RealGraphReduction.computation` · field of `OAI.LargeIndependentSets.RealGraphReduction`

## *real graph reduction mk*

*real graph reduction mk* is the constructor of *independent-set reduction*: the entry of *independent-set reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L65) · `OAI.LargeIndependentSets.RealGraphReduction.mk` · constructor of `OAI.LargeIndependentSets.RealGraphReduction`

## *output length bound*

*output length bound* is a field of *independent-set reduction*: the entry of *independent-set reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L69) · `OAI.LargeIndependentSets.RealGraphReduction.outputBound` · field of `OAI.LargeIndependentSets.RealGraphReduction`

## *reduction map*

*reduction map* is a field of *independent-set reduction*: the entry of *independent-set reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L66) · `OAI.LargeIndependentSets.RealGraphReduction.reduce` · field of `OAI.LargeIndependentSets.RealGraphReduction`

## *formula encoding*

Let φ be a *three-CNF formula*.

By definition, *formula encoding*(φ) = *framed binary code*(*length*(*clauses*(φ))) ++ *concatenated images*(*clause encoding*, *clauses*(φ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L32) · `OAI.LargeIndependentSets.formulaBits`

## *adjacency-matrix encoding*

Let G be a *nonempty finite simple graph*. Let F = *index list*(the *number of vertices* of G).

By definition, *adjacency-matrix encoding*(G) = *framed binary code*(the *number of vertices* of G) ++ *concatenated images*((u ↦ the list of *adjacency*(G, u, x) for the entries x of F), F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L56) · `OAI.LargeIndependentSets.graphBits`

## *clauses*

*clauses* is a field of *three-CNF formula*: the entry of *three-CNF formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L13) · `OAI.LargeIndependentSets.Formula.clauses` · field of `OAI.LargeIndependentSets.Formula`

## *formula mk*

*formula mk* is the constructor of *three-CNF formula*: the entry of *three-CNF formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L12) · `OAI.LargeIndependentSets.Formula.mk` · constructor of `OAI.LargeIndependentSets.Formula`

## *independent*

Let G be a *nonempty finite simple graph*. Let S be a finite set of elements of {0, …, (the *number of vertices* of G) − 1}.

By definition, S is *independent* in G if and only if the following holds.

Let u ∈ S. Let v ∈ S.

Suppose that u ≠ v.

Then *adjacency*(G, u, v) = *false*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L43) · `OAI.LargeIndependentSets.Graph.Independent`

## *adjacency*

*adjacency* is a field of *nonempty finite simple graph*: the entry of *nonempty finite simple graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L39) · `OAI.LargeIndependentSets.Graph.adj` · field of `OAI.LargeIndependentSets.Graph`

## *graph mk*

*graph mk* is the constructor of *nonempty finite simple graph*: the entry of *nonempty finite simple graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L36) · `OAI.LargeIndependentSets.Graph.mk` · constructor of `OAI.LargeIndependentSets.Graph`

## *literal*

Let v ∈ ℕ. Let b be a Boolean.

Together, these make the *literal* whose *variable index* is v and whose *polarity* is b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L7) · `OAI.LargeIndependentSets.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L8) · `OAI.LargeIndependentSets.Literal.name` · field of `OAI.LargeIndependentSets.Literal`

## *polarity*

*polarity* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L9) · `OAI.LargeIndependentSets.Literal.positive` · field of `OAI.LargeIndependentSets.Literal`

## *clause encoding*

Let C be a list of *literals*.

By definition, *clause encoding*(C) = *framed binary code*(*length*(C)) ++ *concatenated images*(*literal encoding*, C).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L29) · `OAI.LargeIndependentSets.clauseBits`

## *framed binary code*

Let n ∈ ℕ.

By definition, *framed binary code*(n) = *framed bits*(the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L25) · `OAI.LargeIndependentSets.nameBits`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L7) · `OAI.LargeIndependentSets.Literal.mk` · constructor of `OAI.LargeIndependentSets.Literal`

## *framed bits*

All of the following hold:
- *framed bits*([]) = [*false*].
- Let b be a Boolean. Let bs be a list of Booleans. Then *framed bits*(*list with head*(b, bs)) = *list with head*(*true*, *list with head*(b, *framed bits*(bs))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L20) · `OAI.LargeIndependentSets.frame`

## *literal encoding*

Let l be a *literal*.

By definition, *literal encoding*(l) = *list with head*(*polarity*(l), *framed binary code*(*variable index*(l))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/IndependentSets.lean#L27) · `OAI.LargeIndependentSets.literalBits`

## Labels

| Label | Lean constant |
|---|---|
| *adjacency* | `OAI.LargeIndependentSets.Graph.adj` |
| *adjacency-matrix encoding* | `OAI.LargeIndependentSets.graphBits` |
| *binary digits* | `Nat.bits` |
| *clause encoding* | `OAI.LargeIndependentSets.clauseBits` |
| *clauses* | `OAI.LargeIndependentSets.Formula.clauses` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *formula encoding* | `OAI.LargeIndependentSets.formulaBits` |
| *formula mk* | `OAI.LargeIndependentSets.Formula.mk` |
| *framed binary code* | `OAI.LargeIndependentSets.nameBits` |
| *framed bits* | `OAI.LargeIndependentSets.frame` |
| *full set* | `Finset.univ` |
| *graph mk* | `OAI.LargeIndependentSets.Graph.mk` |
| *identity* | `id` |
| *independence number* | `OAI.LargeIndependentSets.Graph.independenceNumber` |
| *independent* | `OAI.LargeIndependentSets.Graph.Independent` |
| *independent-set reduction* | `OAI.LargeIndependentSets.RealGraphReduction` |
| *index list* | `List.finRange` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.LargeIndependentSets.Literal` |
| *literal encoding* | `OAI.LargeIndependentSets.literalBits` |
| *literal mk* | `OAI.LargeIndependentSets.Literal.mk` |
| *nonempty finite simple graph* | `OAI.LargeIndependentSets.Graph` |
| *number of vertices* | `OAI.LargeIndependentSets.Graph.vertices` |
| *output length bound* | `OAI.LargeIndependentSets.RealGraphReduction.outputBound` |
| *polarity* | `OAI.LargeIndependentSets.Literal.positive` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time computation* | `OAI.LargeIndependentSets.RealGraphReduction.computation` |
| *power set* | `Finset.powerset` |
| *real graph reduction mk* | `OAI.LargeIndependentSets.RealGraphReduction.mk` |
| *reduction map* | `OAI.LargeIndependentSets.RealGraphReduction.reduce` |
| *satisfiable* | `OAI.LargeIndependentSets.Formula.Satisfiable` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *three-CNF formula* | `OAI.LargeIndependentSets.Formula` |
| *three-colorable* | `OAI.LargeIndependentSets.Graph.ThreeColorable` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *variable index* | `OAI.LargeIndependentSets.Literal.name` |
