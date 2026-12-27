# Glossary · Optimal-order randomized k-server on arbitrary metrics (result 110)

Definitions of the labels in [the UniformKServer readings](../UniformKServer.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and k be natural numbers. Let M be a *bit machine*. Let c and e be natural numbers. Let d be an element of *rational metric*(n). Let s be an element of *server configuration*(n, k).

### Setting B

Let n and k be natural numbers. Let d be an element of *rational metric*(n).

### Setting C

Let M be a *bit machine*. Let s be an element of *machine state*(M).

## *existence of a uniform randomized bit algorithm for k-server*

By definition, *existence of a uniform randomized bit algorithm for k-server* holds if and only if the following holds.

There are a *bit machine* M, c ∈ ℕ, e ∈ ℕ and C ∈ ℝ with the following properties:
- 0 < c.
- 0 < C.
- Let n and k be natural numbers. Suppose that 3 ≤ n. Suppose that 2 ≤ k. Suppose that k < n. Let d be an element of *rational metric*(n). Let s be an element of *server configuration*(n, k). Let K = *state after preprocessing*(M, c, e, d, s). Let L = *length*(*instance encoding*(d, s)). All of the following hold:
  - *yielded flag*(K) = *true*.
  - Let t ∈ ℕ. Let z be an element of *machine state*(M). Suppose that *reachable*(M, c, e, d, s, t, z). Let r ∈ {0, …, n − 1}. Let bits be a function from {0, …, *per-request budget*(c, e, L, t + 1) − 1} to Bool. Let z' = *state after request*(M, c, e, L, t + 1, z, r, bits). Then *yielded flag*(z') = *true* and *output value*(z') < k.
  - There is B ∈ ℝ with the following properties:
    - 0 ≤ B.
    - *expected movement*(M, c, e, L, d, 0, K, s, w) ≤ C · *natural logarithm*(k + 1)<sup>2</sup> · *offline optimum*(d, s, w) + B for every list w of elements of {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L179) · `OAI.UniformKServer.UniformAlgorithmClaim`

## *bit machine*

Let controls and tapes be natural numbers. Let start ∈ {0, …, controls − 1}. Let transition be a function from {0, …, controls − 1}, optional elements of Bool, ({0, …, tapes − 1} → (Option Bool)) and Bool to *bit action*(controls, tapes).

Together, these make the *bit machine* whose *number of control states* is controls, whose *number of work tapes* is tapes, whose *start state* is start and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L72) · `OAI.UniformKServer.BitMachine`

## *server configuration*

Let n and k be natural numbers.

By definition, elements of *server configuration*(n, k) are functions from {0, …, k − 1} to {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L19) · `OAI.UniformKServer.Configuration`

## *machine state*

Let M be a *bit machine*. Let control ∈ {0, …, *number of control states*(M) − 1}. Let w be a *bit tape*. Let work be a function from {0, …, *number of work tapes*(M) − 1} to *bit tape*. Let outputRev be a list of Booleans. Let yielded be a Boolean.

Together, these make the element of *machine state*(M) whose *control state* is control, whose *input bit tape* is w, whose *work tapes* are work, whose *reversed output* is outputRev and whose *yielded flag* is yielded.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L79) · `OAI.UniformKServer.MachineState`

## *yielded flag*

*yielded flag* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L84) · `OAI.UniformKServer.MachineState.yielded` · field of `OAI.UniformKServer.MachineState`

## *rational metric*

Let n ∈ ℕ. Let distance be a function from {0, …, n − 1} and {0, …, n − 1} to ℚ.

Suppose that for all elements of {0, …, n − 1} x and y, 0 ≤ distance(x, y). Suppose that for all elements of {0, …, n − 1} x and y, distance(x, y) = 0 if and only if x = y. Suppose that for all elements of {0, …, n − 1} x and y, distance(x, y) = distance(y, x). Suppose that for all elements of {0, …, n − 1} x, y and z, distance(x, z) ≤ distance(x, y) + distance(y, z).

Together, these make the element of *rational metric*(n) whose *rational distance* is distance.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L12) · `OAI.UniformKServer.RationalMetric`

## *reachable*

*Setting A.*

