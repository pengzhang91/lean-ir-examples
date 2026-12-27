# Glossary · Quasipolynomial algorithms for mean-payoff, stochastic and parity games (result 104)

Definitions of the labels in [the RandomizedMeanPayoff readings](../RandomizedMeanPayoff.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let G be a *mean-payoff game*. Let σ and τ be elements of *history-dependent strategy*(G).

## *randomized quasipolynomial solvability of mean-payoff games*

By definition, *randomized quasipolynomial solvability of mean-payoff games* holds if and only if the following holds.

There are a *randomized three-tape machine* M and C ∈ ℝ with the following properties:
- 0 < C.
- Let G be a *mean-payoff game*. There is T ∈ ℕ with the following properties:
  - In ℝ, T ≤ 2<sup>C · log_2(*length*(*binary encoding*(G)) + 2)<sup>2</sup></sup>.
  - *control state*(*configuration reached*(M, G, T, bits)) = *none* for every function bits from {0, …, T − 1} to Bool.
  - 7 · 2<sup>T</sup> ≤ 8 · (the number of functions bits from {0, …, T − 1} to Bool such that *configuration reached*(M, G, T, bits) is a *correct final configuration* for G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L113) · `OAI.MeanPayoff.MainClaim`

## *control state*

*control state* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L77) · `OAI.MeanPayoff.Configuration.control` · field of `OAI.MeanPayoff.Configuration`

## *correct final configuration*

Let G be a *mean-payoff game*. Let M be a *randomized three-tape machine*. Let c be an element of *configuration*(M).

By definition, c is a *correct final configuration* for G if and only if the following holds.

All of the following hold:
- *control state*(c) = *none*.
- Let v ∈ {0, …, (the *number of vertices* of G) − 1}. Then *tape contents*(c, 2, v) = *some*(*true*) if and only if v is in the *zero-threshold winning set* of G.
- Let v ∈ {0, …, (the *number of vertices* of G) − 1}. Then *tape contents*(c, 2, v) = *some*(*false*) if and only if (v is not in the *zero-threshold winning set* of G).
- Let j ∈ ℤ. Suppose that j < 0 or the *number of vertices* of G ≤ j. Then *tape contents*(c, 2, j) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L107) · `OAI.MeanPayoff.CorrectOutput`

## *mean-payoff game*

Let n ∈ ℕ.

Suppose that 0 < n.

Let m ∈ ℕ. Let tail and head be functions from {0, …, m − 1} to {0, …, n − 1}. Let maxOwner be a function from {0, …, n − 1} to Bool. Let weight be a function from {0, …, m − 1} to ℤ.

Suppose that for every v ∈ {0, …, n − 1}, there is e ∈ {0, …, m − 1} such that tail(e) = v.

Together, these make the *mean-payoff game* whose *number of vertices* is n, whose *number of edges* is m, whose *source vertex* is tail, whose *target vertex* is head, whose *Max-owner flag* is maxOwner and whose *weight* is weight.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L6) · `OAI.MeanPayoff.Game`

## *randomized three-tape machine*

Let states ∈ ℕ. Let start ∈ {0, …, states − 1}. Let transition be a function from {0, …, states − 1}, ({0, …, 2} → *symbol*) and Bool to optional elements of *action*(states).

Together, these make the *randomized three-tape machine* whose *number of states* is states, whose *start state* is start and whose *transition* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L71) · `OAI.MeanPayoff.Machine`

## *binary encoding*

Let G be a *mean-payoff game*.

By definition, *binary encoding*(G) = ((*self-delimiting code*(the *number of vertices* of G) ++ *self-delimiting code*(the *number of edges* of G)) ++ *list of values*(*Max-owner flag*(G))) ++ *concatenation*(*list of values*((e ↦ (*self-delimiting code*(*source vertex*(G, e) + 1) ++ *self-delimiting code*(*target vertex*(G, e) + 1)) ++ *signed self-delimiting code*(*weight*(G, e))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L49) · `OAI.MeanPayoff.input`

## *configuration reached*

Let M be a *randomized three-tape machine*. Let G be a *mean-payoff game*. Let T ∈ ℕ. Let bits be a function from {0, …, T − 1} to Bool.

By definition, *configuration reached*(M, G, T, bits) = *configuration at step*(M, *binary encoding*(G), *false-padded random bits*(bits), T).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L104) · `OAI.MeanPayoff.result`

## *action*

Let q ∈ ℕ. Let next ∈ {0, …, q − 1}. Let write be a function from {0, …, 2} to *symbol*. Let shift be a function from {0, …, 2} to *direction*.

Together, these make the element of *action*(q) whose *next state* is next, whose *symbol written* is write and whose *head shift* is shift.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L66) · `OAI.MeanPayoff.Action`

