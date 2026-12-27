# Glossary · Approximate counting and entropy of perfect matchings (result 113)

Definitions of the labels in [the SingletonLoopMatching readings](../SingletonLoopMatching.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *polynomial-time coarse approximate counting with singleton loops*

By definition, *polynomial-time coarse approximate counting with singleton loops* holds if and only if the following holds.

There are a function A from *multigraph instance with loops* to ℕ × ℕ and an element M of *polynomial-time Turing computation*(*loop input encoding*, *output encoding*, A) with the following properties:
- *stack alphabet*(the *underlying machine* of (the *computation data* of M), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of M)).
- There is a *polynomial* P over ℕ, depending only on A and M, with the following property. Let G be a *multigraph instance with loops*. Then *length*(*output encoding*(A(G))) ≤ (the value of P at *length*(*loop input encoding*(G))).
- Let G be a *multigraph instance with loops*. All of the following hold:
  - 0 < (the second component of A(G)).
  - (the first component of A(G)) ≤ (the second component of A(G)) · *weighted count with singleton loops*(G).
  - (the second component of A(G)) · *weighted count with singleton loops*(G) ≤ 2<sup>18 · *vertex count with loops*(G)</sup> · (the first component of A(G)).
  - (the first component of A(G)) = 0 if and only if *weighted count with singleton loops*(G) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L111) · `OAI.LoopMatching.FullEndpoint`

## *multigraph instance with loops*

Let ordinary be a *multigraph instance*. Let loops be a list of *loop records*.

Suppose that *vertex*(e) < the *vertex count* of ordinary for every e ∈ loops. Suppose that (the list of *vertex*(x) for the entries x of loops) is *duplicate-free*.

Together, these make the *multigraph instance with loops* whose *ordinary part* is ordinary and whose *loops* are loops.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L64) · `OAI.LoopMatching.Input`

## *vertex count with loops*

Let G be a *multigraph instance with loops*.

By definition, *vertex count with loops*(G) = the *vertex count* of *ordinary part*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L70) · `OAI.LoopMatching.Input.n`

## *weighted count with singleton loops*

Let G be a *multigraph instance with loops*.

By definition, *weighted count with singleton loops*(G) = (the sum of *weight*(G, M) over all elements M of *set of partial matchings*(*vertex count with loops*(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L97) · `OAI.LoopMatching.count`

## *loop input encoding*

Let G be a *multigraph instance with loops*.

By definition, *loop input encoding*(G) = (*binary input encoding*(*ordinary part*(G)) ++ *self-delimiting numeral*(*length*(*loops*(G)))) ++ *concatenated images*(*loop record encoding*, *loops*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L103) · `OAI.LoopMatching.encodeInput`

## *output encoding*

Let a be a pair in ℕ × ℕ.

By definition, *output encoding*(a) = *self-delimiting numeral*((the first component of a)) ++ *self-delimiting numeral*((the second component of a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L107) · `OAI.LoopMatching.encodeOutput`

## *multigraph instance*

Let n ∈ ℕ. Let records be a list of *edge records*.

Suppose that for every e ∈ records, *left endpoint*(e) < *right endpoint*(e) < n. Suppose that (the list of (*left endpoint*(e), *right endpoint*(e)) for the entries e of records) is *duplicate-free*.

Together, these make the *multigraph instance* whose *vertex count* is n and whose *records* are records.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L32) · `OAI.BinaryMatching.Input`

## *vertex count*

*vertex count* is a field of *multigraph instance*: the entry of *multigraph instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L33) · `OAI.BinaryMatching.Input.n` · field of `OAI.BinaryMatching.Input`

## *binary input encoding*

Let G be a *multigraph instance*.

By definition, *binary input encoding*(G) = (*self-delimiting numeral*(the *vertex count* of G) ++ *self-delimiting numeral*(*length*(*records*(G)))) ++ *concatenated images*(*record encoding*, *records*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L50) · `OAI.BinaryMatching.encodeInput`

## *self-delimiting numeral*

Let n ∈ ℕ.

By definition, *self-delimiting numeral*(n) = *constant list*(*length*(the *binary digits* of n), *false*) ++ *list with head*(*true*, the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L44) · `OAI.BinaryMatching.encodeNat`

## *loops*

*loops* is a field of *multigraph instance with loops*: the entry of *multigraph instance with loops* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L66) · `OAI.LoopMatching.Input.loops` · field of `OAI.LoopMatching.Input`

