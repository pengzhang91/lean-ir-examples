# Glossary · Exact derandomization of logarithmic space: L = RL = BPL (result 103)

Definitions of the labels in [the LogspaceEquality readings](../LogspaceEquality.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let q, w and h be natural numbers. Let M be an element of *machine*(q, w, h).

## *BPL*

By definition, *BPL* = (the set of *languages* A such that there are q, w, h ∈ ℕ and an element M of *machine*(q, w, h) such that M is *log-space* and there are c, k ∈ ℕ such that 0 < c and for every *word* x, M *halts* on x within *polynomial clock*(c, k, *length*(x)) steps and (if x ∈ A, then 2 / 3 ≤ *acceptance probability*(M, x, *polynomial clock*(c, k, *length*(x)))) and (if x ∉ A, then *acceptance probability*(M, x, *polynomial clock*(c, k, *length*(x))) ≤ 1 / 3)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L127) · `OAI.ExactDerandomization.BPL`

## *L*

By definition, *L* = (the set of *languages* A such that there are q, w, h ∈ ℕ and an element M of *machine*(q, w, h) such that M is *deterministic*, *log-space* and *decides* A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L115) · `OAI.ExactDerandomization.L`

## *RL*

By definition, *RL* = (the set of *languages* A such that there are q, w, h ∈ ℕ and an element M of *machine*(q, w, h) such that M is *log-space* and there are c, k ∈ ℕ such that 0 < c and for every *word* x, M *halts* on x within *polynomial clock*(c, k, *length*(x)) steps and (if x ∈ A, then 1 / 2 ≤ *acceptance probability*(M, x, *polynomial clock*(c, k, *length*(x)))) and (if x ∉ A, then *acceptance probability*(M, x, *polynomial clock*(c, k, *length*(x))) = 0)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L119) · `OAI.ExactDerandomization.RL`

## *language*

By definition, *languages* are sets of *words*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L10) · `OAI.ExactDerandomization.Language`

## *machine*

Let q, w and h be natural numbers. Let initialState ∈ {0, …, q}. Let output be a function from {0, …, q} to optional elements of Bool. Let transition be a function from {0, …, q}, ({0, …, h − 1} → *input symbol*), ({0, …, w − 1} → Bool) and Bool to *action*(q, w, h).

Together, these make the element of *machine*(q, w, h) whose *initial state* is initialState, whose *output* is output and whose *transition* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L45) · `OAI.ExactDerandomization.Machine`

## *decides*

*Setting A.* Let A be a *language*.

By definition, M *decides* A if and only if the following holds.

Let x be a *word*.

There are t ∈ ℕ and a Boolean b with the following properties:
- b = *true* if and only if x ∈ A.
- *output*(M, *state*(*configuration at step*(M, x, coins, t))) = *some*(b) for every *coin tape* coins.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L98) · `OAI.ExactDerandomization.Machine.Decides`

## *deterministic*

*Setting A.*

By definition, M is *deterministic* if and only if the following holds.

Let s ∈ {0, …, q}. Let i be a function from {0, …, h − 1} to *input symbol*. Let v be a function from {0, …, w − 1} to Bool.

Then *transition*(M, s, i, v, *false*) = *transition*(M, s, i, v, *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L92) · `OAI.ExactDerandomization.Machine.Deterministic`

## *halts*

*Setting A.* Let x be a *word*. Let t ∈ ℕ.

By definition, M *halts* on x within t steps if and only if the following holds.

Let coins be a *coin tape*.

Then there is a Boolean b such that *output*(M, *state*(*configuration at step*(M, x, coins, t))) = *some*(b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L95) · `OAI.ExactDerandomization.Machine.HaltsBy`

## *log-space*

*Setting A.*

By definition, M is *log-space* if and only if the following holds.

There is c ∈ ℕ with the following properties:
- 0 < c.
- Let x be a *word*. Let coins be a *coin tape*. Let t ∈ ℕ. Then *work cells visited*(M, x, coins, t) ≤ c · *ceiling logarithm*(2, *length*(x) + 2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L88) · `OAI.ExactDerandomization.Machine.LogSpace`

## *acceptance probability*

*Setting A.* Let x be a *word*. Let t ∈ ℕ.

