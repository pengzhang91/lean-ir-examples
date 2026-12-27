# Glossary · The computational complexity of Weisfeiler–Leman refinement (result 133)

Definitions of the labels in [the WLIdentification readings](../WLIdentification.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let M be a *Turing machine*. Let c be an element of *configuration*(M).

## *EXPTIME-complete*

Let S be a *binary language*.

By definition, S is *EXPTIME-complete* if and only if the following holds.

All of the following hold:
- S is *in EXPTIME*.
- Let L be a *binary language*. Suppose that L is *in EXPTIME*. Then L is *polynomial-time many-one reducible* to S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L137) · `OAI.WLIdentification.EXPTIMEComplete`

## *identification language*

By definition, *identification language* = (the set of *words* w such that there are a *graph* G and a *word* bits such that 0 < *order*(G) and (there is a list tail of Booleans such that bits = *list with head*(*true*, tail)) and 0 < *binary value*(bits) and w = *instance encoding*(G, bits) and the *Weisfeiler-Leman dimension* of G ≤ *binary value*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L67) · `OAI.WLIdentification.dimensionLanguage`

## *binary language*

By definition, *binary languages* are sets of *words*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L55) · `OAI.WLIdentification.BinaryLanguage`

## *graph*

Let order ∈ ℕ. Let edge be a function from {0, …, order − 1} and {0, …, order − 1} to Bool.

Suppose that for all elements of {0, …, order − 1} u and v, edge(u, v) = edge(v, u). Suppose that edge(u, u) = *false* for every u ∈ {0, …, order − 1}.

Together, these make the *graph* whose *order* is order and whose *adjacency matrix* is edge.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L7) · `OAI.WLIdentification.Graph`

## *order*

*order* is a field of *graph*: the entry of *graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L8) · `OAI.WLIdentification.Graph.order` · field of `OAI.WLIdentification.Graph`

## *in EXPTIME*

Let L be a *binary language*.

By definition, L is *in EXPTIME* if and only if the following holds.

There are a *Turing machine* M, C ∈ ℕ and d ∈ ℕ with the following property. M *decides* L within time (n ↦ 2<sup>C · (n + 1)<sup>d</sup></sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L126) · `OAI.WLIdentification.InEXPTIME`

## *polynomial-time many-one reducible*

Let L and S be *binary languages*.

By definition, L is *polynomial-time many-one reducible* to S if and only if the following holds.

There are a function f from *word* to *word*, a *Turing machine* M, C ∈ ℕ and d ∈ ℕ with the following properties:
- M *computes* f within time (n ↦ C · (n + 1)<sup>d</sup>).
- Let w be a *word*. Then w ∈ L if and only if f(w) ∈ S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L133) · `OAI.WLIdentification.PolytimeManyOne`

## *Weisfeiler-Leman dimension*

Let G be a *graph*.

By definition, the *Weisfeiler-Leman dimension* of G = the *infimum* of {k ∈ ℕ : 0 < k and *Weisfeiler-Leman refinement identifies* G in dimension k}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L50) · `OAI.WLIdentification.WLdim`

## *word*

By definition, *words* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L54) · `OAI.WLIdentification.Word`

## *binary value*

Let bits be a *word*.

By definition, *binary value*(bits) = *left fold*((z ↦ (b ↦ 2 · z + (1 if b = *true*, and 0 otherwise))), 0, bits).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L57) · `OAI.WLIdentification.binaryValue`

## *instance encoding*

Let G be a *graph*. Let bits be a *word*.

By definition, *instance encoding*(G, bits) = ((*constant list*(*order*(G), *true*) ++ [*false*]) ++ *matrix encoding*(G)) ++ bits.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L63) · `OAI.WLIdentification.inputWord`

## *computes*

Let M be a *Turing machine*. Let f be a function from *word* to *word*. Let bound be a sequence of natural numbers.

By definition, M *computes* f within time bound if and only if the following holds.

Let w be a *word*.

Then there is t ∈ ℕ such that t ≤ bound(*length*(w)) and *state*(*configuration at time*(M, w, t)) = 1 and *configuration at time*(M, w, t) *has output* f(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L130) · `OAI.WLIdentification.ComputesWithin`

## *decides*

Let M be a *Turing machine*. Let L be a *binary language*. Let bound be a sequence of natural numbers.