All of the following hold:
- `boot`: *reachable*(M, c, e, d, s, 0, *state after preprocessing*(M, c, e, d, s)).
- `next`: Let t ∈ ℕ. Let z be an element of *machine state*(M). Suppose that *reachable*(M, c, e, d, s, t, z). Let r ∈ {0, …, n − 1}. Let bits be a function from {0, …, *per-request budget*(c, e, *length*(*instance encoding*(d, s)), t + 1) − 1} to Bool. Then *reachable*(M, c, e, d, s, t + 1, *state after request*(M, c, e, *length*(*instance encoding*(d, s)), t + 1, z, r, bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L151) · `OAI.UniformKServer.Reachable`

## *state after preprocessing*

*Setting A.* Let I = *instance encoding*(d, s).

By definition, *state after preprocessing*(M, c, e, d, s) = *state after running*(M, *initial machine state*(M, I), *constant list*(*polynomial budget*(c, e, *length*(I)), *false*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L141) · `OAI.UniformKServer.boot`

## *instance encoding*

*Setting B.* Let s be an element of *server configuration*(n, k).

By definition, *instance encoding*(d, s) = ((*self-delimiting code*(n) ++ *self-delimiting code*(k)) ++ *concatenation*(*list of values*((x ↦ *concatenation*(*list of values*((y ↦ *self-delimiting rational code*(*rational distance*(d, x, y))))))))) ++ *concatenation*(*list of values*((j ∈ {0, …, k − 1} ↦ *self-delimiting code*(s(j) + 1)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L121) · `OAI.UniformKServer.instanceCode`

## *expected movement*

Let n and k be natural numbers. Let M be a *bit machine*. Let c, e and L be natural numbers. Let d be an element of *rational metric*(n).

Suppose that 0 < k.

Let x ∈ ℕ. Let m be an element of *machine state*(M). Let x_1 be an element of *server configuration*(n, k).

All of the following hold:
- *expected movement*(M, c, e, L, d, x, m, x_1, []) = 0.
- Let r ∈ {0, …, n − 1}. Let w be a list of elements of {0, …, n − 1}. Then *expected movement*(M, c, e, L, d, x, m, x_1, *list with head*(r, w)) = (the sum of (*real value*(*rational distance*(d, x_1(*selected server*(k, *state after request*(M, c, e, L, x + 1, m, r, bits))), r)) + *expected movement*(M, c, e, L, d, x + 1, *state after request*(M, c, e, L, x + 1, m, r, bits), *configuration after move*(x_1, r, *selected server*(k, *state after request*(M, c, e, L, x + 1, m, r, bits))), w)) over all functions bits from {0, …, *per-request budget*(c, e, L, x + 1) − 1} to Bool) / 2<sup>*per-request budget*(c, e, L, x + 1)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L167) · `OAI.UniformKServer.machineExpectedCost`

## *offline optimum*

*Setting B.* Let s be an element of *server configuration*(n, k). Let w be a list of elements of {0, …, n − 1}.

By definition, *offline optimum*(d, s, w) = the *infimum* of {c ∈ ℝ : there is an element h of *serving history*(n, k) such that (the list of (the first component of y) for the entries y of h) = w and c = *cost of serving history*(d, s, h)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L30) · `OAI.UniformKServer.offlineCost`

## *output value*

*Setting C.*

By definition, *output value*(s) = *binary value*(*reverse*(*reversed output*(s))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L131) · `OAI.UniformKServer.outputValue`

## *per-request budget*

Let c, e, L and t be natural numbers.

By definition, *per-request budget*(c, e, L, t) = *polynomial budget*(c, e, L + *ceiling logarithm*(2, t + 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L138) · `OAI.UniformKServer.requestBudget`

## *state after request*

Let n ∈ ℕ. Let M be a *bit machine*. Let c, e, L and t be natural numbers. Let s be an element of *machine state*(M). Let r ∈ {0, …, n − 1}. Let coins be a function from {0, …, *per-request budget*(c, e, L, t) − 1} to Bool.

By definition, *state after request*(M, c, e, L, t, s, r, coins) = *state after running*(M, *state with new input*(M, s, *self-delimiting code*(r + 1)), *list of values*(coins)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L146) · `OAI.UniformKServer.requestStep`

## *bit action*

Let q and m be natural numbers. Let control ∈ {0, …, q − 1}. Let inputMove be a *head move*. Let write be a function from {0, …, m − 1} to optional elements of Bool. Let workMove be a function from {0, …, m − 1} to *head move*. Let emit be an optional element of Bool. Let yield be a Boolean.

Together, these make the element of *bit action*(q, m) whose *next control state* is control, whose *input head move* is inputMove, whose *work tape write* is write, whose *work head move* is workMove, whose *emitted bit* is emit and whose *yield flag* is yield.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L64) · `OAI.UniformKServer.BitAction`

## *number of control states*

*number of control states* is a field of *bit machine*: the entry of *bit machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L73) · `OAI.UniformKServer.BitMachine.controls` · field of `OAI.UniformKServer.BitMachine`

## *initial machine state*

Let M be a *bit machine*. Let w be a list of Booleans.

By definition, *initial machine state*(M, w) = (the *machine state* whose *control state* is *start state*(M), whose *input bit tape* is *bit tape holding*(w), whose *work tapes* are (the constant function *blank tape*), whose *reversed output* is [] and whose *yielded flag* is *false*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L88) · `OAI.UniformKServer.BitMachine.initial`

## *state with new input*

*Setting C.* Let w be a list of Booleans.

By definition, *state with new input*(M, s, w) = (the *machine state* whose *control state* is *control state*(s), whose *input bit tape* is *bit tape holding*(w), whose *work tapes* are *work tapes*(s), whose *reversed output* is [] and whose *yielded flag* is *false*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L105) · `OAI.UniformKServer.BitMachine.install`

## *bit machine mk*

*bit machine mk* is the constructor of *bit machine*: the entry of *bit machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L72) · `OAI.UniformKServer.BitMachine.mk` · constructor of `OAI.UniformKServer.BitMachine`

## *state after running*

*Setting C.* Let coins be a list of Booleans.

By definition, *state after running*(M, s, coins) = *left fold*(*state after one step*(M), s, coins).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L102) · `OAI.UniformKServer.BitMachine.run`