## *loop matching input mk*

*loop matching input mk* is the constructor of *multigraph instance with loops*: the entry of *multigraph instance with loops* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L64) · `OAI.LoopMatching.Input.mk` · constructor of `OAI.LoopMatching.Input`

## *ordinary part*

*ordinary part* is a field of *multigraph instance with loops*: the entry of *multigraph instance with loops* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L65) · `OAI.LoopMatching.Input.ordinary` · field of `OAI.LoopMatching.Input`

## *loop record*

Let vertex and multiplicity be natural numbers.

Together, these make the *loop record* whose *vertex* is vertex and whose *multiplicity of loop* is multiplicity.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L59) · `OAI.LoopMatching.LoopRecord`

## *vertex*

*vertex* is a field of *loop record*: the entry of *loop record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L60) · `OAI.LoopMatching.LoopRecord.vertex` · field of `OAI.LoopMatching.LoopRecord`

## *set of partial matchings*

Let n ∈ ℕ.

By definition, elements of *set of partial matchings*(n) are members of (the set of finite sets M of elements of *vertex pair*(n) such that M is a *partial matching* on n vertices).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L82) · `OAI.LoopMatching.PartialMatching`

## *loop record encoding*

Let r be a *loop record*.

By definition, *loop record encoding*(r) = *self-delimiting numeral*(*vertex*(r)) ++ *self-delimiting numeral*(*multiplicity of loop*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L100) · `OAI.LoopMatching.encodeLoopRecord`

## *weight*

Let G be a *multigraph instance with loops*. Let M be an element of *set of partial matchings*(*vertex count with loops*(G)).

By definition, *weight*(G, M) = (the product of *edge multiplicity*(*ordinary part*(G), e) over all e ∈ M) · (the product of *loop multiplicity at vertex*(G, v) over all v ∈ *unmatched vertices*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L93) · `OAI.LoopMatching.weight`

## *binary matching input mk*

*binary matching input mk* is the constructor of *multigraph instance*: the entry of *multigraph instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L32) · `OAI.BinaryMatching.Input.mk` · constructor of `OAI.BinaryMatching.Input`

## *records*

*records* is a field of *multigraph instance*: the entry of *multigraph instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L34) · `OAI.BinaryMatching.Input.records` · field of `OAI.BinaryMatching.Input`

## *vertex pair*

Let n ∈ ℕ.

By definition, elements of *vertex pair*(n) are members of (the set of pairs ij in {0, …, n − 1} × {0, …, n − 1} such that (the first component of ij) < (the second component of ij)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L20) · `OAI.BinaryMatching.Pair`

## *edge record*

Let left, right and multiplicity be natural numbers.

Together, these make the *edge record* whose *left endpoint* is left, whose *right endpoint* is right and whose *multiplicity* is multiplicity.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L26) · `OAI.BinaryMatching.Record`

## *left endpoint*

*left endpoint* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L27) · `OAI.BinaryMatching.Record.left` · field of `OAI.BinaryMatching.Record`

## *right endpoint*

*right endpoint* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L28) · `OAI.BinaryMatching.Record.right` · field of `OAI.BinaryMatching.Record`

## *record encoding*

Let r be an *edge record*.

By definition, *record encoding*(r) = (*self-delimiting numeral*(*left endpoint*(r)) ++ *self-delimiting numeral*(*right endpoint*(r))) ++ *self-delimiting numeral*(*multiplicity*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L47) · `OAI.BinaryMatching.encodeRecord`

## *edge multiplicity*

Let G be a *multigraph instance*. Let e be an element of *vertex pair*(the *vertex count* of G).

