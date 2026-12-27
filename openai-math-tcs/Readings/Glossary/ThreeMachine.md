# Glossary · Polynomial-time scheduling on three identical machines (result 124)

Definitions of the labels in [the ThreeMachine readings](../ThreeMachine.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let G be an element of *precedence instance*(n).

### Setting B

Let k, q and g be natural numbers. Let M be an element of *multi-tape machine*(k, q, g).

## *polynomial-time three-machine scheduling*

By definition, *polynomial-time three-machine scheduling* holds if and only if the following holds.

There are k, q, g ∈ ℕ, an element M of *multi-tape machine*(k, q, g) and C ∈ ℕ with the following properties:
- 0 < C.
- Let n ∈ ℕ. Let G be an element of *precedence instance*(n). Suppose that 1 ≤ n. Suppose that G is *acyclic*. Let deadline be an optional element of ℕ. Let E = *input encoding*(G, deadline). Suppose that for every T ∈ deadline, 1 ≤ T ≤ n. Then there is a list out of Booleans such that out is a *correct answer* for G with deadline deadline and M *produces* out on E within C · (*length*(E) + 2)<sup>150020</sup> steps.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L86) · `OAI.ThreeMachine.ReleaseTheorem`

## *correct answer*

*Setting A.* Let out be a list of Booleans.

All of the following hold:
- The following are equivalent:
  - out is a *correct answer* for G with deadline *none*.
  - There are T ∈ ℕ and a function τ from {0, …, n − 1} to ℕ with the following properties:
    - τ is a *feasible schedule* of G with makespan at most T.
    - Let T' ∈ ℕ. Let τ' be a function from {0, …, n − 1} to ℕ. Suppose that τ' is a *feasible schedule* of G with makespan at most T'. Then T ≤ T'.
    - out = *answer encoding*(*some*(*slot list*(τ))).
- Let T ∈ ℕ. The following are equivalent:
  - out is a *correct answer* for G with deadline *some*(T).
  - At least one of the following holds:
    - All of the following hold:
      - out = *answer encoding*(*none*).
      - There is no function τ from {0, …, n − 1} to ℕ such that τ is a *feasible schedule* of G with makespan at most T.
    - There is a function τ from {0, …, n − 1} to ℕ such that τ is a *feasible schedule* of G with makespan at most T and out = *answer encoding*(*some*(*slot list*(τ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L42) · `OAI.ThreeMachine.CorrectOutput`

## *precedence instance*

Let n ∈ ℕ. Let edges be a list of pairs in {0, …, n − 1} × {0, …, n − 1}.

Together, these make the element of *precedence instance*(n) whose *precedence list* is edges.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L7) · `OAI.ThreeMachine.Instance`

## *acyclic*

*Setting A.*

By definition, G is *acyclic* if and only if the following holds.

Let v ∈ {0, …, n − 1}.

Then v is not related to v by the *transitive closure* of *precedence constraint*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L13) · `OAI.ThreeMachine.Instance.acyclic`

## *multi-tape machine*

Let k, q and g be natural numbers. Let transition be a function from {0, …, q} and ({0, …, k} → {0, …, (g + 2)}) to optional elements of ({0, …, q} × ({0, …, k} → ({0, …, (g + 2)} × (Option *direction*)))).

Together, these make the element of *multi-tape machine*(k, q, g) whose *transition* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L52) · `OAI.ThreeMachine.Machine`

## *produces*

*Setting B.* Let w and out be lists of Booleans. Let timeBound ∈ ℕ.

By definition, M *produces* out on w within timeBound steps if and only if the following holds.

There is t ∈ ℕ such that t ≤ timeBound and *step*(M, *run*(M, w, t)) = *none* and *head and right part*(*tapes*(*run*(M, w, t), 0)) = *blank-padded list*((the list of *bit symbol*(g, x) for the entries x of out)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L81) · `OAI.ThreeMachine.Machine.Produces`

## *input encoding*

*Setting A.*