## *start state*

*start state* is a field of *bit machine*: the entry of *bit machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L75) · `OAI.UniformKServer.BitMachine.start` · field of `OAI.UniformKServer.BitMachine`

## *number of work tapes*

*number of work tapes* is a field of *bit machine*: the entry of *bit machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L74) · `OAI.UniformKServer.BitMachine.tapes` · field of `OAI.UniformKServer.BitMachine`

## *transition function*

*transition function* is a field of *bit machine*: the entry of *bit machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L76) · `OAI.UniformKServer.BitMachine.transition` · field of `OAI.UniformKServer.BitMachine`

## *bit tape*

Let left be a list of optional elements of Bool. Let head be an optional element of Bool. Let right be a list of optional elements of Bool.

Together, these make the *bit tape* whose *left part* is left, whose *scanned cell* is head and whose *right part* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L39) · `OAI.UniformKServer.BitTape`

## *serving history*

Let n and k be natural numbers.

By definition, elements of *serving history*(n, k) are lists of pairs in {0, …, n − 1} × {0, …, k − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L20) · `OAI.UniformKServer.History`

## *control state*

*control state* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L80) · `OAI.UniformKServer.MachineState.control` · field of `OAI.UniformKServer.MachineState`

## *input bit tape*

*input bit tape* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L81) · `OAI.UniformKServer.MachineState.input` · field of `OAI.UniformKServer.MachineState`

## *machine state mk*

*machine state mk* is the constructor of *machine state*: the entry of *machine state* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L79) · `OAI.UniformKServer.MachineState.mk` · constructor of `OAI.UniformKServer.MachineState`

## *reversed output*

*reversed output* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L83) · `OAI.UniformKServer.MachineState.outputRev` · field of `OAI.UniformKServer.MachineState`

## *work tapes*

*work tapes* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L82) · `OAI.UniformKServer.MachineState.work` · field of `OAI.UniformKServer.MachineState`

## *rational distance*

*rational distance* is a field of *rational metric*: the entry of *rational metric* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L13) · `OAI.UniformKServer.RationalMetric.distance` · field of `OAI.UniformKServer.RationalMetric`

## *rational metric mk*

*rational metric mk* is the constructor of *rational metric*: the entry of *rational metric* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L12) · `OAI.UniformKServer.RationalMetric.mk` · constructor of `OAI.UniformKServer.RationalMetric`

## *binary value*

