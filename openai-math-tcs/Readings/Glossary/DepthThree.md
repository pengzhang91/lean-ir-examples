# Glossary · Beyond the square-root exponent for depth-three circuits (result 112)

Definitions of the labels in [the DepthThree readings](../DepthThree.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let V be a type. Let C be an element of *depth-three circuit*(V).

### Setting B

Let K, Γ and Q be types in universes uK, uGamma and uQ, respectively. Assume that Γ is *inhabited*.

## *circuit size*

*Setting A.*

By definition, the *circuit size* of C = *number of bottom gates*(C) + *number of middle gates*(C) + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L48) · `OAI.DepthThreeLowerBound.Circuit3.gateCount`

## *computes*

*Setting A.* Let f be a function from *Boolean cube*(V) to Bool.

By definition, C *computes* f if and only if the following holds.

Let x be an element of *Boolean cube*(V).

Then *circuit output*(C, x) = f(x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L59) · `OAI.DepthThreeLowerBound.Circuit3.Computes`

## *depth-three circuit*

Let V be a type. Let bottomCount and middleCount be natural numbers. Let bottom be a function from {0, …, bottomCount − 1} to *clause*(V). Let middle be a function from {0, …, middleCount − 1} to finite sets of elements of {0, …, bottomCount − 1}. Let top be a finite set of elements of {0, …, middleCount − 1}.

Together, these make the element of *depth-three circuit*(V) whose *number of bottom gates* is bottomCount, whose *number of middle gates* is middleCount, whose *bottom gate* is bottom, whose *middle gate* is middle and whose *top gate* is top.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L39) · `OAI.DepthThreeLowerBound.Circuit3`

## *deterministic multitape machine*

Let K be a finite type with decidable equality. Let inputTape be an element of K. Let Γ be a finite type that is *inhabited*. Let Q be a finite type. Let initialState be an element of Q. Let inputSymbol be a function from Bool to Γ.

Suppose that inputSymbol is injective. Suppose that inputSymbol(b) ≠ *default element* for every Boolean b.

Let code be an element of *multi-tape transition table*(K, Γ, Q). Let accept be a function from Q to Bool.

Together, these make the *deterministic multitape machine* whose *tape index set* is K, whose *input tape* is inputTape, whose *tape alphabet* is Γ, whose *state set* is Q, whose *initial state* is initialState, whose *input symbol* is inputSymbol, whose *transition table* is code and whose *acceptance value* is accept.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L92) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *halts with answer*

Let M be a *deterministic multitape machine*. Let w be a list of Booleans. Let y be a Boolean. Let T ∈ ℕ.

By definition, M *halts with answer* y on w within T steps if and only if the following holds.

There is k ∈ ℕ with the following properties:
- k ≤ T.
- There is an element c of *configuration of machine*(M) such that *iterated step*(*step function*(M), k, *some*(*start configuration*(M, w))) = *some*(c) and *step function*(M, c) = *none* and *acceptance value*(M, *current state*(c)) = y.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L127) · `OAI.DepthThreeLowerBound.MultiTapeHaltsIn`

## *bottom gate*

*bottom gate* is a field of *depth-three circuit*: the entry of *depth-three circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L42) · `OAI.DepthThreeLowerBound.Circuit3.bottom` · field of `OAI.DepthThreeLowerBound.Circuit3`

## *number of bottom gates*

*number of bottom gates* is a field of *depth-three circuit*: the entry of *depth-three circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L40) · `OAI.DepthThreeLowerBound.Circuit3.bottomCount` · field of `OAI.DepthThreeLowerBound.Circuit3`

## *circuit output*

*Setting A.* Let x be an element of *Boolean cube*(V).

By definition, *circuit output*(C, x) = *true* exactly when (there is j ∈ *top gate*(C) such that *middle gate output*(C, j, x) = *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L55) · `OAI.DepthThreeLowerBound.Circuit3.eval`

## *middle gate*

*middle gate* is a field of *depth-three circuit*: the entry of *depth-three circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L43) · `OAI.DepthThreeLowerBound.Circuit3.middle` · field of `OAI.DepthThreeLowerBound.Circuit3`

