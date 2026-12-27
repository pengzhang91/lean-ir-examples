# Glossary · The computational complexity of Weisfeiler–Leman refinement (result 133)

Definitions of the labels in [the VariableWL readings](../VariableWL.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *connected subcubic joint-update Weisfeiler-Leman language*

By definition, *connected subcubic joint-update Weisfeiler-Leman language* = (the set of *words* w such that there are a *graph* G, a *graph* H and k ∈ ℕ such that w = *instance encoding*(G, H, k) and 2 ≤ k and 0 < *order*(G) and *order*(G) = *order*(H) and the *underlying graph* of G is *connected* and the *underlying graph* of H is *connected* and G is *subcubic* and H is *subcubic* and G and H are *Weisfeiler-Leman equivalent* in dimension k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L120) · `OAI.VariableWL.SubWL`

## *EXPTIME-complete*

Let L be a *binary language*.

By definition, L is *EXPTIME-complete* if and only if the following holds.

All of the following hold:
- L is *in EXPTIME*.
- Let R be a *binary language*. Suppose that R is *in EXPTIME*. Then R is *polynomial-time many-one reducible* to L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L75) · `OAI.VariableWL.EXPTIMEComplete`

## *joint-update Weisfeiler-Leman language*

By definition, *joint-update Weisfeiler-Leman language* = (the set of *words* w such that there are a *graph* G, a *graph* H and k ∈ ℕ such that w = *instance encoding*(G, H, k) and 2 ≤ k and G and H are *Weisfeiler-Leman equivalent* in dimension k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L113) · `OAI.VariableWL.WL`

## *Weisfeiler-Leman equivalent*

Let G and H be *graphs*. Let k ∈ ℕ.

By definition, G and H are *Weisfeiler-Leman equivalent* in dimension k if and only if the following holds.

Let s ∈ ℕ.

Then *color histogram*(G, k, s) = *color histogram*(H, k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L98) · `OAI.VariableWL.Equivalent`

## *graph*

Let order ∈ ℕ. Let graph be an element of *simple graph*({0, …, order − 1}).

Together, these make the *graph* whose *order* is order and whose *underlying graph* is graph.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L78) · `OAI.VariableWL.Graph`

## *underlying graph*

*underlying graph* is a field of *graph*: the entry of *graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L80) · `OAI.VariableWL.Graph.graph` · field of `OAI.VariableWL.Graph`

## *order*

*order* is a field of *graph*: the entry of *graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L79) · `OAI.VariableWL.Graph.order` · field of `OAI.VariableWL.Graph`

## *in EXPTIME*

Let L be a *binary language*.

By definition, L is *in EXPTIME* if and only if the following holds.

There are a *Turing machine* M, c ∈ ℕ and d ∈ ℕ, depending only on L, with the following property.

Let w be a *word*.

There is a Boolean b with the following properties:
- b = *true* if and only if w ∈ L.
- M *outputs* [b] on w within 2<sup>c · (*length*(w) + 1)<sup>d</sup></sup> steps.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L65) · `OAI.VariableWL.InEXPTIME`

## *binary language*

By definition, *binary languages* are sets of *words*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L63) · `OAI.VariableWL.Language`

## *polynomial-time many-one reducible*

Let L and R be *binary languages*.

By definition, L is *polynomial-time many-one reducible* to R if and only if the following holds.

There are a *Turing machine* M, c ∈ ℕ and d ∈ ℕ, depending only on L and R, with the following property.

Let w be a *word*.

There is a *word* out with the following properties:
- M *outputs* out on w within c · (*length*(w) + 1)<sup>d</sup> steps.
- w ∈ L if and only if out ∈ R.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L70) · `OAI.VariableWL.PolytimeReduces`

## *subcubic*

Let G be a *graph*.

By definition, G is *subcubic* if and only if the following holds.

Let v ∈ {0, …, *order*(G) − 1}.

Then *degree*(the *underlying graph* of G, v) ≤ 3.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L116) · `OAI.VariableWL.Subcubic`

## *word*