All of the following hold:
- *binary value*([]) = 0.
- Let b be a Boolean. Let bs be a list of Booleans. Then *binary value*(*list with head*(b, bs)) = (1 if b = *true*, and 0 otherwise) + 2 · *binary value*(bs).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L127) · `OAI.UniformKServer.bitValue`

## *cost of serving history*

*Setting B.* Let x be an element of *server configuration*(n, k).

All of the following hold:
- *cost of serving history*(d, x, []) = 0.
- Let r ∈ {0, …, n − 1}. Let j ∈ {0, …, k − 1}. Let h be a list of pairs in {0, …, n − 1} × {0, …, k − 1}. Then *cost of serving history*(d, x, *list with head*((r, j), h)) = *real value*(*rational distance*(d, x(j), r)) + *cost of serving history*(d, *configuration after move*(x, r, j), h).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L25) · `OAI.UniformKServer.costAlong`

## *self-delimiting code*

Let a ∈ ℕ.

By definition, *self-delimiting code*(a) = (*constant list*(*length*(the *binary digits* of a), *true*) ++ [*false*]) ++ (the *binary digits* of a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L112) · `OAI.UniformKServer.natCode`

## *polynomial budget*

Let c, e and x be natural numbers.

By definition, *polynomial budget*(c, e, x) = c · (x + 1)<sup>e</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L134) · `OAI.UniformKServer.polynomialBudget`

## *self-delimiting rational code*

Let a ∈ ℚ.

By definition, *self-delimiting rational code*(a) = *list with head*((*true* if the *numerator* of a < 0, and *false* otherwise), *self-delimiting code*(*absolute value*(the *numerator* of a)) ++ *self-delimiting code*(the *denominator* of a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L118) · `OAI.UniformKServer.rationalCode`

## *selected server*

Let M be a *bit machine*. Let k ∈ ℕ.

Suppose that 0 < k, and call this assumption hk.

Let s be an element of *machine state*(M).

By definition, *selected server*(k, hk, s) = *bounded index*(*output value*(s) mod k, *range proof*(hk, s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L161) · `OAI.UniformKServer.selectedLabel`

## *configuration after move*

Let n and k be natural numbers. Let s be an element of *server configuration*(n, k). Let r ∈ {0, …, n − 1}. Let j ∈ {0, …, k − 1}.

By definition, *configuration after move*(s, r, j) = (s with j sent to r).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L22) · `OAI.UniformKServer.serve`

## *next control state*

*next control state* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L65) · `OAI.UniformKServer.BitAction.control` · field of `OAI.UniformKServer.BitAction`

## *emitted bit*

*emitted bit* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L69) · `OAI.UniformKServer.BitAction.emit` · field of `OAI.UniformKServer.BitAction`

## *input head move*

*input head move* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L66) · `OAI.UniformKServer.BitAction.inputMove` · field of `OAI.UniformKServer.BitAction`

## *bit action mk*

*bit action mk* is the constructor of *bit action*: the entry of *bit action* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L64) · `OAI.UniformKServer.BitAction.mk` · constructor of `OAI.UniformKServer.BitAction`

## *work head move*

*work head move* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L68) · `OAI.UniformKServer.BitAction.workMove` · field of `OAI.UniformKServer.BitAction`

## *work tape write*

*work tape write* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L67) · `OAI.UniformKServer.BitAction.write` · field of `OAI.UniformKServer.BitAction`

## *yield flag*

*yield flag* is a field of *bit action*: the entry of *bit action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L70) · `OAI.UniformKServer.BitAction.yield` · field of `OAI.UniformKServer.BitAction`

## *state after one step*

*Setting C.* Let coin be a Boolean. Let a = *transition function*(M, *control state*(s), *scanned cell*(*input bit tape*(s)), (i ↦ *scanned cell*(*work tapes*(s, i))), coin).

