# Glossary · The Exponential Time Hypothesis is False (result 378)

Definitions of the labels in [the SubexponentialSAT readings](../SubexponentialSAT.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let F be an element of *CNF*({0, …, n − 1}).

### Setting B

Let M be a *deterministic machine*. Let c be an element of *located configuration*(M).

### Setting C

Let V be a type. Assume that equality on V is decidable. Assume that V is *finite*. Let F be an element of *CNF*(V).

### Setting D

Let V be a type. Let a be an element of *assignment*(V).

## *canonical encoding*

*Setting A.*

By definition, *canonical encoding*(F) = *unary code*(n) ++ *clause encoding*(F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L76) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNF`

## *clause width at most*

Let V be a type. Let k ∈ ℕ. Let F be an element of *CNF*(V).

By definition, F has *clause width at most* k if and only if the following holds.

Let C ∈ F.

Then #C ≤ k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L38) · `OAI.Algorithms.SubexponentialSAT.SAT.WidthAtMost`

## *CNF*

Let V be a type.

By definition, elements of *CNF*(V) are finite sets of elements of *clause*(V).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L25) · `OAI.Algorithms.SubexponentialSAT.SAT.CNF`

## *configuration tape*

*configuration tape* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L105) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.tapes` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg`

## *control state*

*control state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L104) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.state` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg`

## *deterministic machine*

Let tapeCount and stateCount be natural numbers. Let inputTape ∈ {0, …, tapeCount − 1}. Let start ∈ {0, …, stateCount − 1}. Let scan be a function from {0, …, stateCount − 1} to {0, …, tapeCount − 1}. Let transition be a function from {0, …, stateCount − 1} and optional elements of Bool to (Bool ⊕ ({0, …, stateCount − 1} × *tape instruction*(the type (Option Bool)))).

Together, these make the *deterministic machine* whose *number of tapes* is tapeCount, whose *number of states* is stateCount, whose *input tape* is inputTape, whose *start state* is start, whose *scanned tape* is scan and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L92) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *encoding bit length*

*Setting A.*

By definition, *encoding bit length*(F) = *length*(*canonical encoding*(F)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L79) · `OAI.Algorithms.SubexponentialSAT.Encoding.formulaBitLength`

## *initial located configuration*

Let M be a *deterministic machine*. Let w be a list of Booleans.

By definition, *initial located configuration*(M, w) = (the *located configuration* whose *underlying configuration* is *initial configuration*(M, w), whose *head position* is (the constant function 0), whose *leftmost visited cell* is (the constant function 0) and whose *rightmost visited cell* is (i ↦ (*natural as integer*((*length*(w) − 1)₊) if i = *input tape*(M), and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L155) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedInit`

## *little-endian binary value*

All of the following hold:
- *little-endian binary value*([]) = 0.
- Let b be a Boolean. Let bs be a list of Booleans. Then *little-endian binary value*(*list with head*(b, bs)) = *bit value*(b) + 2 · *little-endian binary value*(bs).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L7) · `OAI.Algorithms.SubexponentialSAT.BinaryArithmetic.toNat`

## *located configuration*

Let M be a *deterministic machine*. Let config be an element of *machine configuration*(M). Let position, lower and upper be functions from {0, …, *number of tapes*(M) − 1} to ℤ.

Together, these make the element of *located configuration*(M) whose *underlying configuration* is config, whose *head position* is position, whose *leftmost visited cell* is lower and whose *rightmost visited cell* is upper.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L149) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *monitored step*

*Setting B.*

By definition, *monitored step*(M, c) = (*some*(*monitored update*(c, x)) if *next configuration*(M, *underlying configuration*(c)) = *some*(x), and *none* if *next configuration*(M, *underlying configuration*(c)) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L184) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedStep`

## *number of satisfying assignments*

*Setting C.*

By definition, *number of satisfying assignments*(F) = #*satisfying assignments*(F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L47) · `OAI.Algorithms.SubexponentialSAT.SAT.count`

## *number of tapes*

*number of tapes* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L93) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.tapeCount` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *reached*

Let α be a type. Let step be a function from α to optional elements of α.

All of the following hold:
- a is *reached* from a in exactly 0 steps of step for every element a of α.
- Let n ∈ ℕ. Let a, b and c be elements of α. Suppose that step(a) = *some*(b). Suppose that c is *reached* from b in exactly n steps of step. Then c is *reached* from a in exactly n + 1 steps of step.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L87) · `OAI.Algorithms.SubexponentialSAT.Computation.Trace`

## *running-time bound*

Let constant and exponentConstant be real numbers. Let degree, inputBits and numVars be natural numbers.