## *configuration*

Let M be a *randomized three-tape machine*. Let control be an optional element of {0, …, (the *number of states* of M) − 1}. Let head be a function from {0, …, 2} to ℤ. Let tape be a function from {0, …, 2} and ℤ to *symbol*.

Together, these make the element of *configuration*(M) whose *control state* is control, whose *head positions* are head and whose *tape contents* are tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L76) · `OAI.MeanPayoff.Configuration`

## *head positions*

*head positions* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L78) · `OAI.MeanPayoff.Configuration.head` · field of `OAI.MeanPayoff.Configuration`

## *tape contents*

*tape contents* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L79) · `OAI.MeanPayoff.Configuration.tape` · field of `OAI.MeanPayoff.Configuration`

## *target vertex*

*target vertex* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L11) · `OAI.MeanPayoff.Game.head` · field of `OAI.MeanPayoff.Game`

## *number of edges*

*number of edges* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L9) · `OAI.MeanPayoff.Game.m` · field of `OAI.MeanPayoff.Game`

## *Max-owner flag*

*Max-owner flag* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L12) · `OAI.MeanPayoff.Game.maxOwner` · field of `OAI.MeanPayoff.Game`

## *game mk*

*game mk* is the constructor of *mean-payoff game*: the entry of *mean-payoff game* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L6) · `OAI.MeanPayoff.Game.mk` · constructor of `OAI.MeanPayoff.Game`

## *number of vertices*

*number of vertices* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L7) · `OAI.MeanPayoff.Game.n` · field of `OAI.MeanPayoff.Game`

## *source vertex*

*source vertex* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L10) · `OAI.MeanPayoff.Game.tail` · field of `OAI.MeanPayoff.Game`

## *weight*

*weight* is a field of *mean-payoff game*: the entry of *mean-payoff game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L13) · `OAI.MeanPayoff.Game.weight` · field of `OAI.MeanPayoff.Game`

## *machine mk*

*machine mk* is the constructor of *randomized three-tape machine*: the entry of *randomized three-tape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L71) · `OAI.MeanPayoff.Machine.mk` · constructor of `OAI.MeanPayoff.Machine`

## *start state*

*start state* is a field of *randomized three-tape machine*: the entry of *randomized three-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L73) · `OAI.MeanPayoff.Machine.start` · field of `OAI.MeanPayoff.Machine`

## *number of states*

*number of states* is a field of *randomized three-tape machine*: the entry of *randomized three-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L72) · `OAI.MeanPayoff.Machine.states` · field of `OAI.MeanPayoff.Machine`

## *transition*

*transition* is a field of *randomized three-tape machine*: the entry of *randomized three-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L74) · `OAI.MeanPayoff.Machine.transition` · field of `OAI.MeanPayoff.Machine`

## *symbol*

By definition, *symbols* are optional elements of Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L55) · `OAI.MeanPayoff.Symbol`

## *zero-threshold winning set*

Let G be a *mean-payoff game*. Let v ∈ {0, …, (the *number of vertices* of G) − 1}.

By definition, v is in the *zero-threshold winning set* of G if and only if the following holds.

There is an element σ of *history-dependent strategy*(G), depending only on G and v, with the following property.

Let τ be an element of *history-dependent strategy*(G).

Then 0 ≤ *mean payoff*(G, *play*(G, σ, τ, v)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L39) · `OAI.MeanPayoff.Winning`

## *signed self-delimiting code*

Let z ∈ ℤ.

By definition, *signed self-delimiting code*(z) = *list with head*((*true* if z < 0, and *false* otherwise), *self-delimiting code*(*absolute value*(z))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L46) · `OAI.MeanPayoff.encodeInt`

## *self-delimiting code*

Let n ∈ ℕ. Let bits be the *binary digits* of (n + 1).

Then *self-delimiting code*(n) = (*constant list*(*length*(bits), *true*) ++ [*false*]) ++ bits.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L42) · `OAI.MeanPayoff.encodeNat`

## *false-padded random bits*

Let T ∈ ℕ. Let bits be a function from {0, …, T − 1} to Bool. Let j ∈ ℕ.

By definition, *false-padded random bits*(bits, j) = (bits(⟨j⟩) if j < T, and *false* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L101) · `OAI.MeanPayoff.padBits`

## *configuration at step*

Let M be a *randomized three-tape machine*. Let code be a list of Booleans. Let random be a sequence of Booleans.

All of the following hold:
- *configuration at step*(M, code, random, 0) = *initial configuration*(M, code).
- *configuration at step*(M, code, random, t + 1) = *next configuration*(M, *configuration at step*(M, code, random, t), random(t)) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L97) · `OAI.MeanPayoff.run`