By definition, M *decides* L within time bound if and only if the following holds.

Let w be a *word*.

There is t ∈ ℕ with the following properties:
- t ≤ bound(*length*(w)).
- *configuration at time*(M, w, t) is *halted*.
- *state*(*configuration at time*(M, w, t)) = 1 if and only if w ∈ L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L122) · `OAI.WLIdentification.DecidesWithin`

## *adjacency matrix*

*adjacency matrix* is a field of *graph*: the entry of *graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L9) · `OAI.WLIdentification.Graph.edge` · field of `OAI.WLIdentification.Graph`

## *graph mk*

*graph mk* is the constructor of *graph*: the entry of *graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L7) · `OAI.WLIdentification.Graph.mk` · constructor of `OAI.WLIdentification.Graph`

## *Weisfeiler-Leman refinement identifies*

Let k ∈ ℕ. Let G be a *graph*.

By definition, *Weisfeiler-Leman refinement identifies* G in dimension k if and only if the following holds.

Let H be a *graph*.

Suppose that G and H are *Weisfeiler-Leman equivalent* in dimension k.

Then G and H are *isomorphic*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L46) · `OAI.WLIdentification.Identifies`

## *Turing machine*

Let extraSymbols and extraStates be natural numbers. Let transition be a function from {0, …, (extraStates + 2)} and {0, …, (extraSymbols + 2)} to {0, …, (extraStates + 2)} × {0, …, (extraSymbols + 2)} × *head move*.

Together, these make the *Turing machine* whose *number of extra symbols* is extraSymbols, whose *number of extra states* is extraStates and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L85) · `OAI.WLIdentification.Machine`

## *matrix encoding*

Let G be a *graph*.

By definition, *matrix encoding*(G) = *concatenation*(*list of values*((i ↦ *list of values*(*adjacency matrix*(G, i))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L60) · `OAI.WLIdentification.matrixWord`

## *state*

*state* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L92) · `OAI.WLIdentification.Configuration.state` · field of `OAI.WLIdentification.Configuration`

## *Weisfeiler-Leman equivalent*

Let k ∈ ℕ. Let G and H be *graphs*.

By definition, G and H are *Weisfeiler-Leman equivalent* in dimension k if and only if *conditional*(*equality*(k, 1), the type ((s : ℕ) → *equality*(*color refinement histogram*(G, s), *color refinement histogram*(H, s))), the type ((s : ℕ) → *equality*(*tuple color histogram*(G, k, s), *tuple color histogram*(H, k, s)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L42) · `OAI.WLIdentification.Equivalent`

## *halted*

*Setting A.*

By definition, c is *halted* if and only if the following holds.

*state*(c) = 1 or *state*(c) = 2.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L104) · `OAI.WLIdentification.Halted`

## *isomorphic*

Let G and H be *graphs*.

By definition, G and H are *isomorphic* if and only if the following holds.

There is a bijection e from elements of {0, …, *order*(G) − 1} to {0, …, *order*(H) − 1}, depending only on G and H, with the following property.

Let u and v be elements of {0, …, *order*(G) − 1}.

Then *adjacency matrix*(G, u, v) = *adjacency matrix*(H, e(u), e(v)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L13) · `OAI.WLIdentification.Isomorphic`

## *number of extra states*

*number of extra states* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L87) · `OAI.WLIdentification.Machine.extraStates` · field of `OAI.WLIdentification.Machine`

## *number of extra symbols*

*number of extra symbols* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L86) · `OAI.WLIdentification.Machine.extraSymbols` · field of `OAI.WLIdentification.Machine`

## *machine mk*

*machine mk* is the constructor of *Turing machine*: the entry of *Turing machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L85) · `OAI.WLIdentification.Machine.mk` · constructor of `OAI.WLIdentification.Machine`

## *transition function*

*transition function* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L88) · `OAI.WLIdentification.Machine.transition` · field of `OAI.WLIdentification.Machine`

## *head move*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *head move* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L76) · `OAI.WLIdentification.Move`

## *has output*

*Setting A.* Let w be a *word*.

By definition, c *has output* w if and only if the following holds.

All of the following hold:
- *tape*(c, i) = *input symbol*(M, *entry*(w, i)) for every i ∈ {0, …, *length*(w) − 1}.
- *tape*(c, *length*(w)) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L117) · `OAI.WLIdentification.Output`