By definition, *acceptance probability*(M, x, t) = (the number of functions bits from {0, …, t − 1} to Bool such that *output*(M, *state*(*configuration at step*(M, x, *zero-padded coin tape*(bits), t))) = *some*(*true*)) / 2<sup>t</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L106) · `OAI.ExactDerandomization.Machine.acceptanceProbability`

## *word*

By definition, *words* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L9) · `OAI.ExactDerandomization.Word`

## *polynomial clock*

Let c, k and n be natural numbers.

By definition, *polynomial clock*(c, k, n) = c · (n + 2)<sup>k</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L113) · `OAI.ExactDerandomization.polynomialClock`

## *action*

Let q, w and h be natural numbers. Let nextState ∈ {0, …, q}. Let write be a function from {0, …, w − 1} to Bool. Let workMove be a function from {0, …, w − 1} to *direction*. Let inputMove be a function from {0, …, h − 1} to *direction*.

Together, these make the element of *action*(q, w, h) whose *next state* is nextState, whose *written bits* are write, whose *work move* is workMove and whose *input move* is inputMove.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L39) · `OAI.ExactDerandomization.Action`

## *coin tape*

By definition, *coin tapes* are sequences of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L11) · `OAI.ExactDerandomization.CoinTape`

## *state*

*state* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L52) · `OAI.ExactDerandomization.Configuration.state` · field of `OAI.ExactDerandomization.Configuration`

## *input symbol*

All of the following hold:
- *left marker* is an *input symbol*.
- *bit*(b) is an *input symbol* for every Boolean b.
- *right marker* is an *input symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L17) · `OAI.ExactDerandomization.InputSymbol`

## *zero-padded coin tape*

Let t ∈ ℕ. Let bits be a function from {0, …, t − 1} to Bool. Let s ∈ ℕ.

By definition, *zero-padded coin tape*(bits, s) = (bits(⟨s⟩) if s < t, and *false* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L103) · `OAI.ExactDerandomization.Machine.extendCoins`

## *initial state*

*initial state* is a field of *machine*: the entry of *machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L46) · `OAI.ExactDerandomization.Machine.initialState` · field of `OAI.ExactDerandomization.Machine`

## *machine mk*

*machine mk* is the constructor of *machine*: the entry of *machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L45) · `OAI.ExactDerandomization.Machine.mk` · constructor of `OAI.ExactDerandomization.Machine`

## *output*

*output* is a field of *machine*: the entry of *machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L47) · `OAI.ExactDerandomization.Machine.output` · field of `OAI.ExactDerandomization.Machine`

## *configuration at step*

*Setting A.* Let x be a *word*. Let coins be a *coin tape*.

All of the following hold:
- *configuration at step*(M, x, coins, 0) = *initial configuration*(M, *length*(x)).
- *configuration at step*(M, x, coins, t + 1) = *next configuration*(M, x, coins(t), *configuration at step*(M, x, coins, t)) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L79) · `OAI.ExactDerandomization.Machine.run`

## *work cells visited*

*Setting A.* Let x be a *word*. Let coins be a *coin tape*. Let t ∈ ℕ.

By definition, *work cells visited*(M, x, coins, t) = (the sum of #*image*((s ↦ *work head positions*(*configuration at step*(M, x, coins, s), k)), {0, 1, …, t}) over all k ∈ {0, …, w − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L84) · `OAI.ExactDerandomization.Machine.spaceThrough`

## *transition*

*transition* is a field of *machine*: the entry of *machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L48) · `OAI.ExactDerandomization.Machine.transition` · field of `OAI.ExactDerandomization.Machine`

## *input move*

*input move* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L43) · `OAI.ExactDerandomization.Action.inputMove` · field of `OAI.ExactDerandomization.Action`

## *action mk*

*action mk* is the constructor of *action*: the entry of *action* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L39) · `OAI.ExactDerandomization.Action.mk` · constructor of `OAI.ExactDerandomization.Action`

## *next state*

*next state* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L40) · `OAI.ExactDerandomization.Action.nextState` · field of `OAI.ExactDerandomization.Action`

## *work move*

*work move* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L42) · `OAI.ExactDerandomization.Action.workMove` · field of `OAI.ExactDerandomization.Action`

## *written bits*

*written bits* is a field of *action*: the entry of *action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L41) · `OAI.ExactDerandomization.Action.write` · field of `OAI.ExactDerandomization.Action`