By definition, *words* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L7) · `OAI.VariableWL.Word`

## *instance encoding*

Let G and H be *graphs*. Let k ∈ ℕ.

By definition, *instance encoding*(G, H, k) = ((the *graph encoding* of G) ++ (the *graph encoding* of H)) ++ (the *self-delimiting code* of k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L110) · `OAI.VariableWL.pairCode`

## *graph mk*

*graph mk* is the constructor of *graph*: the entry of *graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L78) · `OAI.VariableWL.Graph.mk` · constructor of `OAI.VariableWL.Graph`

## *Turing machine*

Let states, workSymbols and extraTapes be natural numbers. Let transition be a function from {0, …, states} and ({0, …, extraTapes} → {0, …, (workSymbols + 2)}) to optional elements of ({0, …, states} × ({0, …, extraTapes} → ({0, …, (workSymbols + 2)} × *head move*))).

Together, these make the *Turing machine* whose *largest state* is states, whose *number of extra work symbols* is workSymbols, whose *number of extra tapes* is extraTapes and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L18) · `OAI.VariableWL.Machine`

## *outputs*

Let M be a *Turing machine*. Let w and out be *words*. Let bound ∈ ℕ.

By definition, M *outputs* out on w within bound steps if and only if the following holds.

There is t ∈ ℕ such that t ≤ bound and *next configuration*(M, *configuration at time*(M, w, t)) = *none* and *tape contents*(*configuration at time*(M, w, t), 0) = *word on tape*(*number of extra work symbols*(M), out).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L59) · `OAI.VariableWL.OutputsWithin`

## *graph encoding*

Let G be a *graph*.

By definition, the *graph encoding* of G = (the *self-delimiting code* of *order*(G)) ++ *concatenation*(*list of values*((i ↦ *list of values*((j ↦ (*true* if i and j are *adjacent* in the *underlying graph* of G, and *false* otherwise)))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L104) · `OAI.VariableWL.graphCode`

## *color histogram*

Let G be a *graph*. Let k and s be natural numbers.

By definition, *color histogram*(G, k, s) = *multiset image*(*joint-update color*(G, k, s), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L95) · `OAI.VariableWL.histogram`

## *self-delimiting code*

Let n ∈ ℕ.

By definition, the *self-delimiting code* of n = (*constant list*(*length*(the *binary digits* of n), *true*) ++ [*false*]) ++ (the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L101) · `OAI.VariableWL.integerCode`

## *tape contents*

*tape contents* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L30) · `OAI.VariableWL.Configuration.cells` · field of `OAI.VariableWL.Configuration`

## *number of extra tapes*

*number of extra tapes* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L21) · `OAI.VariableWL.Machine.extraTapes` · field of `OAI.VariableWL.Machine`

## *machine mk*

*machine mk* is the constructor of *Turing machine*: the entry of *Turing machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L18) · `OAI.VariableWL.Machine.mk` · constructor of `OAI.VariableWL.Machine`

## *largest state*

*largest state* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L19) · `OAI.VariableWL.Machine.states` · field of `OAI.VariableWL.Machine`

## *transition function*

*transition function* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L22) · `OAI.VariableWL.Machine.transition` · field of `OAI.VariableWL.Machine`

## *number of extra work symbols*

*number of extra work symbols* is a field of *Turing machine*: the entry of *Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L20) · `OAI.VariableWL.Machine.workSymbols` · field of `OAI.VariableWL.Machine`

## *head move*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *head move* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L9) · `OAI.VariableWL.Motion`

## *joint-update color*

Let G be a *graph*. Let k ∈ ℕ. Let x be an element of *vertex tuple*(G, k).

All of the following hold:
- *joint-update color*(G, k, 0, x) = (i ↦ (j ↦ ((*true* if x(i) = x(j), and *false* otherwise), (*true* if x(i) and x(j) are *adjacent* in the *underlying graph* of G, and *false* otherwise)))).
- *joint-update color*(G, k, s + 1, x) = (*joint-update color*(G, k, s, x), *multiset image*((z ↦ (i ↦ *joint-update color*(G, k, s, (x with i sent to z)))), *underlying multiset*(*full set*))) for every s ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L88) · `OAI.VariableWL.color`