Then *state after one step*(M, s, coin) = (s if *yielded flag*(s) = *true*, and (the *machine state* whose *control state* is *next control state*(a), whose *input bit tape* is *shifted bit tape*(*input bit tape*(s), *input head move*(a)), whose *work tapes* are (i ↦ *shifted bit tape*((the *bit tape* whose *left part* is *left part*(*work tapes*(s, i)), whose *scanned cell* is *work tape write*(a, i) and whose *right part* is *right part*(*work tapes*(s, i))), *work head move*(a, i))), whose *reversed output* is (*reversed output*(s) if *emitted bit*(a) = *none*, and *list with head*(b, *reversed output*(s)) if *emitted bit*(a) = *some*(b)) and whose *yielded flag* is *yield flag*(a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L91) · `OAI.UniformKServer.BitMachine.step`

## *blank tape*

By definition, *blank tape* = (the *bit tape* whose *left part* is [], whose *scanned cell* is *none* and whose *right part* is []).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L46) · `OAI.UniformKServer.BitTape.blank`

## *scanned cell*

*scanned cell* is a field of *bit tape*: the entry of *bit tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L41) · `OAI.UniformKServer.BitTape.head` · field of `OAI.UniformKServer.BitTape`

## *left part*

*left part* is a field of *bit tape*: the entry of *bit tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L40) · `OAI.UniformKServer.BitTape.left` · field of `OAI.UniformKServer.BitTape`

## *bit tape mk*

*bit tape mk* is the constructor of *bit tape*: the entry of *bit tape* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L39) · `OAI.UniformKServer.BitTape.mk` · constructor of `OAI.UniformKServer.BitTape`

## *bit tape holding*

All of the following hold:
- *bit tape holding*([]) = *blank tape*.
- Let b be a Boolean. Let bs be a list of Booleans. Then *bit tape holding*(*list with head*(b, bs)) = (the *bit tape* whose *left part* is [], whose *scanned cell* is *some*(b) and whose *right part* is (the list of *some*(x) for the entries x of bs)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L48) · `OAI.UniformKServer.BitTape.ofWord`

## *right part*

*right part* is a field of *bit tape*: the entry of *bit tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L42) · `OAI.UniformKServer.BitTape.right` · field of `OAI.UniformKServer.BitTape`

## *head move*

All of the following hold:
- x ∈ [*move left*, *stay*, *move right*] for every *head move* x.
- *move left* ≠ *stay*.
- *move left* ≠ *move right*.
- *stay* ≠ *move right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L35) · `OAI.UniformKServer.HeadMove`

## *shifted bit tape*

Let T be a *bit tape*. Let R = *right part*(T). Let H = *scanned cell*(T). Let K = *left part*(T).

Then *shifted bit tape*(T, *stay*) = T, *shifted bit tape*(T, *move left*) = ((the *bit tape* whose *left part* is [], whose *scanned cell* is *none* and whose *right part* is *list with head*(H, R)) if K = [], and (the *bit tape* whose *left part* is K', whose *scanned cell* is a and whose *right part* is *list with head*(H, R)) if K = *list with head*(a, K')) and *shifted bit tape*(T, *move right*) = ((the *bit tape* whose *left part* is *list with head*(H, K), whose *scanned cell* is *none* and whose *right part* is []) if R = [], and (the *bit tape* whose *left part* is *list with head*(H, K), whose *scanned cell* is a and whose *right part* is K') if R = *list with head*(a, K')).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L53) · `OAI.UniformKServer.BitTape.shift`

## *move left*

*move left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L36) · `OAI.UniformKServer.HeadMove.left` · constructor of `OAI.UniformKServer.HeadMove`

## *move right*

*move right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L36) · `OAI.UniformKServer.HeadMove.right` · constructor of `OAI.UniformKServer.HeadMove`

## *stay*

*stay* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformKServer.lean#L36) · `OAI.UniformKServer.HeadMove.stay` · constructor of `OAI.UniformKServer.HeadMove`

## Labels