## *action mk*

*action mk* is the constructor of *action*: the entry of *action* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L66) · `OAI.MeanPayoff.Action.mk` · constructor of `OAI.MeanPayoff.Action`

## *next state*

*next state* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L67) · `OAI.MeanPayoff.Action.next` · field of `OAI.MeanPayoff.Action`

## *head shift*

*head shift* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L69) · `OAI.MeanPayoff.Action.shift` · field of `OAI.MeanPayoff.Action`

## *symbol written*

*symbol written* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L68) · `OAI.MeanPayoff.Action.write` · field of `OAI.MeanPayoff.Action`

## *configuration mk*

*configuration mk* is the constructor of *configuration*: the entry of *configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L76) · `OAI.MeanPayoff.Configuration.mk` · constructor of `OAI.MeanPayoff.Configuration`

## *direction*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *direction* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L57) · `OAI.MeanPayoff.Direction`

## *history-dependent strategy*

Let G be a *mean-payoff game*.

By definition, elements of *history-dependent strategy*(G) are functions from lists of elements of {0, …, (the *number of edges* of G) − 1} to ((v : {0, …, (the *number of vertices* of G) − 1}) → ↥{e ∈ {0, …, (the *number of edges* of G) − 1} : *source vertex*(G, e) = v}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L16) · `OAI.MeanPayoff.Strategy`

## *initial configuration*

Let M be a *randomized three-tape machine*. Let code be a list of Booleans.