## *number of middle gates*

*number of middle gates* is a field of *depth-three circuit*: the entry of *depth-three circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L41) · `OAI.DepthThreeLowerBound.Circuit3.middleCount` · field of `OAI.DepthThreeLowerBound.Circuit3`

## *circuit 3 mk*

*circuit 3 mk* is the constructor of *depth-three circuit*: the entry of *depth-three circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L39) · `OAI.DepthThreeLowerBound.Circuit3.mk` · constructor of `OAI.DepthThreeLowerBound.Circuit3`

## *top gate*

*top gate* is a field of *depth-three circuit*: the entry of *depth-three circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L44) · `OAI.DepthThreeLowerBound.Circuit3.top` · field of `OAI.DepthThreeLowerBound.Circuit3`

## *Boolean cube*

Let V be a type.

By definition, elements of *Boolean cube*(V) are functions from V to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L9) · `OAI.DepthThreeLowerBound.Cube`

## *configuration of machine*

Let M be a *deterministic multitape machine*.

By definition, elements of *configuration of machine*(M) are elements of *multi-tape configuration*(*tape index set*(M), *tape alphabet*(M), *state set*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L115) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Cfg`

## *tape index set*

*tape index set* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L93) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.K` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *state set*

*state set* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L100) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Q` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *acceptance value*

*acceptance value* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L107) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.accept` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *transition table*

*transition table* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L106) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.code` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *start configuration*

Let M be a *deterministic multitape machine*. Let w be a list of Booleans.

By definition, *start configuration*(M, w) = (the *multi-tape configuration* whose *current state* is *initial state*(M) and whose *tape contents* are (k ↦ (*tape holding*((the list of *input symbol*(M, x) for the entries x of w)) if k = *input tape*(M), and *tape holding*([]) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L120) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.init`

## *initial state*

*initial state* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L102) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.initialState` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *input symbol*

*input symbol* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L103) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputSymbol` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *input tape*

*input tape* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L96) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputTape` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *finite multi tape machine mk*

*finite multi tape machine mk* is the constructor of *deterministic multitape machine*: the entry of *deterministic multitape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L92) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.mk` · constructor of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *step function*

Let M be a *deterministic multitape machine*.

By definition, *step function*(M) = *next multi-tape configuration*(*transition table*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L117) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.step`

## *tape alphabet*

*tape alphabet* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L97) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Γ` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *current state*

*current state* is a field of *multi-tape configuration*: the entry of *multi-tape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L77) · `OAI.DepthThreeLowerBound.MultiTapeCfg.q` · field of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *multi-tape transition table*

Let K, Γ and Q be types in universes uK, uGamma and uQ, respectively.

By definition, elements of *multi-tape transition table*(K, Γ, Q) are functions from Q and (K → Γ) to optional elements of (Q × (K → Γ) × (K → *head move*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L80) · `OAI.DepthThreeLowerBound.MultiTapeCode`

## *clause*

Let V be a type.

By definition, elements of *clause*(V) are lists of elements of *gate input*(V).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L21) · `OAI.DepthThreeLowerBound.RawClause`

## *iterated step*

Let S be a type. Let step be a function from S to optional elements of S. Let n ∈ ℕ. Let c be an optional element of S.

By definition, *iterated step*(step, n, c) = ((oc ↦ *optional application*(oc, step)) applied n times to c).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L63) · `OAI.DepthThreeLowerBound.runSteps`

## *middle gate output*

*Setting A.* Let j ∈ {0, …, *number of middle gates*(C) − 1}. Let x be an element of *Boolean cube*(V).

By definition, *middle gate output*(C, j, x) = *true* exactly when (*clause value*(*bottom gate*(C, i), x) = *true* for every i ∈ *middle gate*(C, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L50) · `OAI.DepthThreeLowerBound.Circuit3.middleEval`

## *gate input*

Let V be a type.

By definition, elements of *gate input*(V) are elements of *literal*(V) ⊕ Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L20) · `OAI.DepthThreeLowerBound.GateInput`