## *configuration*

Let q, w, h and n be natural numbers. Let state ∈ {0, …, q}. Let inputPos be a function from {0, …, h − 1} to {0, …, (n + 1)}. Let workPos be a function from {0, …, w − 1} to ℤ. Let work be a function from {0, …, w − 1} and ℤ to Bool.

Together, these make the element of *configuration*(q, w, h, n) whose *state* is state, whose *input head positions* are inputPos, whose *work head positions* are workPos and whose *work tape contents* are work.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L51) · `OAI.ExactDerandomization.Configuration`

## *input head positions*

*input head positions* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L53) · `OAI.ExactDerandomization.Configuration.inputPos` · field of `OAI.ExactDerandomization.Configuration`

## *work tape contents*

*work tape contents* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L55) · `OAI.ExactDerandomization.Configuration.work` · field of `OAI.ExactDerandomization.Configuration`

## *work head positions*

*work head positions* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L54) · `OAI.ExactDerandomization.Configuration.workPos` · field of `OAI.ExactDerandomization.Configuration`

## *direction*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *direction* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L13) · `OAI.ExactDerandomization.Direction`

## *bit*

Let b be a Boolean.

Then *bit*(b) is an *input symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L18) · `OAI.ExactDerandomization.InputSymbol.bit` · constructor of `OAI.ExactDerandomization.InputSymbol`

## *left marker*

*left marker* is an *input symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L18) · `OAI.ExactDerandomization.InputSymbol.leftMarker` · constructor of `OAI.ExactDerandomization.InputSymbol`

## *right marker*

*right marker* is an *input symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L18) · `OAI.ExactDerandomization.InputSymbol.rightMarker` · constructor of `OAI.ExactDerandomization.InputSymbol`

## *initial configuration*

*Setting A.* Let n ∈ ℕ.

By definition, *initial configuration*(M, n) = (the *configuration* whose *state* is *initial state*(M), whose *input head positions* are (the constant function ⟨0⟩), whose *work head positions* are (the constant function 0) and whose *work tape contents* are (the constant function (the constant function *false*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L61) · `OAI.ExactDerandomization.Machine.initial`

## *next configuration*

*Setting A.* Let x be a *word*. Let b be a Boolean. Let c be an element of *configuration*(q, w, h, *length*(x)). Let S = *state*(c). Let a = *transition*(M, S, (j ↦ *input tape symbol*(x, *input head positions*(c, j))), (k ↦ *work tape contents*(c, k, *work head positions*(c, k))), b).

Then *next configuration*(M, x, b, c) = (c if *output*(M, S) = *some*(b_1), and (the *configuration* whose *state* is *next state*(a), whose *input head positions* are (j ↦ *moved input position*(*input move*(a, j), *input head positions*(c, j))), whose *work head positions* are (k ↦ *moved position*(*work move*(a, k), *work head positions*(c, k))) and whose *work tape contents* are (k ↦ (*work tape contents*(c, k) with *work head positions*(c, k) sent to *written bits*(a, k)))) if *output*(M, S) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L67) · `OAI.ExactDerandomization.Machine.step`

## *configuration mk*

*configuration mk* is the constructor of *configuration*: the entry of *configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L51) · `OAI.ExactDerandomization.Configuration.mk` · constructor of `OAI.ExactDerandomization.Configuration`

## *left*

*left* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L14) · `OAI.ExactDerandomization.Direction.left` · constructor of `OAI.ExactDerandomization.Direction`

## *moved position*

Let z ∈ ℤ.

Then *moved position*(*left*, z) = z − 1, *moved position*(*stay*, z) = z and *moved position*(*right*, z) = z + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L21) · `OAI.ExactDerandomization.Direction.move`

## *moved input position*

Let n ∈ ℕ. Let i ∈ {0, …, (n + 1)}.

Then *moved input position*(*left*, i) = ⟨(i − 1)₊⟩, *moved input position*(*stay*, i) = i and *moved input position*(*right*, i) = ⟨min(i + 1, n + 1)⟩.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L27) · `OAI.ExactDerandomization.Direction.moveInput`

## *right*

*right* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L14) · `OAI.ExactDerandomization.Direction.right` · constructor of `OAI.ExactDerandomization.Direction`

## *stay*