## *configuration at time*

Let M be a *Turing machine*. Let w be a *word*.

All of the following hold:
- *configuration at time*(M, w, 0) = *initial configuration*(M, w).
- *configuration at time*(M, w, n + 1) = (x if *next configuration*(M, *configuration at time*(M, w, n)) = *some*(x), and *configuration at time*(M, w, n) if *next configuration*(M, *configuration at time*(M, w, n)) = *none*) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L55) · `OAI.VariableWL.run`

## *next configuration*

Let M be a *Turing machine*. Let c be an element of *configuration*(M).

By definition, *next configuration*(M, c) = (*some*((the *configuration* whose *control state* is (the first component of x), whose *head positions* are (j ↦ *head positions*(c, j) + *displacement*((the second component of *second projection*(x, j)))) and whose *tape contents* are (j ↦ (i ↦ ((the first component of *second projection*(x, j)) if i = *head positions*(c, j), and *tape contents*(c, j, i) otherwise))))) if *transition function*(M, *control state*(c), *scanned symbol*(c)) = *some*(x), and *none* if *transition function*(M, *control state*(c), *scanned symbol*(c)) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L49) · `OAI.VariableWL.step`

## *word on tape*

Let a ∈ ℕ. Let w be a *word*. Let i ∈ ℤ.

Then *word on tape*(a, w, i) = ((0 if *optional entry*(w, *nonnegative part*(i)) = *none*, 1 if *optional entry*(w, *nonnegative part*(i)) = *some*(*false*), and 2 if *optional entry*(w, *nonnegative part*(i)) = *some*(*true*)) if 0 ≤ i, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L32) · `OAI.VariableWL.wordCells`

## *configuration*

Let M be a *Turing machine*. Let control ∈ {0, …, *largest state*(M)}. Let heads be a function from {0, …, *number of extra tapes*(M)} to ℤ. Let cells be a function from {0, …, *number of extra tapes*(M)} and ℤ to {0, …, (*number of extra work symbols*(M) + 2)}.

Together, these make the element of *configuration*(M) whose *control state* is control, whose *head positions* are heads and whose *tape contents* are cells.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L27) · `OAI.VariableWL.Configuration`

## *control state*

*control state* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L28) · `OAI.VariableWL.Configuration.control` · field of `OAI.VariableWL.Configuration`

## *head positions*

*head positions* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L29) · `OAI.VariableWL.Configuration.heads` · field of `OAI.VariableWL.Configuration`

## *displacement*

*displacement*(*left*) = −1 and *displacement*(*stay*) = 0 and *displacement*(*right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L13) · `OAI.VariableWL.Motion.displacement`

## *left*

*left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L10) · `OAI.VariableWL.Motion.left` · constructor of `OAI.VariableWL.Motion`

## *right*

*right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L10) · `OAI.VariableWL.Motion.right` · constructor of `OAI.VariableWL.Motion`

## *stay*

*stay* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L10) · `OAI.VariableWL.Motion.stay` · constructor of `OAI.VariableWL.Motion`

## *vertex tuple*

Let G be a *graph*. Let k ∈ ℕ.

By definition, elements of *vertex tuple*(G, k) are functions from {0, …, k − 1} to {0, …, *order*(G) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L82) · `OAI.VariableWL.Tuple`

## *initial configuration*

Let M be a *Turing machine*. Let w be a *word*.