## *configuration at time*

Let M be a *Turing machine*. Let w be a *word*. Let t ∈ ℕ.

By definition, *configuration at time*(M, w, t) = (*next configuration*(M) applied t times to *initial configuration*(M, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L114) · `OAI.WLIdentification.run`

## *configuration*

Let M be a *Turing machine*. Let state ∈ {0, …, (*number of extra states*(M) + 2)}. Let head ∈ ℤ. Let tape be a function from ℤ to {0, …, (*number of extra symbols*(M) + 2)}.

Together, these make the element of *configuration*(M) whose *state* is state, whose *head* is head and whose *tape* is tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L91) · `OAI.WLIdentification.Configuration`

## *head*

*head* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L93) · `OAI.WLIdentification.Configuration.head` · field of `OAI.WLIdentification.Configuration`

## *tape*

*tape* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L94) · `OAI.WLIdentification.Configuration.tape` · field of `OAI.WLIdentification.Configuration`

## *left*

*left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L77) · `OAI.WLIdentification.Move.left` · constructor of `OAI.WLIdentification.Move`

## *right*

*right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L77) · `OAI.WLIdentification.Move.right` · constructor of `OAI.WLIdentification.Move`

## *stay*

*stay* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L77) · `OAI.WLIdentification.Move.stay` · constructor of `OAI.WLIdentification.Move`

## *initial configuration*

Let M be a *Turing machine*. Let w be a *word*.

By definition, *initial configuration*(M, w) = (the *configuration* whose *state* is 0, whose *head* is 0 and whose *tape* is (z ↦ (*option elimination*(*optional entry*(w, *nonnegative part*(z)), 0, *input symbol*(M)) if 0 ≤ z, and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L99) · `OAI.WLIdentification.initial`

## *input symbol*

Let M be a *Turing machine*. Let b be a Boolean.

By definition, *input symbol*(M, b) = (2 if b = *true*, and 1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L96) · `OAI.WLIdentification.inputSymbol`

## *color refinement histogram*

Let G be a *graph*. Let s ∈ ℕ.

By definition, *color refinement histogram*(G, s) = *multiset image*(*color refinement color*(G, s), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L26) · `OAI.WLIdentification.neighborHistogram`

## *next configuration*

*Setting A.* Let K = *state*(c). Let t = *transition function*(M, K, *tape*(c, *head*(c))).

Then *next configuration*(M, c) = (c if K = 1 or K = 2, and (the *configuration* whose *state* is (the first component of t), whose *head* is *head*(c) + *displacement*((the second component of (the second component of t))) and whose *tape* is (*tape*(c) with *head*(c) sent to (the first component of (the second component of t)))) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L107) · `OAI.WLIdentification.step`

## *tuple color histogram*

Let G be a *graph*. Let k and s be natural numbers.

By definition, *tuple color histogram*(G, k, s) = *multiset image*(*tuple color*(G, k, s), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L39) · `OAI.WLIdentification.tupleHistogram`

## *configuration mk*

*configuration mk* is the constructor of *configuration*: the entry of *configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L91) · `OAI.WLIdentification.Configuration.mk` · constructor of `OAI.WLIdentification.Configuration`

## *displacement*

*displacement*(*left*) = −1 and *displacement*(*stay*) = 0 and *displacement*(*right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L80) · `OAI.WLIdentification.Move.displacement`

## *color refinement color*

Let G be a *graph*. Let f ∈ {0, …, *order*(G) − 1}.

All of the following hold:
- *color refinement color*(G, 0, f) = ().
- *color refinement color*(G, s + 1, f) = (*color refinement color*(G, s, f), *multiset image*(*color refinement color*(G, s), *underlying multiset*({w ∈ *full set* : *adjacency matrix*(G, f, w) = *true*}))) for every s ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L21) · `OAI.WLIdentification.neighborColor`

## *tuple color*

Let G be a *graph*. Let k ∈ ℕ. Let x be a function from {0, …, k − 1} to {0, …, *order*(G) − 1}.