By definition, *running-time bound*(constant, exponentConstant, degree, inputBits, numVars) = constant · (inputBits + 1)<sup>degree</sup> · 2<sup>exponentConstant · *subexponential scale*(numVars)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L136) · `OAI.Algorithms.SubexponentialSAT.SqrtLog.Statement.runtimeBound`

## *underlying configuration*

*underlying configuration* is a field of *located configuration*: the entry of *located configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L150) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.config` · field of `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *visited cell count*

*Setting B.*

By definition, *visited cell count*(c) = (the sum of *nonnegative part*(*rightmost visited cell*(c, i) − *leftmost visited cell*(c, i) + 1) over all i ∈ {0, …, *number of tapes*(M) − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L188) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.visitedSpace`

## *bit value*

Let b be a Boolean.

By definition, *bit value*(b) = (1 if b = *true*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L5) · `OAI.Algorithms.SubexponentialSAT.BinaryArithmetic.bitVal`

## *machine configuration*

Let M be a *deterministic machine*. Let state be an element of Bool ⊕ {0, …, *number of states*(M) − 1}. Let tapes be a function from {0, …, *number of tapes*(M) − 1} to *Turing tape*(the type (Option Bool)).

Together, these make the element of *machine configuration*(M) whose *control state* is state and whose *configuration tape* is tapes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L103) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg`

## *initial configuration*

Let M be a *deterministic machine*. Let w be a list of Booleans.

By definition, *initial configuration*(M, w) = (the *machine configuration* whose *control state* is *right injection*(*start state*(M)) and whose *configuration tape* is (k ↦ (*tape holding*((the list of *some*(x) for the entries x of w)) if k = *input tape*(M), and *tape holding*([]) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L121) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.init`

## *input tape*

*input tape* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L95) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.inputTape` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *machine constructor*

*machine constructor* is the constructor of *deterministic machine*: the entry of *deterministic machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L92) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.mk` · constructor of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *scanned tape*

*scanned tape* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L97) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.scan` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *start state*

*start state* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L96) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.start` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *number of states*

*number of states* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L94) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.stateCount` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *next configuration*

Let M be a *deterministic machine*. Let S = *number of states*(M). Let c be an element of *machine configuration*(M). Let T = *configuration tape*(c).

Then *next configuration*(M, c) = (*none* if *control state*(c) = *left injection*(b), and (*some*((the *machine configuration* whose *control state* is *left injection*(answer) and whose *configuration tape* is T)) if *transition function*(M, q, *head symbol*(T(*scanned tape*(M, q)))) = *left injection*(answer), and *some*((the *machine configuration* whose *control state* is *right injection*(q') and whose *configuration tape* is (T with *scanned tape*(M, q) sent to (*tape after moving*(direction, T(*scanned tape*(M, q))) if action = *move instruction*(direction), and *tape after writing*(symbol, T(*scanned tape*(M, q))) if action = *write instruction*(symbol))))) if *transition function*(M, q, *head symbol*(T(*scanned tape*(M, q)))) = *right injection*((q', action))) if *control state*(c) = *right injection*(q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L107) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.step`

## *transition function*

*transition function* is a field of *deterministic machine*: the entry of *deterministic machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L98) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.transition` · field of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine`

## *clause encoding*

*Setting A.*

By definition, *clause encoding*(F) = *list encoding*(*list encoding*(*unary code*), *sorted clause codes*(F)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L73) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNFBody`

## *unary code*

Let n ∈ ℕ.

By definition, *unary code*(n) = *constant list*(n, *true*) ++ [*false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L55) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeNat`

## *clause*

Let V be a type.

By definition, elements of *clause*(V) are finite sets of elements of *literal*(V).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L24) · `OAI.Algorithms.SubexponentialSAT.SAT.Clause`

## *satisfying assignments*

*Setting C.*

By definition, *satisfying assignments*(F) = {a ∈ *full set* : *formula value*(a, F) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L44) · `OAI.Algorithms.SubexponentialSAT.SAT.satisfyingAssignments`

## *subexponential scale*

Let n ∈ ℕ. Let L = *natural logarithm*(n + 16).

By definition, *subexponential scale*(n) = n · *natural logarithm*(L)<sup>2</sup> / √L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L132) · `OAI.Algorithms.SubexponentialSAT.SqrtLog.Statement.runtimeScale`

## *leftmost visited cell*

*leftmost visited cell* is a field of *located configuration*: the entry of *located configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L152) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.lower` · field of `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *located configuration constructor*

*located configuration constructor* is the constructor of *located configuration*: the entry of *located configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L149) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.mk` · constructor of `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *monitored update*

*Setting B.* Let P = *head position*(c). Let L = *leftmost visited cell*(c). Let U = *rightmost visited cell*(c). Let config be an element of *machine configuration*(M).

By definition, *monitored update*(c, config) = *combined function*((the constant function (the *located configuration* whose *underlying configuration* is config, whose *head position* is P, whose *leftmost visited cell* is L and whose *rightmost visited cell* is U)), (q ↦ *combined function*((the constant function (the *located configuration* whose *underlying configuration* is config, whose *head position* is P, whose *leftmost visited cell* is L and whose *rightmost visited cell* is U)), ((targetAction₁, targetAction₂) ↦ the *located configuration* whose *underlying configuration* is config, whose *head position* is (P with *scanned tape*(M, q) sent to P(*scanned tape*(M, q)) + *head displacement*(targetAction₂)), whose *leftmost visited cell* is (L with *scanned tape*(M, q) sent to min(L(*scanned tape*(M, q)), P(*scanned tape*(M, q)) + *head displacement*(targetAction₂))) and whose *rightmost visited cell* is (U with *scanned tape*(M, q) sent to max(U(*scanned tape*(M, q)), P(*scanned tape*(M, q)) + *head displacement*(targetAction₂)))), *transition function*(M, q, *head symbol*(*configuration tape*(*underlying configuration*(c), *scanned tape*(M, q)))))), *control state*(*underlying configuration*(c))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L166) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.monitor`

## *head position*

*head position* is a field of *located configuration*: the entry of *located configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L151) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.position` · field of `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *rightmost visited cell*

*rightmost visited cell* is a field of *located configuration*: the entry of *located configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L153) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.upper` · field of `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg`

## *configuration constructor*

*configuration constructor* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L103) · `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.mk` · constructor of `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg`

## *sorted clause codes*

*Setting A.*

By definition, *sorted clause codes*(F) = *sorted list*(*image*(*clause code list*, F), (l ↦ the property l_1 ↦ l ≤ l_1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L70) · `OAI.Algorithms.SubexponentialSAT.Encoding.cnfNumbers`

## *list encoding*

Let α be a type. Let enc be a function from α to lists of Booleans.

All of the following hold:
- *list encoding*(enc, []) = [*false*].
- Let a be an element of α. Let as be a word over α. Then *list encoding*(enc, *list with head*(a, as)) = *list with head*(*true*, *framed bit string*(enc(a)) ++ *list encoding*(enc, as)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L60) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeList`

## *formula value*

*Setting D.* Let F be an element of *CNF*(V).

By definition, *formula value*(a, F) = *true* exactly when (*clause value*(a, C) = *true* for every C ∈ F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L35) · `OAI.Algorithms.SubexponentialSAT.SAT.CNF.eval`

## *literal*

Let V be a type. Let variable be an element of V. Let positive be a Boolean.

Together, these make the element of *literal*(V) whose *underlying variable* is variable and whose *polarity* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L19) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *head displacement*

