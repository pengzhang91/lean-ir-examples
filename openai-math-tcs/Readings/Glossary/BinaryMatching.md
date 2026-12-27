# Glossary · Approximate counting and entropy of perfect matchings (result 113)

Definitions of the labels in [the BinaryMatching readings](../BinaryMatching.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V and E be types in universes u_1 and u_2, respectively. Let G be an element of *loopless multigraph*(V, E).

## *binary input encoding*

Let G be a *multigraph instance*.

By definition, *binary input encoding*(G) = (*self-delimiting numeral*(the *vertex count* of G) ++ *self-delimiting numeral*(*length*(*records*(G)))) ++ *concatenated images*(*record encoding*, *records*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L63) · `OAI.BinaryMatching.encodeInput`

## *multigraph instance*

Let n ∈ ℕ. Let records be a list of *edge records*.

Suppose that for every e ∈ records, *left endpoint*(e) < *right endpoint*(e) < n. Suppose that (the list of (*left endpoint*(e), *right endpoint*(e)) for the entries e of records) is *duplicate-free*.

Together, these make the *multigraph instance* whose *vertex count* is n and whose *records* are records.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L43) · `OAI.BinaryMatching.Input`

## *vertex count*

*vertex count* is a field of *multigraph instance*: the entry of *multigraph instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L44) · `OAI.BinaryMatching.Input.n` · field of `OAI.BinaryMatching.Input`

## *weighted perfect matching count*

Let G be a *multigraph instance*.

By definition, *weighted perfect matching count*(G) = (the sum of (the product of *edge multiplicity*(G, e) over all e ∈ M) over all elements M of *set of perfect matchings*(*complete graph*(the *vertex count* of G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L54) · `OAI.BinaryMatching.count`

## *input mk*

*input mk* is the constructor of *multigraph instance*: the entry of *multigraph instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L43) · `OAI.BinaryMatching.Input.mk` · constructor of `OAI.BinaryMatching.Input`

## *records*

*records* is a field of *multigraph instance*: the entry of *multigraph instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L45) · `OAI.BinaryMatching.Input.records` · field of `OAI.BinaryMatching.Input`

## *edge record*

Let left, right and multiplicity be natural numbers.

Together, these make the *edge record* whose *left endpoint* is left, whose *right endpoint* is right and whose *multiplicity* is multiplicity.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L37) · `OAI.BinaryMatching.Record`

## *left endpoint*

*left endpoint* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L38) · `OAI.BinaryMatching.Record.left` · field of `OAI.BinaryMatching.Record`

## *right endpoint*

*right endpoint* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L39) · `OAI.BinaryMatching.Record.right` · field of `OAI.BinaryMatching.Record`

## *complete graph*

Let n ∈ ℕ.

By definition, *complete graph*(n) = (the *loopless multigraph* whose *first endpoint* is (e ∈ *vertex pair*(n) ↦ the first component of (e : ({0, …, n − 1} × {0, …, n − 1}))) and whose *second endpoint* is (e ∈ *vertex pair*(n) ↦ the second component of (e : ({0, …, n − 1} × {0, …, n − 1})))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L32) · `OAI.BinaryMatching.completeGraph`

## *self-delimiting numeral*

Let n ∈ ℕ.

By definition, *self-delimiting numeral*(n) = *constant list*(*length*(the *binary digits* of n), *false*) ++ *list with head*(*true*, the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L57) · `OAI.BinaryMatching.encodeNat`

## *record encoding*

Let r be an *edge record*.

By definition, *record encoding*(r) = (*self-delimiting numeral*(*left endpoint*(r)) ++ *self-delimiting numeral*(*right endpoint*(r))) ++ *self-delimiting numeral*(*multiplicity*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L60) · `OAI.BinaryMatching.encodeRecord`

## *edge multiplicity*

Let G be a *multigraph instance*. Let e be an element of *vertex pair*(the *vertex count* of G).