Then *edge multiplicity*(G, e) = (0 if *first entry satisfying*((r ↦ (*true* if *left endpoint*(r) = (↑(the first component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise) ∧ (*true* if *right endpoint*(r) = (↑(the second component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise)), *records*(G)) = *none*, and *multiplicity*(r) if *first entry satisfying*((r ↦ (*true* if *left endpoint*(r) = (↑(the first component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise) ∧ (*true* if *right endpoint*(r) = (↑(the second component of (↑e : ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}))) : ℕ), and *false* otherwise)), *records*(G)) = *some*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L38) · `OAI.BinaryMatching.multiplicity`

## *partial matching*

Let n ∈ ℕ. Let M be a finite set of elements of *vertex pair*(n).

By definition, M is a *partial matching* on n vertices if and only if the following holds.

Let v ∈ {0, …, n − 1}. Let e ∈ M. Let f ∈ M.

Suppose that e is *incident* to v in *complete graph*(n). Suppose that f is *incident* to v in *complete graph*(n).

Then e = f.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L77) · `OAI.LoopMatching.IsPartialMatching`

## *loop record mk*

*loop record mk* is the constructor of *loop record*: the entry of *loop record* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L59) · `OAI.LoopMatching.LoopRecord.mk` · constructor of `OAI.LoopMatching.LoopRecord`

## *multiplicity of loop*

*multiplicity of loop* is a field of *loop record*: the entry of *loop record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L61) · `OAI.LoopMatching.LoopRecord.multiplicity` · field of `OAI.LoopMatching.LoopRecord`

## *loop multiplicity at vertex*

Let G be a *multigraph instance with loops*. Let v ∈ {0, …, *vertex count with loops*(G) − 1}.

Then *loop multiplicity at vertex*(G, v) = (0 if *first entry satisfying*((r ↦ *equality test*(*vertex*(r), v)), *loops*(G)) = *none*, and *multiplicity of loop*(r) if *first entry satisfying*((r ↦ *equality test*(*vertex*(r), v)), *loops*(G)) = *some*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L72) · `OAI.LoopMatching.loopMultiplicity`

## *unmatched vertices*

Let n ∈ ℕ. Let M be an element of *set of partial matchings*(n).

By definition, *unmatched vertices*(M) = {v ∈ *full set* : for every e ∈ (M : (Finset *vertex pair*(n))), e is not *incident* to v in *complete graph*(n)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L88) · `OAI.LoopMatching.loopVertices`

## *record mk*

*record mk* is the constructor of *edge record*: the entry of *edge record* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L26) · `OAI.BinaryMatching.Record.mk` · constructor of `OAI.BinaryMatching.Record`

## *multiplicity*

*multiplicity* is a field of *edge record*: the entry of *edge record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L29) · `OAI.BinaryMatching.Record.multiplicity` · field of `OAI.BinaryMatching.Record`

## *complete graph*

Let n ∈ ℕ.

By definition, *complete graph*(n) = (the *loopless multigraph* whose *first endpoint* is (e ∈ *vertex pair*(n) ↦ the first component of (e : ({0, …, n − 1} × {0, …, n − 1}))) and whose *second endpoint* is (e ∈ *vertex pair*(n) ↦ the second component of (e : ({0, …, n − 1} × {0, …, n − 1})))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L21) · `OAI.BinaryMatching.completeGraph`

## *incident*

Let V and E be types in universes u_1 and u_2, respectively. Let G be an element of *loopless multigraph*(V, E). Let v be an element of V. Let e be an element of E.

By definition, e is *incident* to v in G if and only if the following holds.

*first endpoint*(G, e) = v or *second endpoint*(G, e) = v.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L14) · `OAI.MatchingEntropy.LooplessGraph.Incident`

## *loopless multigraph*

Let V and E be types in universes u_1 and u_2, respectively. Let left and right be functions from E to V.

Suppose that left(e) ≠ right(e) for every element e of E.