By definition, *initial configuration*(M, code) = (the *configuration* whose *control state* is *some*(*start state*(M)), whose *head positions* are (the constant function 0) and whose *tape contents* are (k ↦ (j ↦ (*optional entry*(code, *nonnegative part*(j)) if k = 0 and 0 ≤ j, and *none* otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L81) · `OAI.MeanPayoff.initial`

## *mean payoff*

Let G be a *mean-payoff game*. Let π be a sequence of elements of {0, …, (the *number of edges* of G) − 1}.

By definition, *mean payoff*(G, π) = *limit inferior*((T ↦ (the sum of (*weight*(G, π(j)) : ℝ) over all j ∈ {0, 1, …, T − 1}) / (T : ℝ)), *filter at infinity*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L35) · `OAI.MeanPayoff.meanPayoff`

## *play*

*Setting A.* Let start ∈ {0, …, (the *number of vertices* of G) − 1}. Let t ∈ ℕ. Let p = *position and history*(G, σ, τ, start, t).

Then *play*(G, σ, τ, start, t) = *chosen edge*(G, σ, τ, (the first component of p), (the second component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L31) · `OAI.MeanPayoff.play`

## *next configuration*

Let M be a *randomized three-tape machine*. Let S be the *number of states* of M. Let c be an element of *configuration*(M). Let H = *head positions*(c). Let K = *tape contents*(c). Let bit be a Boolean.

Then *next configuration*(M, c, bit) = (c if *control state*(c) = *none*, and ((the *configuration* whose *control state* is *none*, whose *head positions* are H and whose *tape contents* are K) if *transition*(M, s, (k ↦ K(k, H(k))), bit) = *none*, and (the *configuration* whose *control state* is *some*(*next state*(a)), whose *head positions* are (k ↦ H(k) + *offset*(*head shift*(a, k))) and whose *tape contents* are (k ↦ (K(k) with H(k) sent to *symbol written*(a, k)))) if *transition*(M, s, (k ↦ K(k, H(k))), bit) = *some*(a)) if *control state*(c) = *some*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L86) · `OAI.MeanPayoff.step`

## *left*

*left* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L58) · `OAI.MeanPayoff.Direction.left` · constructor of `OAI.MeanPayoff.Direction`

## *offset*

*offset*(*left*) = −1 and *offset*(*stay*) = 0 and *offset*(*right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L61) · `OAI.MeanPayoff.Direction.offset`

## *right*

*right* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L58) · `OAI.MeanPayoff.Direction.right` · constructor of `OAI.MeanPayoff.Direction`

## *stay*

*stay* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L58) · `OAI.MeanPayoff.Direction.stay` · constructor of `OAI.MeanPayoff.Direction`

## *chosen edge*

*Setting A.* Let v ∈ {0, …, (the *number of vertices* of G) − 1}. Let history be a list of elements of {0, …, (the *number of edges* of G) − 1}.

By definition, *chosen edge*(G, σ, τ, v, history) = ((σ(history, v) : {0, …, (the *number of edges* of G) − 1}) if *Max-owner flag*(G, v) = *true*, and (τ(history, v) : {0, …, (the *number of edges* of G) − 1}) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L19) · `OAI.MeanPayoff.move`

## *position and history*

*Setting A.* Let start ∈ {0, …, (the *number of vertices* of G) − 1}.

All of the following hold:
- *position and history*(G, σ, τ, start, 0) = (start, []).
- *position and history*(G, σ, τ, start, t + 1) = (*target vertex*(G, *chosen edge*(G, σ, τ, (the first component of *position and history*(G, σ, τ, start, t)), (the second component of *position and history*(G, σ, τ, start, t)))), (the second component of *position and history*(G, σ, τ, start, t)) ++ [*chosen edge*(G, σ, τ, (the first component of *position and history*(G, σ, τ, start, t)), (the second component of *position and history*(G, σ, τ, start, t)))]) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RandomizedMeanPayoff.lean#L23) · `OAI.MeanPayoff.position`

## Labels

| Label | Lean constant |
|---|---|
| *Max-owner flag* | `OAI.MeanPayoff.Game.maxOwner` |
| *absolute value* | `Int.natAbs` |
| *action* | `OAI.MeanPayoff.Action` |
| *action mk* | `OAI.MeanPayoff.Action.mk` |
| *binary digits* | `Nat.bits` |
| *binary encoding* | `OAI.MeanPayoff.input` |
| *chosen edge* | `OAI.MeanPayoff.move` |
| *concatenation* | `List.flatten` |
| *configuration* | `OAI.MeanPayoff.Configuration` |
| *configuration at step* | `OAI.MeanPayoff.run` |
| *configuration mk* | `OAI.MeanPayoff.Configuration.mk` |
| *configuration reached* | `OAI.MeanPayoff.result` |
| *constant list* | `List.replicate` |
| *control state* | `OAI.MeanPayoff.Configuration.control` |
| *correct final configuration* | `OAI.MeanPayoff.CorrectOutput` |
| *direction* | `OAI.MeanPayoff.Direction` |
| *false* | `Bool.false` |
| *false-padded random bits* | `OAI.MeanPayoff.padBits` |
| *filter at infinity* | `Filter.atTop` |
| *game mk* | `OAI.MeanPayoff.Game.mk` |
| *head positions* | `OAI.MeanPayoff.Configuration.head` |
| *head shift* | `OAI.MeanPayoff.Action.shift` |
| *history-dependent strategy* | `OAI.MeanPayoff.Strategy` |
| *initial configuration* | `OAI.MeanPayoff.initial` |
| *left* | `OAI.MeanPayoff.Direction.left` |
| *length* | `List.length` |
| *limit inferior* | `Filter.liminf` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *machine mk* | `OAI.MeanPayoff.Machine.mk` |
| *mean payoff* | `OAI.MeanPayoff.meanPayoff` |
| *mean-payoff game* | `OAI.MeanPayoff.Game` |
| *next configuration* | `OAI.MeanPayoff.step` |
| *next state* | `OAI.MeanPayoff.Action.next` |
| *none* | `Option.none` |
| *nonnegative part* | `Int.toNat` |
| *number of edges* | `OAI.MeanPayoff.Game.m` |
| *number of states* | `OAI.MeanPayoff.Machine.states` |
| *number of vertices* | `OAI.MeanPayoff.Game.n` |
| *offset* | `OAI.MeanPayoff.Direction.offset` |
| *optional entry* | `GetElem?.getElem?` |
| *play* | `OAI.MeanPayoff.play` |
| *position and history* | `OAI.MeanPayoff.position` |
| *randomized quasipolynomial solvability of mean-payoff games* | `OAI.MeanPayoff.MainClaim` |
| *randomized three-tape machine* | `OAI.MeanPayoff.Machine` |
| *right* | `OAI.MeanPayoff.Direction.right` |
| *self-delimiting code* | `OAI.MeanPayoff.encodeNat` |
| *signed self-delimiting code* | `OAI.MeanPayoff.encodeInt` |
| *some* | `Option.some` |
| *source vertex* | `OAI.MeanPayoff.Game.tail` |
| *start state* | `OAI.MeanPayoff.Machine.start` |
| *stay* | `OAI.MeanPayoff.Direction.stay` |
| *symbol* | `OAI.MeanPayoff.Symbol` |
| *symbol written* | `OAI.MeanPayoff.Action.write` |
| *tape contents* | `OAI.MeanPayoff.Configuration.tape` |
| *target vertex* | `OAI.MeanPayoff.Game.head` |
| *transition* | `OAI.MeanPayoff.Machine.transition` |
| *true* | `Bool.true` |
| *weight* | `OAI.MeanPayoff.Game.weight` |
| *zero-threshold winning set* | `OAI.MeanPayoff.Winning` |