All of the following hold:
- *head displacement*(*move instruction*(*left direction*)) = −1.
- *head displacement*(*move instruction*(*right direction*)) = 1.
- *head displacement*(*write instruction*(a)) = 0 for every optional element a of Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L161) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.headDisplacement`

## *clause code list*

Let n ∈ ℕ. Let C be an element of *clause*({0, …, n − 1}).

By definition, *clause code list*(C) = *sorted list*(*image*(*literal code*, C), (x ↦ the property x_1 ↦ x ≤ x_1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L67) · `OAI.Algorithms.SubexponentialSAT.Encoding.clauseNumbers`

## *framed bit string*

Let bits be a list of Booleans.

By definition, *framed bit string*(bits) = *right fold*((b ↦ (rest ↦ *list with head*(*true*, *list with head*(b, rest)))), [*false*], bits).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L57) · `OAI.Algorithms.SubexponentialSAT.Encoding.frame`

## *assignment*

Let V be a type.

By definition, elements of *assignment*(V) are functions from V to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L17) · `OAI.Algorithms.SubexponentialSAT.SAT.Assignment`

## *clause value*

*Setting D.* Let C be an element of *clause*(V).

By definition, *clause value*(a, C) = *true* exactly when (there is l ∈ C such that *literal value*(a, l) = *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L32) · `OAI.Algorithms.SubexponentialSAT.SAT.Clause.eval`

## *literal constructor*

*literal constructor* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L19) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.mk` · constructor of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *polarity*

*polarity* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L21) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.positive` · field of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *underlying variable*

*underlying variable* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L20) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.variable` · field of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *literal code*

Let n ∈ ℕ. Let l be an element of *literal*({0, …, n − 1}).

By definition, *literal code*(l) = 2 · *underlying variable*(l) + (1 if *polarity*(l) = *true*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L64) · `OAI.Algorithms.SubexponentialSAT.Encoding.literalCode`