| Label | Lean constant |
|---|---|
| *absolute value* | `Int.natAbs` |
| *binary digits* | `Nat.bits` |
| *binary value* | `OAI.UniformKServer.bitValue` |
| *bit action* | `OAI.UniformKServer.BitAction` |
| *bit action mk* | `OAI.UniformKServer.BitAction.mk` |
| *bit machine* | `OAI.UniformKServer.BitMachine` |
| *bit machine mk* | `OAI.UniformKServer.BitMachine.mk` |
| *bit tape* | `OAI.UniformKServer.BitTape` |
| *bit tape holding* | `OAI.UniformKServer.BitTape.ofWord` |
| *bit tape mk* | `OAI.UniformKServer.BitTape.mk` |
| *blank tape* | `OAI.UniformKServer.BitTape.blank` |
| *bounded index* | `Fin.mk` |
| *ceiling logarithm* | `Nat.clog` |
| *concatenation* | `List.flatten` |
| *configuration after move* | `OAI.UniformKServer.serve` |
| *constant list* | `List.replicate` |
| *control state* | `OAI.UniformKServer.MachineState.control` |
| *cost of serving history* | `OAI.UniformKServer.costAlong` |
| *denominator* | `Rat.den` |
| *emitted bit* | `OAI.UniformKServer.BitAction.emit` |
| *existence of a uniform randomized bit algorithm for k-server* | `OAI.UniformKServer.UniformAlgorithmClaim` |
| *expected movement* | `OAI.UniformKServer.machineExpectedCost` |
| *false* | `Bool.false` |
| *head move* | `OAI.UniformKServer.HeadMove` |
| *infimum* | `InfSet.sInf` |
| *initial machine state* | `OAI.UniformKServer.BitMachine.initial` |
| *input bit tape* | `OAI.UniformKServer.MachineState.input` |
| *input head move* | `OAI.UniformKServer.BitAction.inputMove` |
| *instance encoding* | `OAI.UniformKServer.instanceCode` |
| *left fold* | `List.foldl` |
| *left part* | `OAI.UniformKServer.BitTape.left` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *machine state* | `OAI.UniformKServer.MachineState` |
| *machine state mk* | `OAI.UniformKServer.MachineState.mk` |
| *move left* | `OAI.UniformKServer.HeadMove.left` |
| *move right* | `OAI.UniformKServer.HeadMove.right` |
| *natural logarithm* | `Real.log` |
| *next control state* | `OAI.UniformKServer.BitAction.control` |
| *none* | `Option.none` |
| *number of control states* | `OAI.UniformKServer.BitMachine.controls` |
| *number of work tapes* | `OAI.UniformKServer.BitMachine.tapes` |
| *numerator* | `Rat.num` |
| *offline optimum* | `OAI.UniformKServer.offlineCost` |
| *output value* | `OAI.UniformKServer.outputValue` |
| *per-request budget* | `OAI.UniformKServer.requestBudget` |
| *polynomial budget* | `OAI.UniformKServer.polynomialBudget` |
| *range proof* | `OAI.UniformKServer.selectedLabel._proof_1` |
| *rational distance* | `OAI.UniformKServer.RationalMetric.distance` |
| *rational metric* | `OAI.UniformKServer.RationalMetric` |
| *rational metric mk* | `OAI.UniformKServer.RationalMetric.mk` |
| *reachable* | `OAI.UniformKServer.Reachable` |
| *real value* | `Rat.cast` |
| *reverse* | `List.reverse` |
| *reversed output* | `OAI.UniformKServer.MachineState.outputRev` |
| *right part* | `OAI.UniformKServer.BitTape.right` |
| *scanned cell* | `OAI.UniformKServer.BitTape.head` |
| *selected server* | `OAI.UniformKServer.selectedLabel` |
| *self-delimiting code* | `OAI.UniformKServer.natCode` |
| *self-delimiting rational code* | `OAI.UniformKServer.rationalCode` |
| *server configuration* | `OAI.UniformKServer.Configuration` |
| *serving history* | `OAI.UniformKServer.History` |
| *shifted bit tape* | `OAI.UniformKServer.BitTape.shift` |
| *some* | `Option.some` |
| *start state* | `OAI.UniformKServer.BitMachine.start` |
| *state after one step* | `OAI.UniformKServer.BitMachine.step` |
| *state after preprocessing* | `OAI.UniformKServer.boot` |
| *state after request* | `OAI.UniformKServer.requestStep` |
| *state after running* | `OAI.UniformKServer.BitMachine.run` |
| *state with new input* | `OAI.UniformKServer.BitMachine.install` |
| *stay* | `OAI.UniformKServer.HeadMove.stay` |
| *transition function* | `OAI.UniformKServer.BitMachine.transition` |
| *true* | `Bool.true` |
| *work head move* | `OAI.UniformKServer.BitAction.workMove` |
| *work tape write* | `OAI.UniformKServer.BitAction.write` |
| *work tapes* | `OAI.UniformKServer.MachineState.work` |
| *yield flag* | `OAI.UniformKServer.BitAction.yield` |
| *yielded flag* | `OAI.UniformKServer.MachineState.yielded` |