*stay* is a *direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L14) · `OAI.ExactDerandomization.Direction.stay` · constructor of `OAI.ExactDerandomization.Direction`

## *input tape symbol*

Let x be a *word*. Let i ∈ {0, …, (*length*(x) + 1)}.

Then *input tape symbol*(x, i) = (*left marker* if i = 0, and otherwise (*bit*(b) if b is the entry of x at position (i − 1)₊, and *right marker* if x has no entry at position (i − 1)₊)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogspaceEquality.lean#L33) · `OAI.ExactDerandomization.readInput`

## Labels

| Label | Lean constant |
|---|---|
| *BPL* | `OAI.ExactDerandomization.BPL` |
| *L* | `OAI.ExactDerandomization.L` |
| *RL* | `OAI.ExactDerandomization.RL` |
| *acceptance probability* | `OAI.ExactDerandomization.Machine.acceptanceProbability` |
| *action* | `OAI.ExactDerandomization.Action` |
| *action mk* | `OAI.ExactDerandomization.Action.mk` |
| *bit* | `OAI.ExactDerandomization.InputSymbol.bit` |
| *ceiling logarithm* | `Nat.clog` |
| *coin tape* | `OAI.ExactDerandomization.CoinTape` |
| *configuration* | `OAI.ExactDerandomization.Configuration` |
| *configuration at step* | `OAI.ExactDerandomization.Machine.run` |
| *configuration mk* | `OAI.ExactDerandomization.Configuration.mk` |
| *decides* | `OAI.ExactDerandomization.Machine.Decides` |
| *deterministic* | `OAI.ExactDerandomization.Machine.Deterministic` |
| *direction* | `OAI.ExactDerandomization.Direction` |
| *false* | `Bool.false` |
| *halts* | `OAI.ExactDerandomization.Machine.HaltsBy` |
| *image* | `Finset.image` |
| *initial configuration* | `OAI.ExactDerandomization.Machine.initial` |
| *initial state* | `OAI.ExactDerandomization.Machine.initialState` |
| *input head positions* | `OAI.ExactDerandomization.Configuration.inputPos` |
| *input move* | `OAI.ExactDerandomization.Action.inputMove` |
| *input symbol* | `OAI.ExactDerandomization.InputSymbol` |
| *input tape symbol* | `OAI.ExactDerandomization.readInput` |
| *language* | `OAI.ExactDerandomization.Language` |
| *left* | `OAI.ExactDerandomization.Direction.left` |
| *left marker* | `OAI.ExactDerandomization.InputSymbol.leftMarker` |
| *length* | `List.length` |
| *log-space* | `OAI.ExactDerandomization.Machine.LogSpace` |
| *machine* | `OAI.ExactDerandomization.Machine` |
| *machine mk* | `OAI.ExactDerandomization.Machine.mk` |
| *moved input position* | `OAI.ExactDerandomization.Direction.moveInput` |
| *moved position* | `OAI.ExactDerandomization.Direction.move` |
| *next configuration* | `OAI.ExactDerandomization.Machine.step` |
| *next state* | `OAI.ExactDerandomization.Action.nextState` |
| *none* | `Option.none` |
| *output* | `OAI.ExactDerandomization.Machine.output` |
| *polynomial clock* | `OAI.ExactDerandomization.polynomialClock` |
| *right* | `OAI.ExactDerandomization.Direction.right` |
| *right marker* | `OAI.ExactDerandomization.InputSymbol.rightMarker` |
| *some* | `Option.some` |
| *state* | `OAI.ExactDerandomization.Configuration.state` |
| *stay* | `OAI.ExactDerandomization.Direction.stay` |
| *transition* | `OAI.ExactDerandomization.Machine.transition` |
| *true* | `Bool.true` |
| *word* | `OAI.ExactDerandomization.Word` |
| *work cells visited* | `OAI.ExactDerandomization.Machine.spaceThrough` |
| *work head positions* | `OAI.ExactDerandomization.Configuration.workPos` |
| *work move* | `OAI.ExactDerandomization.Action.workMove` |
| *work tape contents* | `OAI.ExactDerandomization.Configuration.work` |
| *written bits* | `OAI.ExactDerandomization.Action.write` |
| *zero-padded coin tape* | `OAI.ExactDerandomization.Machine.extendCoins` |