Together, these make the element of *loopless multigraph*(V, E) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L8) · `OAI.MatchingEntropy.LooplessGraph`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L9) · `OAI.MatchingEntropy.LooplessGraph.left` · field of `OAI.MatchingEntropy.LooplessGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L10) · `OAI.MatchingEntropy.LooplessGraph.right` · field of `OAI.MatchingEntropy.LooplessGraph`

## *loopless multigraph with endpoints*

*loopless multigraph with endpoints* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SingletonLoopMatching.lean#L8) · `OAI.MatchingEntropy.LooplessGraph.mk` · constructor of `OAI.MatchingEntropy.LooplessGraph`

## Labels

| Label | Lean constant |
|---|---|
| *binary digits* | `Nat.bits` |
| *binary input encoding* | `OAI.BinaryMatching.encodeInput` |
| *binary matching input mk* | `OAI.BinaryMatching.Input.mk` |
| *complete graph* | `OAI.BinaryMatching.completeGraph` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *constant list* | `List.replicate` |
| *duplicate-free* | `List.Nodup` |
| *edge multiplicity* | `OAI.BinaryMatching.multiplicity` |
| *edge record* | `OAI.BinaryMatching.Record` |
| *equality test* | `BEq.beq` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *first endpoint* | `OAI.MatchingEntropy.LooplessGraph.left` |
| *first entry satisfying* | `List.find?` |
| *full set* | `Finset.univ` |
| *incident* | `OAI.MatchingEntropy.LooplessGraph.Incident` |
| *left endpoint* | `OAI.BinaryMatching.Record.left` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *loop input encoding* | `OAI.LoopMatching.encodeInput` |
| *loop matching input mk* | `OAI.LoopMatching.Input.mk` |
| *loop multiplicity at vertex* | `OAI.LoopMatching.loopMultiplicity` |
| *loop record* | `OAI.LoopMatching.LoopRecord` |
| *loop record encoding* | `OAI.LoopMatching.encodeLoopRecord` |
| *loop record mk* | `OAI.LoopMatching.LoopRecord.mk` |
| *loopless multigraph* | `OAI.MatchingEntropy.LooplessGraph` |
| *loopless multigraph with endpoints* | `OAI.MatchingEntropy.LooplessGraph.mk` |
| *loops* | `OAI.LoopMatching.Input.loops` |
| *multigraph instance* | `OAI.BinaryMatching.Input` |
| *multigraph instance with loops* | `OAI.LoopMatching.Input` |
| *multiplicity* | `OAI.BinaryMatching.Record.multiplicity` |
| *multiplicity of loop* | `OAI.LoopMatching.LoopRecord.multiplicity` |
| *none* | `Option.none` |
| *ordinary part* | `OAI.LoopMatching.Input.ordinary` |
| *output encoding* | `OAI.LoopMatching.encodeOutput` |
| *partial matching* | `OAI.LoopMatching.IsPartialMatching` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time coarse approximate counting with singleton loops* | `OAI.LoopMatching.FullEndpoint` |
| *record encoding* | `OAI.BinaryMatching.encodeRecord` |
| *record mk* | `OAI.BinaryMatching.Record.mk` |
| *records* | `OAI.BinaryMatching.Input.records` |
| *right endpoint* | `OAI.BinaryMatching.Record.right` |
| *second endpoint* | `OAI.MatchingEntropy.LooplessGraph.right` |
| *self-delimiting numeral* | `OAI.BinaryMatching.encodeNat` |
| *set of partial matchings* | `OAI.LoopMatching.PartialMatching` |
| *some* | `Option.some` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *unmatched vertices* | `OAI.LoopMatching.loopVertices` |
| *vertex* | `OAI.LoopMatching.LoopRecord.vertex` |
| *vertex count* | `OAI.BinaryMatching.Input.n` |
| *vertex count with loops* | `OAI.LoopMatching.Input.n` |
| *vertex pair* | `OAI.BinaryMatching.Pair` |
| *weight* | `OAI.LoopMatching.weight` |
| *weighted count with singleton loops* | `OAI.LoopMatching.count` |