By definition, *initial configuration*(M, w) = (the *configuration* whose *control state* is 0, whose *head positions* are (the constant function 0) and whose *tape contents* are (j ↦ (*word on tape*(*number of extra work symbols*(M), w) if j = 0, and (the constant function 0) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L40) · `OAI.VariableWL.initial`

## *scanned symbol*

Let M be a *Turing machine*. Let c be an element of *configuration*(M). Let j ∈ {0, …, *number of extra tapes*(M)}.

By definition, *scanned symbol*(c, j) = *tape contents*(c, j, *head positions*(c, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L45) · `OAI.VariableWL.scanned`

## *configuration mk*

*configuration mk* is the constructor of *configuration*: the entry of *configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VariableWL.lean#L27) · `OAI.VariableWL.Configuration.mk` · constructor of `OAI.VariableWL.Configuration`

## Labels

| Label | Lean constant |
|---|---|
| *EXPTIME-complete* | `OAI.VariableWL.EXPTIMEComplete` |
| *Turing machine* | `OAI.VariableWL.Machine` |
| *Weisfeiler-Leman equivalent* | `OAI.VariableWL.Equivalent` |
| *adjacent* | `SimpleGraph.Adj` |
| *binary digits* | `Nat.bits` |
| *binary language* | `OAI.VariableWL.Language` |
| *color histogram* | `OAI.VariableWL.histogram` |
| *concatenation* | `List.flatten` |
| *configuration* | `OAI.VariableWL.Configuration` |
| *configuration at time* | `OAI.VariableWL.run` |
| *configuration mk* | `OAI.VariableWL.Configuration.mk` |
| *connected* | `SimpleGraph.Connected` |
| *connected subcubic joint-update Weisfeiler-Leman language* | `OAI.VariableWL.SubWL` |
| *constant list* | `List.replicate` |
| *control state* | `OAI.VariableWL.Configuration.control` |
| *degree* | `SimpleGraph.degree` |
| *displacement* | `OAI.VariableWL.Motion.displacement` |
| *false* | `Bool.false` |
| *full set* | `Finset.univ` |
| *graph* | `OAI.VariableWL.Graph` |
| *graph encoding* | `OAI.VariableWL.graphCode` |
| *graph mk* | `OAI.VariableWL.Graph.mk` |
| *head move* | `OAI.VariableWL.Motion` |
| *head positions* | `OAI.VariableWL.Configuration.heads` |
| *in EXPTIME* | `OAI.VariableWL.InEXPTIME` |
| *initial configuration* | `OAI.VariableWL.initial` |
| *instance encoding* | `OAI.VariableWL.pairCode` |
| *joint-update Weisfeiler-Leman language* | `OAI.VariableWL.WL` |
| *joint-update color* | `OAI.VariableWL.color` |
| *largest state* | `OAI.VariableWL.Machine.states` |
| *left* | `OAI.VariableWL.Motion.left` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *machine mk* | `OAI.VariableWL.Machine.mk` |
| *multiset image* | `Multiset.map` |
| *next configuration* | `OAI.VariableWL.step` |
| *none* | `Option.none` |
| *nonnegative part* | `Int.toNat` |
| *number of extra tapes* | `OAI.VariableWL.Machine.extraTapes` |
| *number of extra work symbols* | `OAI.VariableWL.Machine.workSymbols` |
| *optional entry* | `GetElem?.getElem?` |
| *order* | `OAI.VariableWL.Graph.order` |
| *outputs* | `OAI.VariableWL.OutputsWithin` |
| *polynomial-time many-one reducible* | `OAI.VariableWL.PolytimeReduces` |
| *right* | `OAI.VariableWL.Motion.right` |
| *scanned symbol* | `OAI.VariableWL.scanned` |
| *second projection* | `Prod.snd` |
| *self-delimiting code* | `OAI.VariableWL.integerCode` |
| *simple graph* | `SimpleGraph` |
| *some* | `Option.some` |
| *stay* | `OAI.VariableWL.Motion.stay` |
| *subcubic* | `OAI.VariableWL.Subcubic` |
| *tape contents* | `OAI.VariableWL.Configuration.cells` |
| *transition function* | `OAI.VariableWL.Machine.transition` |
| *true* | `Bool.true` |
| *underlying graph* | `OAI.VariableWL.Graph.graph` |
| *underlying multiset* | `Finset.val` |
| *vertex tuple* | `OAI.VariableWL.Tuple` |
| *word* | `OAI.VariableWL.Word` |
| *word on tape* | `OAI.VariableWL.wordCells` |
