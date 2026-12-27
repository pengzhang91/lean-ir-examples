# Glossary · Integer multiplication below n log n (result 109)

Definitions of the labels in [the NearSquareRootMultiplication readings](../NearSquareRootMultiplication.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A, Q and I be types. Let m be an element of *transition function*(A, Q, I).

## *multiplication with near-square-root logarithmic overhead and linear space*

By definition, *multiplication with near-square-root logarithmic overhead and linear space* holds if and only if the following holds.

There are types A, Q and I with the following property. A is *finite*; call this fact h. Q is *finite*; call this fact h_1. I is *finite*; call this fact h_2.

There are a function bit from Bool to A, an element sep of A, an element blank of A, an element inp of I, an element out of I, an element start of Q, an element m of *transition function*(A, Q, I), a sequence W of natural numbers and S ∈ ℕ with the following property.

Let K = *standard initial configuration*(start, inp, bit, sep, blank).

All of the following hold:
- bit is injective.
- Let b be a Boolean. Then bit(b) ≠ sep and bit(b) ≠ blank.
- sep ≠ blank.
- There is a sequence δ of real numbers with the following property. δ *tends to* the *neighbourhood filter* of 0 along *filter at infinity* and for all sufficiently large n ∈ ℕ, W(n) ≤ n · (1 + *natural logarithm*(n))<sup>1 / 2 + δ(n)</sup>.
- Let n ∈ ℕ. Suppose that 0 < n. Then W(n) is the *greatest element* of *halting times*(m, K, n).
- Let n ∈ ℕ. Suppose that 0 < n. Let x and y be lists of Booleans. Suppose that x has length n. Suppose that y has length n. Let init = K(x, y). There are t ∈ ℕ, an element finish of *machine configuration*(A, Q, I) and a list z of Booleans with the following properties:
  - init *leads to* finish in t steps of *next configuration*(m).
  - *next configuration*(m, finish) = *none*.
  - *tape*(finish, out) *contains exactly* (the list of bit(u) for the entries u of z) with blank symbol blank.
  - z has length 2 · n.
  - *binary value*(z) = *binary value*(x) · *binary value*(y).
  - m from init *visits at most* S · n cells in t steps.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L104) · `OAI.Computability.NearSquareRoot.UniformWorstCaseSpec`

## *sub-n-log-n multiplication time bound*

By definition, *sub-n-log-n multiplication time bound* holds if and only if the following holds.

There are types A, Q and I with the following property. A is *finite*; call this fact h. Q is *finite*; call this fact h_1. I is *finite*; call this fact h_2.

There are a function bit from Bool to A, an element sep of A, an element blank of A, an element inp of I, an element out of I, an element start of Q, an element m of *transition function*(A, Q, I) and C ∈ ℕ with the following properties:
- bit is injective.
- Let b be a Boolean. Then bit(b) ≠ blank and bit(b) ≠ sep.
- sep ≠ blank.
- Let n ∈ ℕ. Suppose that 0 < n. Let x and y be lists of Booleans. Suppose that x has length n. Suppose that y has length n. Then there are an element finish of *machine configuration*(A, Q, I), t ∈ ℕ and a list z of Booleans with the following properties:
  - There is a function initTape from I to *head-centred tape*(A) with the following properties:
    - initTape(inp) = *tape loaded with*(blank, ((the list of bit(u) for the entries u of x) ++ [sep]) ++ (the list of bit(v) for the entries v of y)).
    - Let i be an element of I. Suppose that i ≠ inp. Then initTape(i) = *tape loaded with*(blank, []).
    - (the *machine configuration* whose *control state* is start and whose *tape* is initTape) *leads to* finish in t steps of *next configuration*(m).
  - *next configuration*(m, finish) = *none*.
  - *tape*(finish, out) *contains exactly* (the list of bit(w) for the entries w of z) with blank symbol blank.
  - z has length 2 · n.
  - *binary value*(z) = *binary value*(x) · *binary value*(y).
  - In ℝ, t ≤ C · n · max(1, *ceiling logarithm*(2, n))<sup>(1 : ℝ) − ((2 : ℝ)⁻¹)<sup>182</sup></sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L129) · `OAI.Computability.IntegerMultiplication.Goal`

## *machine configuration*

Let A, Q and I be types. Let pc be an element of Q. Let tape be a function from I to *head-centred tape*(A).

Together, these make the element of *machine configuration*(A, Q, I) whose *control state* is pc and whose *tape* is tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L58) · `OAI.Computability.IntegerMultiplication.TM.Config`

## *control state*

*control state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L59) · `OAI.Computability.IntegerMultiplication.TM.Config.pc` · field of `OAI.Computability.IntegerMultiplication.TM.Config`

## *tape*

*tape* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L60) · `OAI.Computability.IntegerMultiplication.TM.Config.tape` · field of `OAI.Computability.IntegerMultiplication.TM.Config`