All of the following hold:
- *tuple color*(G, k, 0, x) = ((i ↦ (j ↦ (*true* if x(i) = x(j), and *false* otherwise))), (i ↦ (j ↦ *adjacency matrix*(G, x(i), x(j))))).
- *tuple color*(G, k, s + 1, x) = (*tuple color*(G, k, s, x), *multiset image*((z ↦ (i ↦ *tuple color*(G, k, s, (x with i sent to z)))), *underlying multiset*(*full set*))) for every s ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WLIdentification.lean#L33) · `OAI.WLIdentification.tupleColor`

## Labels

| Label | Lean constant |
|---|---|
| *EXPTIME-complete* | `OAI.WLIdentification.EXPTIMEComplete` |
| *Turing machine* | `OAI.WLIdentification.Machine` |
| *Weisfeiler-Leman dimension* | `OAI.WLIdentification.WLdim` |
| *Weisfeiler-Leman equivalent* | `OAI.WLIdentification.Equivalent` |
| *Weisfeiler-Leman refinement identifies* | `OAI.WLIdentification.Identifies` |
| *adjacency matrix* | `OAI.WLIdentification.Graph.edge` |
| *binary language* | `OAI.WLIdentification.BinaryLanguage` |
| *binary value* | `OAI.WLIdentification.binaryValue` |
| *color refinement color* | `OAI.WLIdentification.neighborColor` |
| *color refinement histogram* | `OAI.WLIdentification.neighborHistogram` |
| *computes* | `OAI.WLIdentification.ComputesWithin` |
| *concatenation* | `List.flatten` |
| *conditional* | `ite` |
| *configuration* | `OAI.WLIdentification.Configuration` |
| *configuration at time* | `OAI.WLIdentification.run` |
| *configuration mk* | `OAI.WLIdentification.Configuration.mk` |
| *constant list* | `List.replicate` |
| *decides* | `OAI.WLIdentification.DecidesWithin` |
| *displacement* | `OAI.WLIdentification.Move.displacement` |
| *entry* | `GetElem.getElem` |
| *equality* | `Eq` |
| *false* | `Bool.false` |
| *full set* | `Finset.univ` |
| *graph* | `OAI.WLIdentification.Graph` |
| *graph mk* | `OAI.WLIdentification.Graph.mk` |
| *halted* | `OAI.WLIdentification.Halted` |
| *has output* | `OAI.WLIdentification.Output` |
| *head* | `OAI.WLIdentification.Configuration.head` |
| *head move* | `OAI.WLIdentification.Move` |
| *identification language* | `OAI.WLIdentification.dimensionLanguage` |
| *in EXPTIME* | `OAI.WLIdentification.InEXPTIME` |
| *infimum* | `InfSet.sInf` |
| *initial configuration* | `OAI.WLIdentification.initial` |
| *input symbol* | `OAI.WLIdentification.inputSymbol` |
| *instance encoding* | `OAI.WLIdentification.inputWord` |
| *isomorphic* | `OAI.WLIdentification.Isomorphic` |
| *left* | `OAI.WLIdentification.Move.left` |
| *left fold* | `List.foldl` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *machine mk* | `OAI.WLIdentification.Machine.mk` |
| *matrix encoding* | `OAI.WLIdentification.matrixWord` |
| *multiset image* | `Multiset.map` |
| *next configuration* | `OAI.WLIdentification.step` |
| *nonnegative part* | `Int.toNat` |
| *number of extra states* | `OAI.WLIdentification.Machine.extraStates` |
| *number of extra symbols* | `OAI.WLIdentification.Machine.extraSymbols` |
| *option elimination* | `Option.elim` |
| *optional entry* | `GetElem?.getElem?` |
| *order* | `OAI.WLIdentification.Graph.order` |
| *polynomial-time many-one reducible* | `OAI.WLIdentification.PolytimeManyOne` |
| *right* | `OAI.WLIdentification.Move.right` |
| *state* | `OAI.WLIdentification.Configuration.state` |
| *stay* | `OAI.WLIdentification.Move.stay` |
| *tape* | `OAI.WLIdentification.Configuration.tape` |
| *transition function* | `OAI.WLIdentification.Machine.transition` |
| *true* | `Bool.true` |
| *tuple color* | `OAI.WLIdentification.tupleColor` |
| *tuple color histogram* | `OAI.WLIdentification.tupleHistogram` |
| *underlying multiset* | `Finset.val` |
| *word* | `OAI.WLIdentification.Word` |