## *literal value*

*Setting D.* Let l be an element of *literal*(V).

By definition, *literal value*(a, l) = *equality test*(a(*underlying variable*(l)), *polarity*(l)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L29) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.eval`

## Labels

| Label | Lean constant |
|---|---|
| *CNF* | `OAI.Algorithms.SubexponentialSAT.SAT.CNF` |
| *Turing tape* | `Turing.Tape` |
| *assignment* | `OAI.Algorithms.SubexponentialSAT.SAT.Assignment` |
| *bit value* | `OAI.Algorithms.SubexponentialSAT.BinaryArithmetic.bitVal` |
| *canonical encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNF` |
| *clause* | `OAI.Algorithms.SubexponentialSAT.SAT.Clause` |
| *clause code list* | `OAI.Algorithms.SubexponentialSAT.Encoding.clauseNumbers` |
| *clause encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNFBody` |
| *clause value* | `OAI.Algorithms.SubexponentialSAT.SAT.Clause.eval` |
| *clause width at most* | `OAI.Algorithms.SubexponentialSAT.SAT.WidthAtMost` |
| *combined function* | `Sum.elim` |
| *configuration constructor* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.mk` |
| *configuration tape* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.tapes` |
| *constant list* | `List.replicate` |
| *control state* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.state` |
| *deterministic machine* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine` |
| *encoding bit length* | `OAI.Algorithms.SubexponentialSAT.Encoding.formulaBitLength` |
| *equality test* | `BEq.beq` |
| *false* | `Bool.false` |
| *finite* | `Fintype` |
| *formula value* | `OAI.Algorithms.SubexponentialSAT.SAT.CNF.eval` |
| *framed bit string* | `OAI.Algorithms.SubexponentialSAT.Encoding.frame` |
| *full set* | `Finset.univ` |
| *head displacement* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.headDisplacement` |
| *head position* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.position` |
| *head symbol* | `Turing.Tape.head` |
| *image* | `Finset.image` |
| *initial configuration* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.init` |
| *initial located configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedInit` |
| *input tape* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.inputTape` |
| *left direction* | `Turing.Dir.left` |
| *left injection* | `Sum.inl` |
| *leftmost visited cell* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.lower` |
| *length* | `List.length` |
| *list encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeList` |
| *list with head* | `List.cons` |
| *literal* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal` |
| *literal code* | `OAI.Algorithms.SubexponentialSAT.Encoding.literalCode` |
| *literal constructor* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.mk` |
| *literal value* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.eval` |
| *little-endian binary value* | `OAI.Algorithms.SubexponentialSAT.BinaryArithmetic.toNat` |
| *located configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg` |
| *located configuration constructor* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.mk` |
| *machine configuration* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg` |
| *machine constructor* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.mk` |
| *monitored step* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedStep` |
| *monitored update* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.monitor` |
| *move instruction* | `Turing.TM0.Stmt.move` |
| *natural as integer* | `Int.ofNat` |
| *natural logarithm* | `Real.log` |
| *next configuration* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.step` |
| *none* | `Option.none` |
| *nonnegative part* | `Int.toNat` |
| *number of satisfying assignments* | `OAI.Algorithms.SubexponentialSAT.SAT.count` |
| *number of states* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.stateCount` |
| *number of tapes* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.tapeCount` |
| *polarity* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.positive` |
| *reached* | `OAI.Algorithms.SubexponentialSAT.Computation.Trace` |
| *right direction* | `Turing.Dir.right` |
| *right fold* | `List.foldr` |
| *right injection* | `Sum.inr` |
| *rightmost visited cell* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.upper` |
| *running-time bound* | `OAI.Algorithms.SubexponentialSAT.SqrtLog.Statement.runtimeBound` |
| *satisfying assignments* | `OAI.Algorithms.SubexponentialSAT.SAT.satisfyingAssignments` |
| *scanned tape* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.scan` |
| *some* | `Option.some` |
| *sorted clause codes* | `OAI.Algorithms.SubexponentialSAT.Encoding.cnfNumbers` |
| *sorted list* | `Finset.sort` |
| *start state* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.start` |
| *subexponential scale* | `OAI.Algorithms.SubexponentialSAT.SqrtLog.Statement.runtimeScale` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after writing* | `Turing.Tape.write` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tape instruction* | `Turing.TM0.Stmt` |
| *transition function* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.transition` |
| *true* | `Bool.true` |
| *unary code* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeNat` |
| *underlying configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.config` |
| *underlying variable* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.variable` |
| *visited cell count* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.visitedSpace` |
| *write instruction* | `Turing.TM0.Stmt.write` |