All of the following hold:
- *input encoding*(G, *none*) = ([*false*] ++ *list encoding*(*number encoding*, (the list of (x + 1) for the entries x of [0, 1, …, n − 1]))) ++ *list encoding*((e ∈ ({0, …, n − 1} × {0, …, n − 1}) ↦ *number encoding*((the first component of e) + 1) ++ *number encoding*((the second component of e) + 1)), *precedence list*(G)).
- *input encoding*(G, *some*(T)) = (*list with head*(*true*, *number encoding*(T)) ++ *list encoding*(*number encoding*, (the list of (x + 1) for the entries x of [0, 1, …, n − 1]))) ++ *list encoding*((e ∈ ({0, …, n − 1} × {0, …, n − 1}) ↦ *number encoding*((the first component of e) + 1) ++ *number encoding*((the second component of e) + 1)), *precedence list*(G)) for every T ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L28) · `OAI.ThreeMachine.encodeInput`

## *tapes*

*tapes* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L58) · `OAI.ThreeMachine.Configuration.tapes` · field of `OAI.ThreeMachine.Configuration`

## *feasible schedule*

*Setting A.* Let T ∈ ℕ. Let τ be a function from {0, …, n − 1} to ℕ.

By definition, τ is a *feasible schedule* of G with makespan at most T if and only if the following holds.

All of the following hold:
- Let v ∈ {0, …, n − 1}. Then 1 ≤ τ(v) and τ(v) ≤ T.
- (the number of v ∈ {0, …, n − 1} such that τ(v) = t) ≤ 3 for every t ∈ ℕ.
- Let u and v be elements of {0, …, n − 1}. Suppose that (u, v) is a *precedence constraint* of G. Then τ(u) < τ(v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L16) · `OAI.ThreeMachine.Feasible`

## *precedence constraint*

*Setting A.* Let u and v be elements of {0, …, n − 1}.

By definition, (u, v) is a *precedence constraint* of G if and only if (u, v) ∈ *precedence list*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L10) · `OAI.ThreeMachine.Instance.edge`

## *precedence list*

*precedence list* is a field of *precedence instance*: the entry of *precedence instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L8) · `OAI.ThreeMachine.Instance.edges` · field of `OAI.ThreeMachine.Instance`

## *instance mk*

*instance mk* is the constructor of *precedence instance*: the entry of *precedence instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L7) · `OAI.ThreeMachine.Instance.mk` · constructor of `OAI.ThreeMachine.Instance`

## *machine mk*

*machine mk* is the constructor of *multi-tape machine*: the entry of *multi-tape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L52) · `OAI.ThreeMachine.Machine.mk` · constructor of `OAI.ThreeMachine.Machine`

## *run*

*Setting B.* Let w be a list of Booleans. Let t ∈ ℕ.

By definition, *run*(M, w, t) = ((c ↦ (x if *step*(M, c) = *some*(x), and c if *step*(M, c) = *none*)) applied t times to *initial configuration*(M, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L77) · `OAI.ThreeMachine.Machine.run`

## *step*

*Setting B.* Let c be an element of *machine configuration*(k, q, g).

Then *step*(M, c) = *bind*(*transition*(M, *state*(c), (i ↦ *head symbol*(*tapes*(c, i)))), (p ↦ (*returned value*((the *machine configuration* whose *state* is state and whose *tapes* are (i ↦ (*tape after writing*((the first component of action(i)), *tapes*(c, i)) if (the second component of action(i)) = *none*, and *tape after moving*(d, *tape after writing*((the first component of action(i)), *tapes*(c, i))) if (the second component of action(i)) = *some*(d))))), where p = (state, action)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L63) · `OAI.ThreeMachine.Machine.step`

## *transition*

*transition* is a field of *multi-tape machine*: the entry of *multi-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L53) · `OAI.ThreeMachine.Machine.transition` · field of `OAI.ThreeMachine.Machine`

## *bit symbol*

Let g ∈ ℕ. Let b be a Boolean.

By definition, *bit symbol*(g, b) = (⟨2⟩ if b = *true*, and ⟨1⟩ otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L60) · `OAI.ThreeMachine.bitSymbol`

## *answer encoding*

All of the following hold:
- *answer encoding*(*none*) = [*false*].
- *answer encoding*(*some*(slots)) = *list with head*(*true*, *list encoding*(*number encoding*, slots)) for every list slots of natural numbers.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L36) · `OAI.ThreeMachine.encodeAnswer`

## *list encoding*

Let α be a type. Let f be a function from α to lists of Booleans. Let xs be a word over α.

By definition, *list encoding*(f, xs) = *number encoding*(*length*(xs)) ++ *concatenated images*(f, xs).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L25) · `OAI.ThreeMachine.encodeList`