## *transition function*

Let A, Q and I be types.

By definition, elements of *transition function*(A, Q, I) are functions from Q and (I → A) to optional elements of (Q × (I → (A × *head movement*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L62) · `OAI.Computability.IntegerMultiplication.TM.Rule`

## *head-centred tape*

Let A be a type. Let pos ∈ ℤ. Let view be a function from ℤ to A.

Together, these make the element of *head-centred tape*(A) whose *head position* is pos and whose *view from head* is view.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L34) · `OAI.Computability.IntegerMultiplication.TM.Tape`

## *tape loaded with*

Let A be a type. Let blank be an element of A. Let s be a word over A.

Then *tape loaded with*(blank, s) = (the *head-centred tape* whose *head position* is 0 and whose *view from head* is (i ↦ ((x if x is the entry of s at position n, and blank if s has no entry at position n) if i = *natural as integer*(n), and blank if i = *negated successor*(x)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L49) · `OAI.Computability.IntegerMultiplication.TM.Tape.loaded`

## *next configuration*

*Setting A.* Let x be an element of *machine configuration*(A, Q, I).

Then *next configuration*(m, x) = (*some*(((the *machine configuration* whose *control state* is q and whose *tape* is (i ↦ *tape after write and move*(o(i), *tape*(x, i)))), where y = (q, o))) if m(*control state*(x), (i ↦ *view from head*(*tape*(x, i), 0))) = *some*(y), and *none* if m(*control state*(x), (i ↦ *view from head*(*tape*(x, i), 0))) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L64) · `OAI.Computability.IntegerMultiplication.TM.advance`

## *contains exactly*

Let A be a type. Let blank be an element of A. Let s be a word over A. Let T be an element of *head-centred tape*(A).

By definition, T *contains exactly* s with blank symbol blank if and only if *symbol at cell*(T) = *symbol at cell*(*tape loaded with*(blank, s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L68) · `OAI.Computability.IntegerMultiplication.TM.whole`

## *leads to*

Let X be a type. Let step be a function from X to optional elements of X.

All of the following hold:
- x *leads to* x in 0 steps of step for every element x of X.
- Let x, y and z be elements of X. Let n ∈ ℕ. Suppose that step(x) = *some*(y). Suppose that y *leads to* z in n steps of step. Then x *leads to* z in 1 + n steps of step.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L15) · `OAI.Computability.IntegerMultiplication.Trace`

## *binary value*

Let s be a list of Booleans.

By definition, *binary value*(s) = *left fold*((v ↦ (b ↦ 2 · v + *zero-one value*(b))), 0, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L78) · `OAI.Computability.IntegerMultiplication.bitValue`

## *visits at most*

*Setting A.* Let init be an element of *machine configuration*(A, Q, I). Let T and S be natural numbers.

By definition, m from init *visits at most* S cells in T steps if and only if the following holds.

There is a finite set visited of pairs in I × ℤ with the following properties:
- #visited ≤ S.
- Let u ∈ ℕ with u ≤ T. Let c be an element of *machine configuration*(A, Q, I). Suppose that init *leads to* c in u steps of *next configuration*(m). Let i be an element of I. Then (i, *head position*(*tape*(c, i))) ∈ visited.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L93) · `OAI.Computability.NearSquareRoot.VisitsAtMost`

## *halting times*

*Setting A.* Let load be a function from lists of Booleans and lists of Booleans to *machine configuration*(A, Q, I). Let n ∈ ℕ.

By definition, *halting times*(m, load, n) = {t ∈ ℕ : there are lists x and y of Booleans such that x has length n and y has length n and there is an element c of *machine configuration*(A, Q, I) such that load(x, y) *leads to* c in t steps of *next configuration*(m) and *next configuration*(m, c) = *none*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L99) · `OAI.Computability.NearSquareRoot.haltingTimes`

## *standard initial configuration*

Let A, Q and I be types. Let start be an element of Q. Let inp be an element of I. Let bit be a function from Bool to A. Let sep and blank be elements of A. Let x and y be lists of Booleans.

By definition, *standard initial configuration*(start, inp, bit, sep, blank, x, y) = (the *machine configuration* whose *control state* is start and whose *tape* is (i ↦ *tape loaded with*(blank, (((the list of bit(z) for the entries z of x) ++ [sep]) ++ (the list of bit(u) for the entries u of y) if i = inp, and [] otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L87) · `OAI.Computability.NearSquareRoot.initialConfig`

## *config mk*

*config mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L58) · `OAI.Computability.IntegerMultiplication.TM.Config.mk` · constructor of `OAI.Computability.IntegerMultiplication.TM.Config`

## *head movement*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *head movement* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L22) · `OAI.Computability.IntegerMultiplication.TM.Move`

## *symbol at cell*

Let A be a type. Let T be an element of *head-centred tape*(A). Let i ∈ ℤ.

By definition, *symbol at cell*(T, i) = *view from head*(T, i − *head position*(T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L47) · `OAI.Computability.IntegerMultiplication.TM.Tape.absolute`

## *tape after write and move*

Let A be a type. Let op be a pair in A × *head movement*. Let K = *shift*((the second component of op)). Let T be an element of *head-centred tape*(A).

By definition, *tape after write and move*(op, T) = (the *head-centred tape* whose *head position* is *head position*(T) + K and whose *view from head* is (i ↦ ((the first component of op) if i + K = 0, and *view from head*(T, i + K) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L42) · `OAI.Computability.IntegerMultiplication.TM.Tape.apply`

## *tape mk*

*tape mk* is the constructor of *head-centred tape*: the entry of *head-centred tape* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L35) · `OAI.Computability.IntegerMultiplication.TM.Tape.mk` · constructor of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *head position*

*head position* is a field of *head-centred tape*: the entry of *head-centred tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L36) · `OAI.Computability.IntegerMultiplication.TM.Tape.pos` · field of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *view from head*

*view from head* is a field of *head-centred tape*: the entry of *head-centred tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L37) · `OAI.Computability.IntegerMultiplication.TM.Tape.view` · field of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *left*

*left* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L23) · `OAI.Computability.IntegerMultiplication.TM.Move.left` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## *right*

*right* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L25) · `OAI.Computability.IntegerMultiplication.TM.Move.right` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## *shift*

*shift*(*left*) = −1 and *shift*(*stay*) = 0 and *shift*(*right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L28) · `OAI.Computability.IntegerMultiplication.TM.Move.shift`

## *stay*

*stay* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NearSquareRootMultiplication.lean#L24) · `OAI.Computability.IntegerMultiplication.TM.Move.stay` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## Labels

| Label | Lean constant |
|---|---|
| *binary value* | `OAI.Computability.IntegerMultiplication.bitValue` |
| *ceiling logarithm* | `Nat.clog` |
| *config mk* | `OAI.Computability.IntegerMultiplication.TM.Config.mk` |
| *contains exactly* | `OAI.Computability.IntegerMultiplication.TM.whole` |
| *control state* | `OAI.Computability.IntegerMultiplication.TM.Config.pc` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Finite` |
| *greatest element* | `IsGreatest` |
| *halting times* | `OAI.Computability.NearSquareRoot.haltingTimes` |
| *head movement* | `OAI.Computability.IntegerMultiplication.TM.Move` |
| *head position* | `OAI.Computability.IntegerMultiplication.TM.Tape.pos` |
| *head-centred tape* | `OAI.Computability.IntegerMultiplication.TM.Tape` |
| *leads to* | `OAI.Computability.IntegerMultiplication.Trace` |
| *left* | `OAI.Computability.IntegerMultiplication.TM.Move.left` |
| *left fold* | `List.foldl` |
| *machine configuration* | `OAI.Computability.IntegerMultiplication.TM.Config` |
| *multiplication with near-square-root logarithmic overhead and linear space* | `OAI.Computability.NearSquareRoot.UniformWorstCaseSpec` |
| *natural as integer* | `Int.ofNat` |
| *natural logarithm* | `Real.log` |
| *negated successor* | `Int.negSucc` |
| *neighbourhood filter* | `nhds` |
| *next configuration* | `OAI.Computability.IntegerMultiplication.TM.advance` |
| *none* | `Option.none` |
| *right* | `OAI.Computability.IntegerMultiplication.TM.Move.right` |
| *shift* | `OAI.Computability.IntegerMultiplication.TM.Move.shift` |
| *some* | `Option.some` |
| *standard initial configuration* | `OAI.Computability.NearSquareRoot.initialConfig` |
| *stay* | `OAI.Computability.IntegerMultiplication.TM.Move.stay` |
| *sub-n-log-n multiplication time bound* | `OAI.Computability.IntegerMultiplication.Goal` |
| *symbol at cell* | `OAI.Computability.IntegerMultiplication.TM.Tape.absolute` |
| *tape* | `OAI.Computability.IntegerMultiplication.TM.Config.tape` |
| *tape after write and move* | `OAI.Computability.IntegerMultiplication.TM.Tape.apply` |
| *tape loaded with* | `OAI.Computability.IntegerMultiplication.TM.Tape.loaded` |
| *tape mk* | `OAI.Computability.IntegerMultiplication.TM.Tape.mk` |
| *tends to* | `Filter.Tendsto` |
| *transition function* | `OAI.Computability.IntegerMultiplication.TM.Rule` |
| *view from head* | `OAI.Computability.IntegerMultiplication.TM.Tape.view` |
| *visits at most* | `OAI.Computability.NearSquareRoot.VisitsAtMost` |
| *zero-one value* | `Bool.toNat` |