Then *edge multiplicity*(G, e) = (0 if *first entry satisfying*((r ↦ (*true* if *left endpoint*(r) = (↑(the first component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise) ∧ (*true* if *right endpoint*(r) = (↑(the second component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise)), *records*(G)) = *none*, and *multiplicity*(r) if *first entry satisfying*((r ↦ (*true* if *left endpoint*(r) = (↑(the first component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise) ∧ (*true* if *right endpoint*(r) = (↑(the second component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise)), *records*(G)) = *some*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L49) · `OAI.BinaryMatching.multiplicity`

## *set of perfect matchings*

*Setting A.*

By definition, elements of *set of perfect matchings*(G) are members of (the set of finite sets M of elements of E such that M is a *perfect matching* of G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L21) · `OAI.MatchingEntropy.LooplessGraph.Matching`

## *vertex pair*

Let n ∈ ℕ.

By definition, elements of *vertex pair*(n) are members of (the set of pairs ij in {0, …, n − 1} × {0, …, n − 1} such that (the first component of ij) < (the second component of ij)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L31) · `OAI.BinaryMatching.Pair`

## *record mk*

*record mk* is the constructor of *edge record*: the entry of *edge record* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L37) · `OAI.BinaryMatching.Record.mk` · constructor of `OAI.BinaryMatching.Record`

## *multiplicity*

*multiplicity* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L40) · `OAI.BinaryMatching.Record.multiplicity` · field of `OAI.BinaryMatching.Record`

## *loopless multigraph*

Let V and E be types in universes u_1 and u_2, respectively. Let left and right be functions from E to V.

Suppose that left(e) ≠ right(e) for every element e of E.

Together, these make the element of *loopless multigraph*(V, E) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L9) · `OAI.MatchingEntropy.LooplessGraph`

## *perfect matching*

*Setting A.* Let M be a finite set of elements of E.

By definition, M is a *perfect matching* of G if and only if the following holds.

Let v be an element of V.

Then (the property e ↦ e ∈ M and e is *incident* to v in G) is *satisfied by exactly one element*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L19) · `OAI.MatchingEntropy.LooplessGraph.IsPerfectMatching`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L10) · `OAI.MatchingEntropy.LooplessGraph.left` · field of `OAI.MatchingEntropy.LooplessGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L11) · `OAI.MatchingEntropy.LooplessGraph.right` · field of `OAI.MatchingEntropy.LooplessGraph`

## *incident*

*Setting A.* Let v be an element of V. Let e be an element of E.

By definition, e is *incident* to v in G if and only if the following holds.

*first endpoint*(G, e) = v or *second endpoint*(G, e) = v.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L17) · `OAI.MatchingEntropy.LooplessGraph.Incident`

## *loopless multigraph with endpoints*

*loopless multigraph with endpoints* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L9) · `OAI.MatchingEntropy.LooplessGraph.mk` · constructor of `OAI.MatchingEntropy.LooplessGraph`

## Labels

| Label | Lean constant |
|---|---|
| *binary digits* | `Nat.bits` |
| *binary input encoding* | `OAI.BinaryMatching.encodeInput` |
| *complete graph* | `OAI.BinaryMatching.completeGraph` |
| *concatenated images* | `List.flatMap` |
| *constant list* | `List.replicate` |
| *duplicate-free* | `List.Nodup` |
| *edge multiplicity* | `OAI.BinaryMatching.multiplicity` |
| *edge record* | `OAI.BinaryMatching.Record` |
| *false* | `Bool.false` |
| *first endpoint* | `OAI.MatchingEntropy.LooplessGraph.left` |
| *first entry satisfying* | `List.find?` |
| *incident* | `OAI.MatchingEntropy.LooplessGraph.Incident` |
| *input mk* | `OAI.BinaryMatching.Input.mk` |
| *left endpoint* | `OAI.BinaryMatching.Record.left` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *loopless multigraph* | `OAI.MatchingEntropy.LooplessGraph` |
| *loopless multigraph with endpoints* | `OAI.MatchingEntropy.LooplessGraph.mk` |
| *multigraph instance* | `OAI.BinaryMatching.Input` |
| *multiplicity* | `OAI.BinaryMatching.Record.multiplicity` |
| *none* | `Option.none` |
| *perfect matching* | `OAI.MatchingEntropy.LooplessGraph.IsPerfectMatching` |
| *record encoding* | `OAI.BinaryMatching.encodeRecord` |
| *record mk* | `OAI.BinaryMatching.Record.mk` |
| *records* | `OAI.BinaryMatching.Input.records` |
| *right endpoint* | `OAI.BinaryMatching.Record.right` |
| *satisfied by exactly one element* | `ExistsUnique` |
| *second endpoint* | `OAI.MatchingEntropy.LooplessGraph.right` |
| *self-delimiting numeral* | `OAI.BinaryMatching.encodeNat` |
| *set of perfect matchings* | `OAI.MatchingEntropy.LooplessGraph.Matching` |
| *some* | `Option.some` |
| *true* | `Bool.true` |
| *vertex count* | `OAI.BinaryMatching.Input.n` |
| *vertex pair* | `OAI.BinaryMatching.Pair` |
| *weighted perfect matching count* | `OAI.BinaryMatching.count` |