## *number encoding*

Let n ∈ ℕ. Let b = *binary representation*(n).

Then *number encoding*(n) = *constant list*(*length*(b), *true*) ++ *list with head*(*false*, b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L21) · `OAI.ThreeMachine.encodeNat`

## *slot list*

Let n ∈ ℕ. Let τ be a function from {0, …, n − 1} to ℕ.

By definition, *slot list*(τ) = *list of values*(τ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L40) · `OAI.ThreeMachine.slots`

## *machine configuration*

Let k, q and g be natural numbers. Let state ∈ {0, …, q}. Let tapes be a function from {0, …, k} to *Turing tape*({0, …, (g + 2)}).

Together, these make the element of *machine configuration*(k, q, g) whose *state* is state and whose *tapes* are tapes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L56) · `OAI.ThreeMachine.Configuration`

## *state*

*state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L57) · `OAI.ThreeMachine.Configuration.state` · field of `OAI.ThreeMachine.Configuration`

## *initial configuration*

Let k, q and g be natural numbers. Let m be an element of *multi-tape machine*(k, q, g). Let w be a list of Booleans.

By definition, *initial configuration*(m, w) = (the *machine configuration* whose *state* is 0 and whose *tapes* are (i ↦ *tape holding*(((the list of *bit symbol*(g, x) for the entries x of w) if i = 0, and [] otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L72) · `OAI.ThreeMachine.Machine.initial`

## *configuration mk*

*configuration mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ThreeMachine.lean#L56) · `OAI.ThreeMachine.Configuration.mk` · constructor of `OAI.ThreeMachine.Configuration`

## Labels

| Label | Lean constant |
|---|---|
| *Turing tape* | `Turing.Tape` |
| *acyclic* | `OAI.ThreeMachine.Instance.acyclic` |
| *answer encoding* | `OAI.ThreeMachine.encodeAnswer` |
| *binary representation* | `Computability.encodeNat` |
| *bind* | `Bind.bind` |
| *bit symbol* | `OAI.ThreeMachine.bitSymbol` |
| *blank-padded list* | `Turing.ListBlank.mk` |
| *concatenated images* | `List.flatMap` |
| *configuration mk* | `OAI.ThreeMachine.Configuration.mk` |
| *constant list* | `List.replicate` |
| *correct answer* | `OAI.ThreeMachine.CorrectOutput` |
| *direction* | `Turing.Dir` |
| *false* | `Bool.false` |
| *feasible schedule* | `OAI.ThreeMachine.Feasible` |
| *head and right part* | `Turing.Tape.right₀` |
| *head symbol* | `Turing.Tape.head` |
| *initial configuration* | `OAI.ThreeMachine.Machine.initial` |
| *input encoding* | `OAI.ThreeMachine.encodeInput` |
| *instance mk* | `OAI.ThreeMachine.Instance.mk` |
| *length* | `List.length` |
| *list encoding* | `OAI.ThreeMachine.encodeList` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *machine configuration* | `OAI.ThreeMachine.Configuration` |
| *machine mk* | `OAI.ThreeMachine.Machine.mk` |
| *multi-tape machine* | `OAI.ThreeMachine.Machine` |
| *none* | `Option.none` |
| *number encoding* | `OAI.ThreeMachine.encodeNat` |
| *polynomial-time three-machine scheduling* | `OAI.ThreeMachine.ReleaseTheorem` |
| *precedence constraint* | `OAI.ThreeMachine.Instance.edge` |
| *precedence instance* | `OAI.ThreeMachine.Instance` |
| *precedence list* | `OAI.ThreeMachine.Instance.edges` |
| *produces* | `OAI.ThreeMachine.Machine.Produces` |
| *returned value* | `Pure.pure` |
| *run* | `OAI.ThreeMachine.Machine.run` |
| *slot list* | `OAI.ThreeMachine.slots` |
| *some* | `Option.some` |
| *state* | `OAI.ThreeMachine.Configuration.state` |
| *step* | `OAI.ThreeMachine.Machine.step` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after writing* | `Turing.Tape.write` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tapes* | `OAI.ThreeMachine.Configuration.tapes` |
| *transition* | `OAI.ThreeMachine.Machine.transition` |
| *transitive closure* | `Relation.TransGen` |
| *true* | `Bool.true` |