## *head move*

All of the following hold:
- x ∈ [*move left*, *stay put*, *move right*] for every *head move* x.
- *move left* ≠ *stay put*.
- *move left* ≠ *move right*.
- *stay put* ≠ *move right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L66) · `OAI.DepthThreeLowerBound.HeadMove`

## *multi-tape configuration*

*Setting B.* Let q be an element of Q. Let tapes be a function from K to *Turing tape*(Γ).

Together, these make the element of *multi-tape configuration*(K, Γ, Q) whose *current state* is q and whose *tape contents* are tapes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L76) · `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *tape contents*

*tape contents* is a field of *multi-tape configuration*: the entry of *multi-tape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L78) · `OAI.DepthThreeLowerBound.MultiTapeCfg.tapes` · field of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *next multi-tape configuration*

*Setting B.* Let code be an element of *multi-tape transition table*(K, Γ, Q). Let c be an element of *multi-tape configuration*(K, Γ, Q).

By definition, *next multi-tape configuration*(code, c) = (*some*(*updated configuration*(c, (the first component of x), (the first component of (the second component of x)), (the second component of (the second component of x)))) if code(*current state*(c), (k ↦ *head symbol*(*tape contents*(c, k)))) = *some*(x), and *none* if code(*current state*(c), (k ↦ *head symbol*(*tape contents*(c, k)))) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L87) · `OAI.DepthThreeLowerBound.multiTapeStep`

## *move left*

*move left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L67) · `OAI.DepthThreeLowerBound.HeadMove.left` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *move right*

*move right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L69) · `OAI.DepthThreeLowerBound.HeadMove.right` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *stay put*

*stay put* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L68) · `OAI.DepthThreeLowerBound.HeadMove.stay` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *literal*

Let V be a type.

By definition, elements of *literal*(V) are pairs in V × Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L10) · `OAI.DepthThreeLowerBound.Literal`

## *multi tape cfg mk*

*multi tape cfg mk* is the constructor of *multi-tape configuration*: the entry of *multi-tape configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L76) · `OAI.DepthThreeLowerBound.MultiTapeCfg.mk` · constructor of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *clause value*

Let V be a type. Let C be an element of *clause*(V). Let x be an element of *Boolean cube*(V).

By definition, *clause value*(C, x) = *true* exactly when (there is l ∈ C such that *gate input value*(l, x) = *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L33) · `OAI.DepthThreeLowerBound.RawClause.eval`

## *updated configuration*

*Setting B.* Let c be an element of *multi-tape configuration*(K, Γ, Q). Let q be an element of Q. Let writes be a function from K to Γ. Let moves be a function from K to *head move*.

By definition, *updated configuration*(c, q, writes, moves) = (the *multi-tape configuration* whose *current state* is q and whose *tape contents* are (k ↦ *tape after head move*(moves(k), *tape after writing*(writes(k), *tape contents*(c, k))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L83) · `OAI.DepthThreeLowerBound.multiTapeUpdate`

## *gate input value*

Let V be a type. Let x be an element of *Boolean cube*(V).

All of the following hold:
- *gate input value*(*left injection*(l), x) = *literal value*(l, x) for every element l of *literal*(V).
- *gate input value*(*right injection*(b), x) = b for every Boolean b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L25) · `OAI.DepthThreeLowerBound.GateInput.eval`

## *tape after head move*

Let Γ be a type that is *inhabited*. Let t be an element of *Turing tape*(Γ).

Then *tape after head move*(*move left*, t) = *tape after moving*(*left direction*, t), *tape after head move*(*stay put*, t) = t and *tape after head move*(*move right*, t) = *tape after moving*(*right direction*, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L71) · `OAI.DepthThreeLowerBound.HeadMove.apply`

## *literal value*

Let V be a type. Let l be an element of *literal*(V). Let x be an element of *Boolean cube*(V).

By definition, *literal value*(l, x) = *true* exactly when x((the first component of l)) = (the second component of l).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthThree.lean#L16) · `OAI.DepthThreeLowerBound.Literal.eval`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean cube* | `OAI.DepthThreeLowerBound.Cube` |
| *Turing tape* | `Turing.Tape` |
| *acceptance value* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.accept` |
| *bottom gate* | `OAI.DepthThreeLowerBound.Circuit3.bottom` |
| *circuit 3 mk* | `OAI.DepthThreeLowerBound.Circuit3.mk` |
| *circuit output* | `OAI.DepthThreeLowerBound.Circuit3.eval` |
| *circuit size* | `OAI.DepthThreeLowerBound.Circuit3.gateCount` |
| *clause* | `OAI.DepthThreeLowerBound.RawClause` |
| *clause value* | `OAI.DepthThreeLowerBound.RawClause.eval` |
| *computes* | `OAI.DepthThreeLowerBound.Circuit3.Computes` |
| *configuration of machine* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Cfg` |
| *current state* | `OAI.DepthThreeLowerBound.MultiTapeCfg.q` |
| *default element* | `Inhabited.default` |
| *depth-three circuit* | `OAI.DepthThreeLowerBound.Circuit3` |
| *deterministic multitape machine* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine` |
| *finite multi tape machine mk* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.mk` |
| *gate input* | `OAI.DepthThreeLowerBound.GateInput` |
| *gate input value* | `OAI.DepthThreeLowerBound.GateInput.eval` |
| *halts with answer* | `OAI.DepthThreeLowerBound.MultiTapeHaltsIn` |
| *head move* | `OAI.DepthThreeLowerBound.HeadMove` |
| *head symbol* | `Turing.Tape.head` |
| *inhabited* | `Inhabited` |
| *initial state* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.initialState` |
| *input symbol* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputSymbol` |
| *input tape* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputTape` |
| *iterated step* | `OAI.DepthThreeLowerBound.runSteps` |
| *left direction* | `Turing.Dir.left` |
| *left injection* | `Sum.inl` |
| *literal* | `OAI.DepthThreeLowerBound.Literal` |
| *literal value* | `OAI.DepthThreeLowerBound.Literal.eval` |
| *middle gate* | `OAI.DepthThreeLowerBound.Circuit3.middle` |
| *middle gate output* | `OAI.DepthThreeLowerBound.Circuit3.middleEval` |
| *move left* | `OAI.DepthThreeLowerBound.HeadMove.left` |
| *move right* | `OAI.DepthThreeLowerBound.HeadMove.right` |
| *multi tape cfg mk* | `OAI.DepthThreeLowerBound.MultiTapeCfg.mk` |
| *multi-tape configuration* | `OAI.DepthThreeLowerBound.MultiTapeCfg` |
| *multi-tape transition table* | `OAI.DepthThreeLowerBound.MultiTapeCode` |
| *next multi-tape configuration* | `OAI.DepthThreeLowerBound.multiTapeStep` |
| *none* | `Option.none` |
| *number of bottom gates* | `OAI.DepthThreeLowerBound.Circuit3.bottomCount` |
| *number of middle gates* | `OAI.DepthThreeLowerBound.Circuit3.middleCount` |
| *optional application* | `Option.bind` |
| *right direction* | `Turing.Dir.right` |
| *right injection* | `Sum.inr` |
| *some* | `Option.some` |
| *start configuration* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.init` |
| *state set* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Q` |
| *stay put* | `OAI.DepthThreeLowerBound.HeadMove.stay` |
| *step function* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.step` |
| *tape after head move* | `OAI.DepthThreeLowerBound.HeadMove.apply` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after writing* | `Turing.Tape.write` |
| *tape alphabet* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Γ` |
| *tape contents* | `OAI.DepthThreeLowerBound.MultiTapeCfg.tapes` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tape index set* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.K` |
| *top gate* | `OAI.DepthThreeLowerBound.Circuit3.top` |
| *transition table* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.code` |
| *true* | `Bool.true` |
| *updated configuration* | `OAI.DepthThreeLowerBound.multiTapeUpdate` |
