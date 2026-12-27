# Glossary · Integer multiplication below n log n (result 109)

Definitions of the labels in [the MultitapeWeakETH readings](../MultitapeWeakETH.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let M be a *multitape machine with choices*. Let n and T be natural numbers.

### Setting B

Let n ∈ ℕ. Let F be an element of *CNF formula*({0, …, n − 1}).

### Setting C

Let V be a type. Let a be an element of *truth assignment*(V).

### Setting D

Let K, Γ and Q be types in universes uK, uGamma and uQ, respectively. Assume that Γ is *inhabited*.

## *achievable for multiplication*

Let r ∈ ℝ.

By definition, r is *achievable for multiplication* if and only if the following holds.

There is a sequence W of natural numbers with the following properties:
- W is *a time bound of an exact multiplication machine*.
- There is C ∈ ℝ with the following property. 0 < C and for all sufficiently large n ∈ ℕ, W(n) ≤ C · n · *shifted logarithm*(n)<sup>r</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L397) · `OAI.Computability.MultitapeWeakETH.Achievable`

## *low-product time lower bound*

By definition, *low-product time lower bound* holds if and only if the following holds.

Let M be a *multitape machine with choices*.

All of the following hold:
- (n ↦ the property T ↦ there is an element law of *distribution on choice sequences*(M, T) such that *success threshold*(n) ≤ *success probability*(M, n, T, law)) is *forcing deadlines of order at least n sqrt log n*.
- Suppose that M is *exact in the low bits on timely accepting runs*. Then (n ↦ the property T ↦ *success threshold*(n) ≤ *nondeterministic success fraction*(M, n, T)) is *forcing deadlines of order at least n sqrt log n*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L378) · `OAI.Computability.MultitapeWeakETH.MainStatement`

## *weak ETH*

By definition, *weak ETH* holds if and only if (*satisfiability answer* is not *computable in power-saving time*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L173) · `OAI.Computability.MultitapeWeakETH.WeakETH`

## *distribution on choice sequences*

Let M be a *multitape machine with choices*. Let T ∈ ℕ. Let mass be a function from ({0, …, T} → *choice set*(M)) to ℝ.

Suppose that 0 ≤ mass(seed) for every function seed from {0, …, T} to *choice set*(M). Suppose that (the sum of mass(seed) over all functions seed from {0, …, T} to *choice set*(M)) = 1.

Together, these make the element of *distribution on choice sequences*(M, T) whose *probability mass* is mass.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L351) · `OAI.Computability.MultitapeWeakETH.CoinLaw`

## *a time bound of an exact multiplication machine*

Let W be a sequence of natural numbers.

By definition, W is *a time bound of an exact multiplication machine* if and only if the following holds.

There are types A, Q and I with the following property. A is *finite*; call this fact h. Q is *finite*; call this fact h_1. I is *finite*; call this fact h_2.

There are a function bit from Bool to A, an element sep of A, an element blank of A, an element inp of I, an element out of I, an element start of Q and an element rule of *transition function*(A, Q, I) with the following properties:
- bit is injective.
- Let b be a Boolean. Then bit(b) ≠ sep and bit(b) ≠ blank.
- sep ≠ blank.
- Let n ∈ ℕ. Suppose that 0 < n. Let x and y be elements of *bit string*(n). There is t ∈ ℕ with the following properties:
  - t ≤ W(n).
  - There are an element cfg of *machine configuration*(A, Q, I) and a list z of Booleans with the following property. *standard initial configuration*(start, inp, bit, sep, blank, *list of values*(x), *list of values*(y)) *leads to* cfg in t steps of *next configuration*(rule) and *next configuration*(rule, cfg) = *none* and *tape*(cfg, out) *contains exactly* (the list of bit(w) for the entries w of z) with blank symbol blank and z has length 2 · n and *binary value*(z) = *binary value*(*list of values*(x)) · *binary value*(*list of values*(y)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L387) · `OAI.Computability.MultitapeWeakETH.ExactClock`

## *forcing deadlines of order at least n sqrt log n*

Let event be a sequence of sequences of propositions.

By definition, event is *forcing deadlines of order at least n sqrt log n* if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- There is n₀ ∈ ℕ, depending only on event and c, with the following property. Let n ∈ ℕ. Suppose that n ≥ n₀. Let T ∈ ℕ. Suppose that event(n, T). Then c · *root-log time scale*(n) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L375) · `OAI.Computability.MultitapeWeakETH.LowerBound`

## *multitape machine with choices*

Let Alphabet, State, Tapes and Choice be types. Assume that Alphabet, State and Tapes are *finite*. Assume that Choice is *finitely enumerated* and *nonempty*. Let bit be a function from Bool to Alphabet.

Suppose that bit is injective.

Let sep and blank be elements of Alphabet.

Suppose that for every Boolean b, bit(b) ≠ sep and bit(b) ≠ blank. Suppose that sep ≠ blank.

Let input and output be elements of Tapes. Let offset be a sequence of integers. Let start be an element of State. Let rule be a function from Choice to *transition function*(Alphabet, State, Tapes). Let accepts be a function from State to Bool. Let layout be an optional element of *input layout*(Alphabet, State, Tapes).

Together, these make the *multitape machine with choices* whose *alphabet* is Alphabet, whose *state set* is State, whose *tape set* is Tapes, whose *choice set* is Choice, whose *bit symbol* is bit, whose *separator* is sep, whose *blank* is blank, whose *designated input tape* is input, whose *designated output tape* is output, whose *output offset* is offset, whose *start state* is start, whose *choice rule* is rule, whose *acceptance test* is accepts and whose *custom input layout* is layout.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L292) · `OAI.Computability.MultitapeWeakETH.Machine`

## *computable in power-saving time*

Let answer be a function assigning to each v ∈ ℕ a function from *CNF formula*({0, …, v − 1}) to Bool.

By definition, answer is *computable in power-saving time* if and only if the following holds.

There are η ∈ ℝ, C ∈ ℕ, d ∈ ℕ and a *deterministic multitape machine* M with the following properties:
- 0 < η.
- η < 1.
- Let v ∈ ℕ. Let φ be an element of *CNF formula*({0, …, v − 1}). Suppose that φ has *width at most* 3. Then there is t ∈ ℕ such that M *halts with answer* answer(v, φ) on *formula encoding*(φ) within t steps and in ℝ, t ≤ 2<sup>(C : ℝ) · (v : ℝ)<sup>1 − η</sup></sup> · (1 + v + *length*(*formula encoding*(φ)))<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L163) · `OAI.Computability.MultitapeWeakETH.PowerSavingDecision`

## *exact in the low bits on timely accepting runs*

Let M be a *multitape machine with choices*.

By definition, M is *exact in the low bits on timely accepting runs* if and only if the following holds.

Let n and T be natural numbers. Let seed be a function from {0, …, T} to *choice set*(M). Let x, y and out be elements of *bit string*(n).

Suppose that *accepts with output*(M, T, seed, x, y, out).

Then out = *low part of product*(x, y).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L361) · `OAI.Computability.MultitapeWeakETH.Sound`

## *nondeterministic success fraction*

*Setting A.*

By definition, *nondeterministic success fraction*(M, n, T) = *fraction of input pairs*((x ↦ the property y ↦ there are a function seed from {0, …, T} to *choice set*(M) and an element out of *bit string*(n) such that *accepts with output*(M, T, seed, x, y, out))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L364) · `OAI.Computability.MultitapeWeakETH.nondetDensity`

## *satisfiability answer*

Let v ∈ ℕ. Let φ be an element of *CNF formula*({0, …, v − 1}).

By definition, *satisfiability answer*(v, φ) = *true* exactly when φ is *satisfiable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L170) · `OAI.Computability.MultitapeWeakETH.satAnswer`

## *success probability*

*Setting A.* Let law be an element of *distribution on choice sequences*(M, T).

By definition, *success probability*(M, n, T, law) = (the sum of (*probability mass*(law, seed) · *accurate fraction*(M, n, T, seed)) over all functions seed from {0, …, T} to *choice set*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L358) · `OAI.Computability.MultitapeWeakETH.success`

## *success threshold*

Let n ∈ ℕ.

By definition, *success threshold*(n) = 2<sup>−(n : ℝ) / 100</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L371) · `OAI.Computability.MultitapeWeakETH.threshold`

## *shifted logarithm*

Let n ∈ ℕ.

By definition, *shifted logarithm*(n) = 1 + *natural logarithm*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L253) · `OAI.Computability.NearSquareRoot.logScale`

## *formula encoding*

*Setting B.*

By definition, *formula encoding*(F) = *unary code*(n) ++ *clause list encoding*(F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L152) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNF`

## *CNF formula*

Let V be a type.

By definition, elements of *CNF formula*(V) are finite sets of elements of *clause*(V).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L108) · `OAI.Algorithms.SubexponentialSAT.SAT.CNF`

## *satisfiable*

Let V be a type. Let F be an element of *CNF formula*(V).

By definition, F is *satisfiable* if and only if the following holds.

There is an element a of *truth assignment*(V) such that *formula truth value*(a, F) = *true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L123) · `OAI.Algorithms.SubexponentialSAT.SAT.Satisfiable`

## *width at most*

Let V be a type. Let k ∈ ℕ. Let F be an element of *CNF formula*(V).

By definition, F has *width at most* k if and only if the following holds.

Let C ∈ F.

Then #C ≤ k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L125) · `OAI.Algorithms.SubexponentialSAT.SAT.WidthAtMost`

## *machine configuration*

Let A, Q and I be types. Let pc be an element of Q. Let tape be a function from I to *head-centred tape*(A).

Together, these make the element of *machine configuration*(A, Q, I) whose *control state* is pc and whose *tape* is tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L222) · `OAI.Computability.IntegerMultiplication.TM.Config`

## *tape*

*tape* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L224) · `OAI.Computability.IntegerMultiplication.TM.Config.tape` · field of `OAI.Computability.IntegerMultiplication.TM.Config`

## *transition function*

Let A, Q and I be types.

By definition, elements of *transition function*(A, Q, I) are functions from Q and (I → A) to optional elements of (Q × (I → (A × *head movement*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L226) · `OAI.Computability.IntegerMultiplication.TM.Rule`

## *next configuration*

Let A, Q and I be types. Let m be an element of *transition function*(A, Q, I). Let x be an element of *machine configuration*(A, Q, I).

Then *next configuration*(m, x) = (*some*(((the *machine configuration* whose *control state* is q and whose *tape* is (i ↦ *tape after write and move*(o(i), *tape*(x, i)))), where y = (q, o))) if m(*control state*(x), (i ↦ *view from head*(*tape*(x, i), 0))) = *some*(y), and *none* if m(*control state*(x), (i ↦ *view from head*(*tape*(x, i), 0))) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L228) · `OAI.Computability.IntegerMultiplication.TM.advance`

## *contains exactly*

Let A be a type. Let blank be an element of A. Let s be a word over A. Let T be an element of *head-centred tape*(A).

By definition, T *contains exactly* s with blank symbol blank if and only if *symbol at cell*(T) = *symbol at cell*(*tape loaded with*(blank, s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L232) · `OAI.Computability.IntegerMultiplication.TM.whole`

## *leads to*

Let X be a type. Let step be a function from X to optional elements of X.

All of the following hold:
- x *leads to* x in 0 steps of step for every element x of X.
- Let x, y and z be elements of X. Let n ∈ ℕ. Suppose that step(x) = *some*(y). Suppose that y *leads to* z in n steps of step. Then x *leads to* z in 1 + n steps of step.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L179) · `OAI.Computability.IntegerMultiplication.Trace`

## *binary value*

Let s be a list of Booleans.

By definition, *binary value*(s) = *left fold*((v ↦ (b ↦ 2 · v + *zero-one value*(b))), 0, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L239) · `OAI.Computability.IntegerMultiplication.bitValue`

## *probability mass*

*probability mass* is a field of *distribution on choice sequences*: the entry of *distribution on choice sequences* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L354) · `OAI.Computability.MultitapeWeakETH.CoinLaw.mass` · field of `OAI.Computability.MultitapeWeakETH.CoinLaw`

## *coin law mk*

*coin law mk* is the constructor of *distribution on choice sequences*: the entry of *distribution on choice sequences* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L353) · `OAI.Computability.MultitapeWeakETH.CoinLaw.mk` · constructor of `OAI.Computability.MultitapeWeakETH.CoinLaw`

## *input layout*

Let A, Q and I be types. Let background be a sequence of elements of *machine configuration*(A, Q, I). Let leftTape and rightTape be elements of I. Let leftStart and rightStart be sequences of integers.

Suppose that for every n ∈ ℕ, for all elements of {0, …, n − 1} i and j, leftTape ≠ rightTape or leftStart(n) + i ≠ rightStart(n) + j.

Together, these make the element of *input layout*(A, Q, I) whose *background configuration* is background, whose *left tape* is leftTape, whose *right tape* is rightTape, whose *left start* is leftStart and whose *right start* is rightStart.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L269) · `OAI.Computability.MultitapeWeakETH.InputLayout`

## *alphabet*

*alphabet* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L295) · `OAI.Computability.MultitapeWeakETH.Machine.Alphabet` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *choice set*

*choice set* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L298) · `OAI.Computability.MultitapeWeakETH.Machine.Choice` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *state set*

*state set* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L296) · `OAI.Computability.MultitapeWeakETH.Machine.State` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *tape set*

*tape set* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L297) · `OAI.Computability.MultitapeWeakETH.Machine.Tapes` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *acceptance test*

*acceptance test* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L315) · `OAI.Computability.MultitapeWeakETH.Machine.accepts` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *bit symbol*

*bit symbol* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L304) · `OAI.Computability.MultitapeWeakETH.Machine.bit` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *blank*

*blank* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L307) · `OAI.Computability.MultitapeWeakETH.Machine.blank` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *designated input tape*

*designated input tape* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L310) · `OAI.Computability.MultitapeWeakETH.Machine.input` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *custom input layout*

*custom input layout* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L316) · `OAI.Computability.MultitapeWeakETH.Machine.layout` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *machine mk*

*machine mk* is the constructor of *multitape machine with choices*: the entry of *multitape machine with choices* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L294) · `OAI.Computability.MultitapeWeakETH.Machine.mk` · constructor of `OAI.Computability.MultitapeWeakETH.Machine`

## *output offset*

*output offset* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L312) · `OAI.Computability.MultitapeWeakETH.Machine.offset` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *designated output tape*

*designated output tape* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L311) · `OAI.Computability.MultitapeWeakETH.Machine.output` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *choice rule*

*choice rule* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L314) · `OAI.Computability.MultitapeWeakETH.Machine.rule` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *separator*

*separator* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L306) · `OAI.Computability.MultitapeWeakETH.Machine.sep` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *start state*

*start state* is a field of *multitape machine with choices*: the entry of *multitape machine with choices* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L313) · `OAI.Computability.MultitapeWeakETH.Machine.start` · field of `OAI.Computability.MultitapeWeakETH.Machine`

## *bit string*

Let n ∈ ℕ.

By definition, elements of *bit string*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L261) · `OAI.Computability.MultitapeWeakETH.Word`

## *accurate fraction*

*Setting A.* Let seed be a function from {0, …, T} to *choice set*(M).

By definition, *accurate fraction*(M, n, T, seed) = *fraction of input pairs*((x ↦ the property y ↦ there is an element out of *bit string*(n) such that *accepts with output*(M, T, seed, x, y, out) and 100 · *Hamming distance*(out, *low part of product*(x, y)) ≤ n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L347) · `OAI.Computability.MultitapeWeakETH.accurateDensity`

## *fraction of input pairs*

Let n ∈ ℕ. Let event be a function from *bit string*(n) and *bit string*(n) to Prop.

By definition, *fraction of input pairs*(event) = (the number of pairs xy in *bit string*(n) × *bit string*(n) such that event((the first component of xy), (the second component of xy))) / (the number of elements of (*bit string*(n) × *bit string*(n))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L342) · `OAI.Computability.MultitapeWeakETH.density`

## *low part of product*

Let n ∈ ℕ. Let x and y be elements of *bit string*(n). Let index ∈ {0, …, n − 1}.

By definition, *low part of product*(x, y, index) = *binary digit of*(*binary value*(*list of values*(x)) · *binary value*(*list of values*(y)), ((n − 1)₊ − index)₊).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L263) · `OAI.Computability.MultitapeWeakETH.lowProduct`

## *root-log time scale*

Let n ∈ ℕ.

By definition, *root-log time scale*(n) = n · √log_2(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L373) · `OAI.Computability.MultitapeWeakETH.scale`

## *accepts with output*

*Setting A.* Let seed be a function from {0, …, T} to *choice set*(M). Let x, y and out be elements of *bit string*(n).

By definition, *accepts with output*(M, T, seed, x, y, out) if and only if the following holds.

There is t ∈ ℕ with the following property. t ≤ T; call this fact ht. Then there is an element cfg of *configuration*(M) such that *configuration at time*(M, (j ↦ seed(⟨min(j, T)⟩)), *initial configuration*(M, x, y), t) = *some*(cfg) and *next configuration*(*choice rule*(M, seed(⟨t⟩)), cfg) = *none* and *acceptance test*(M, *control state*(cfg)) = *true* and cfg of M *has written output* out.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L336) · `OAI.Computability.MultitapeWeakETH.timely`

## *standard initial configuration*

Let A, Q and I be types. Let start be an element of Q. Let inp be an element of I. Let bit be a function from Bool to A. Let sep and blank be elements of A. Let x and y be lists of Booleans.

By definition, *standard initial configuration*(start, inp, bit, sep, blank, x, y) = (the *machine configuration* whose *control state* is start and whose *tape* is (i ↦ *tape loaded with*(blank, (((the list of bit(z) for the entries z of x) ++ [sep]) ++ (the list of bit(u) for the entries u of y) if i = inp, and [] otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L247) · `OAI.Computability.NearSquareRoot.initialConfig`

## *deterministic multitape machine*

Let K be a finite type with decidable equality. Let inputTape be an element of K. Let Γ be a finite type that is *inhabited*. Let Q be a finite type. Let initialState be an element of Q. Let inputSymbol be a function from Bool to Γ.

Suppose that inputSymbol is injective. Suppose that inputSymbol(b) ≠ *default element* for every Boolean b.

Let code be an element of *multitape transition table*(K, Γ, Q). Let accept be a function from Q to Bool.

Together, these make the *deterministic multitape machine* whose *tape index set* is K, whose *input tape* is inputTape, whose *tape alphabet* is Γ, whose *control state set* is Q, whose *initial state* is initialState, whose *input symbol* is inputSymbol, whose *transition table* is code and whose *acceptance* is accept.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L53) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *halts with answer*

Let M be a *deterministic multitape machine*. Let input be a list of Booleans. Let output be a Boolean. Let time ∈ ℕ.

By definition, M *halts with answer* output on input within time steps if and only if the following holds.

There is k ∈ ℕ with the following properties:
- k ≤ time.
- There is an element c of *deterministic machine configuration*(M) such that *iterate*(*one-step transition*(M), k, *some*(*start configuration*(M, input))) = *some*(c) and *one-step transition*(M, c) = *none* and *acceptance*(M, *current state*(c)) = output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L88) · `OAI.DepthThreeLowerBound.MultiTapeHaltsIn`

## *clause list encoding*

*Setting B.*

By definition, *clause list encoding*(F) = *list encoding*(*list encoding*(*unary code*), *sorted clause codes*(F)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L149) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNFBody`

## *unary code*

Let n ∈ ℕ.

By definition, *unary code*(n) = *constant list*(n, *true*) ++ [*false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L131) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeNat`

## *truth assignment*

Let V be a type.

By definition, elements of *truth assignment*(V) are functions from V to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L100) · `OAI.Algorithms.SubexponentialSAT.SAT.Assignment`

## *formula truth value*

*Setting C.* Let F be an element of *CNF formula*(V).

By definition, *formula truth value*(a, F) = *true* exactly when (*clause truth value*(a, C) = *true* for every C ∈ F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L120) · `OAI.Algorithms.SubexponentialSAT.SAT.CNF.eval`

## *clause*

Let V be a type.

By definition, elements of *clause*(V) are finite sets of elements of *literal*(V).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L107) · `OAI.Algorithms.SubexponentialSAT.SAT.Clause`

## *config mk*

*config mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L222) · `OAI.Computability.IntegerMultiplication.TM.Config.mk` · constructor of `OAI.Computability.IntegerMultiplication.TM.Config`

## *control state*

*control state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L223) · `OAI.Computability.IntegerMultiplication.TM.Config.pc` · field of `OAI.Computability.IntegerMultiplication.TM.Config`

## *head movement*

All of the following hold:
- x ∈ [*move left*, *stay*, *move right*] for every *head movement* x.
- *move left* ≠ *stay*.
- *move left* ≠ *move right*.
- *stay* ≠ *move right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L186) · `OAI.Computability.IntegerMultiplication.TM.Move`

## *head-centred tape*

Let A be a type. Let pos ∈ ℤ. Let view be a function from ℤ to A.

Together, these make the element of *head-centred tape*(A) whose *head position* is pos and whose *view from head* is view.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L198) · `OAI.Computability.IntegerMultiplication.TM.Tape`

## *symbol at cell*

Let A be a type. Let T be an element of *head-centred tape*(A). Let i ∈ ℤ.

By definition, *symbol at cell*(T, i) = *view from head*(T, i − *head position*(T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L211) · `OAI.Computability.IntegerMultiplication.TM.Tape.absolute`

## *tape after write and move*

Let A be a type. Let op be a pair in A × *head movement*. Let N = *shift*((the second component of op)). Let T be an element of *head-centred tape*(A).

By definition, *tape after write and move*(op, T) = (the *head-centred tape* whose *head position* is *head position*(T) + N and whose *view from head* is (i ↦ ((the first component of op) if i + N = 0, and *view from head*(T, i + N) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L206) · `OAI.Computability.IntegerMultiplication.TM.Tape.apply`

## *tape loaded with*

Let A be a type. Let blank be an element of A. Let s be a word over A.

Then *tape loaded with*(blank, s) = (the *head-centred tape* whose *head position* is 0 and whose *view from head* is (i ↦ ((x if x is the entry of s at position n, and blank if s has no entry at position n) if i = *natural as integer*(n), and blank if i = *negated successor*(x)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L213) · `OAI.Computability.IntegerMultiplication.TM.Tape.loaded`

## *view from head*

*view from head* is a field of *head-centred tape*: the entry of *head-centred tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L201) · `OAI.Computability.IntegerMultiplication.TM.Tape.view` · field of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *configuration*

Let M be a *multitape machine with choices*.

By definition, elements of *configuration*(M) are elements of *machine configuration*(*alphabet*(M), *state set*(M), *tape set*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L320) · `OAI.Computability.MultitapeWeakETH.Config`

## *background configuration*

*background configuration* is a field of *input layout*: the entry of *input layout* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L272) · `OAI.Computability.MultitapeWeakETH.InputLayout.background` · field of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *left start*

*left start* is a field of *input layout*: the entry of *input layout* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L275) · `OAI.Computability.MultitapeWeakETH.InputLayout.leftStart` · field of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *left tape*

*left tape* is a field of *input layout*: the entry of *input layout* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L273) · `OAI.Computability.MultitapeWeakETH.InputLayout.leftTape` · field of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *input layout mk*

*input layout mk* is the constructor of *input layout*: the entry of *input layout* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L271) · `OAI.Computability.MultitapeWeakETH.InputLayout.mk` · constructor of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *right start*

*right start* is a field of *input layout*: the entry of *input layout* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L276) · `OAI.Computability.MultitapeWeakETH.InputLayout.rightStart` · field of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *right tape*

*right tape* is a field of *input layout*: the entry of *input layout* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L274) · `OAI.Computability.MultitapeWeakETH.InputLayout.rightTape` · field of `OAI.Computability.MultitapeWeakETH.InputLayout`

## *Hamming distance*

Let n ∈ ℕ. Let x and y be elements of *bit string*(n).

By definition, *Hamming distance*(x, y) = (the number of i ∈ {0, …, n − 1} such that x(i) ≠ y(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L267) · `OAI.Computability.MultitapeWeakETH.errors`

## *initial configuration*

Let M be a *multitape machine with choices*. Let B = *bit symbol*(M). Let n ∈ ℕ. Let x and y be elements of *bit string*(n).

Then *initial configuration*(M, x, y) = (*standard initial configuration*(*start state*(M), *designated input tape*(M), B, *separator*(M), *blank*(M), *list of values*(x), *list of values*(y)) if *custom input layout*(M) = *none*, and *loaded configuration*(layout, B, x, y) if *custom input layout*(M) = *some*(layout)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L322) · `OAI.Computability.MultitapeWeakETH.initial`

## *configuration at time*

Let M be a *multitape machine with choices*. Let coins be a sequence of elements of *choice set*(M). Let init be an element of *configuration*(M).

All of the following hold:
- *configuration at time*(M, coins, init, 0) = *some*(init).
- *configuration at time*(M, coins, init, t + 1) = *optional application*(*configuration at time*(M, coins, init, t), *next configuration*(*choice rule*(M, coins(t)))) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L328) · `OAI.Computability.MultitapeWeakETH.run`

## *has written output*

Let M be a *multitape machine with choices*. Let n ∈ ℕ. Let cfg be an element of *configuration*(M). Let out be an element of *bit string*(n).

By definition, cfg of M *has written output* out if and only if the following holds.

Let i ∈ {0, …, n − 1}.

Then *symbol at cell*(*tape*(cfg, *designated output tape*(M)), *output offset*(M, n) + i) = *bit symbol*(M, out(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L333) · `OAI.Computability.MultitapeWeakETH.writes`

## *deterministic machine configuration*

Let M be a *deterministic multitape machine*.

By definition, elements of *deterministic machine configuration*(M) are elements of *multitape configuration*(*tape index set*(M), *tape alphabet*(M), *control state set*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L76) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Cfg`

## *tape index set*

*tape index set* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L54) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.K` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *control state set*

*control state set* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L61) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Q` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *acceptance*

*acceptance* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L68) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.accept` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *transition table*

*transition table* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L67) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.code` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *start configuration*

Let M be a *deterministic multitape machine*. Let input be a list of Booleans.

By definition, *start configuration*(M, input) = (the *multitape configuration* whose *current state* is *initial state*(M) and whose *tapes* are (k ↦ (*tape holding*((the list of *input symbol*(M, x) for the entries x of input)) if k = *input tape*(M), and *tape holding*([]) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L81) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.init`

## *initial state*

*initial state* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L63) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.initialState` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *input symbol*

*input symbol* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L64) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputSymbol` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *input tape*

*input tape* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L57) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputTape` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *finite multi tape machine mk*

*finite multi tape machine mk* is the constructor of *deterministic multitape machine*: the entry of *deterministic multitape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L53) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.mk` · constructor of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *one-step transition*

Let M be a *deterministic multitape machine*.

By definition, *one-step transition*(M) = *successor configuration*(*transition table*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L78) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.step`

## *tape alphabet*

*tape alphabet* is a field of *deterministic multitape machine*: the entry of *deterministic multitape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L58) · `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Γ` · field of `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine`

## *current state*

*current state* is a field of *multitape configuration*: the entry of *multitape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L37) · `OAI.DepthThreeLowerBound.MultiTapeCfg.q` · field of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *multitape transition table*

Let K, Γ and Q be types in universes uK, uGamma and uQ, respectively.

By definition, elements of *multitape transition table*(K, Γ, Q) are functions from Q and (K → Γ) to optional elements of (Q × (K → Γ) × (K → *head move*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L40) · `OAI.DepthThreeLowerBound.MultiTapeCode`

## *iterate*

Let S be a type. Let step be a function from S to optional elements of S. Let n ∈ ℕ. Let c be an optional element of S.

By definition, *iterate*(step, n, c) = ((oc ↦ *optional application*(oc, step)) applied n times to c).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L23) · `OAI.DepthThreeLowerBound.runSteps`

## *sorted clause codes*

*Setting B.*

By definition, *sorted clause codes*(F) = *sorted list*(*image*(*sorted literal codes*, F), (l ↦ the property l_1 ↦ l ≤ l_1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L146) · `OAI.Algorithms.SubexponentialSAT.Encoding.cnfNumbers`

## *list encoding*

Let α be a type. Let enc be a function from α to lists of Booleans.

All of the following hold:
- *list encoding*(enc, []) = [*false*].
- Let a be an element of α. Let as be a word over α. Then *list encoding*(enc, *list with head*(a, as)) = *list with head*(*true*, *framed bits*(enc(a)) ++ *list encoding*(enc, as)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L136) · `OAI.Algorithms.SubexponentialSAT.Encoding.encodeList`

## *clause truth value*

*Setting C.* Let C be an element of *clause*(V).

By definition, *clause truth value*(a, C) = *true* exactly when (there is l ∈ C such that *literal truth value*(a, l) = *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L117) · `OAI.Algorithms.SubexponentialSAT.SAT.Clause.eval`

## *literal*

Let V be a type. Let variable be an element of V. Let positive be a Boolean.

Together, these make the element of *literal*(V) whose *underlying variable* is variable and whose *polarity* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L102) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *move left*

*move left* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L187) · `OAI.Computability.IntegerMultiplication.TM.Move.left` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## *move right*

*move right* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L189) · `OAI.Computability.IntegerMultiplication.TM.Move.right` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## *shift*

*shift*(*move left*) = −1 and *shift*(*stay*) = 0 and *shift*(*move right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L192) · `OAI.Computability.IntegerMultiplication.TM.Move.shift`

## *stay*

*stay* is a *head movement*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L188) · `OAI.Computability.IntegerMultiplication.TM.Move.stay` · constructor of `OAI.Computability.IntegerMultiplication.TM.Move`

## *tape mk*

*tape mk* is the constructor of *head-centred tape*: the entry of *head-centred tape* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L199) · `OAI.Computability.IntegerMultiplication.TM.Tape.mk` · constructor of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *head position*

*head position* is a field of *head-centred tape*: the entry of *head-centred tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L200) · `OAI.Computability.IntegerMultiplication.TM.Tape.pos` · field of `OAI.Computability.IntegerMultiplication.TM.Tape`

## *loaded configuration*

Let A, Q and I be types. Let layout be an element of *input layout*(A, Q, I). Let bit be a function from Bool to A. Let n ∈ ℕ. Let x and y be elements of *bit string*(n). Let base = *background configuration*(layout, n).

Then *loaded configuration*(layout, bit, x, y) = (the *machine configuration* whose *control state* is *control state*(base) and whose *tape* is (tape ↦ the *head-centred tape* whose *head position* is *head position*(*tape*(base, tape)) and whose *view from head* is (offset ↦ (bit(x(⟨*nonnegative part*(*head position*(*tape*(base, tape)) + offset − *left start*(layout, n))⟩)) if tape = *left tape*(layout) and 0 ≤ *head position*(*tape*(base, tape)) + offset − *left start*(layout, n) and *nonnegative part*(*head position*(*tape*(base, tape)) + offset − *left start*(layout, n)) < n, and otherwise (bit(y(⟨*nonnegative part*(*head position*(*tape*(base, tape)) + offset − *right start*(layout, n))⟩)) if tape = *right tape*(layout) and 0 ≤ *head position*(*tape*(base, tape)) + offset − *right start*(layout, n) and *nonnegative part*(*head position*(*tape*(base, tape)) + offset − *right start*(layout, n)) < n, and *view from head*(*tape*(base, tape), offset) otherwise))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L280) · `OAI.Computability.MultitapeWeakETH.InputLayout.load`

## *head move*

All of the following hold:
- x ∈ [*head move left*, *stay put*, *head move right*] for every *head move* x.
- *head move left* ≠ *stay put*.
- *head move left* ≠ *head move right*.
- *stay put* ≠ *head move right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L26) · `OAI.DepthThreeLowerBound.HeadMove`

## *multitape configuration*

*Setting D.* Let q be an element of Q. Let tapes be a function from K to *Turing tape*(Γ).

Together, these make the element of *multitape configuration*(K, Γ, Q) whose *current state* is q and whose *tapes* are tapes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L36) · `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *tapes*

*tapes* is a field of *multitape configuration*: the entry of *multitape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L38) · `OAI.DepthThreeLowerBound.MultiTapeCfg.tapes` · field of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *successor configuration*

*Setting D.* Let code be an element of *multitape transition table*(K, Γ, Q). Let c be an element of *multitape configuration*(K, Γ, Q).

By definition, *successor configuration*(code, c) = (*some*(*updated configuration*(c, (the first component of x), (the first component of (the second component of x)), (the second component of (the second component of x)))) if code(*current state*(c), (k ↦ *head symbol*(*tapes*(c, k)))) = *some*(x), and *none* if code(*current state*(c), (k ↦ *head symbol*(*tapes*(c, k)))) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L48) · `OAI.DepthThreeLowerBound.multiTapeStep`

## *sorted literal codes*

Let n ∈ ℕ. Let C be an element of *clause*({0, …, n − 1}).

By definition, *sorted literal codes*(C) = *sorted list*(*image*(*literal code*, C), (x ↦ the property x_1 ↦ x ≤ x_1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L143) · `OAI.Algorithms.SubexponentialSAT.Encoding.clauseNumbers`

## *framed bits*

Let bits be a list of Booleans.

By definition, *framed bits*(bits) = *right fold*((b ↦ (rest ↦ *list with head*(*true*, *list with head*(b, rest)))), [*false*], bits).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L133) · `OAI.Algorithms.SubexponentialSAT.Encoding.frame`

## *literal truth value*

*Setting C.* Let l be an element of *literal*(V).

By definition, *literal truth value*(a, l) = *equality test*(a(*underlying variable*(l)), *polarity*(l)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L112) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.eval`

## *literal constructor*

*literal constructor* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L102) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.mk` · constructor of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *polarity*

*polarity* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L104) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.positive` · field of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *underlying variable*

*underlying variable* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L103) · `OAI.Algorithms.SubexponentialSAT.SAT.Literal.variable` · field of `OAI.Algorithms.SubexponentialSAT.SAT.Literal`

## *head move left*

*head move left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L27) · `OAI.DepthThreeLowerBound.HeadMove.left` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *head move right*

*head move right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L29) · `OAI.DepthThreeLowerBound.HeadMove.right` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *stay put*

*stay put* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L28) · `OAI.DepthThreeLowerBound.HeadMove.stay` · constructor of `OAI.DepthThreeLowerBound.HeadMove`

## *multi tape cfg mk*

*multi tape cfg mk* is the constructor of *multitape configuration*: the entry of *multitape configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L36) · `OAI.DepthThreeLowerBound.MultiTapeCfg.mk` · constructor of `OAI.DepthThreeLowerBound.MultiTapeCfg`

## *updated configuration*

*Setting D.* Let c be an element of *multitape configuration*(K, Γ, Q). Let q be an element of Q. Let writes be a function from K to Γ. Let moves be a function from K to *head move*.

By definition, *updated configuration*(c, q, writes, moves) = (the *multitape configuration* whose *current state* is q and whose *tapes* are (k ↦ *tape after head move*(moves(k), *tape after writing*(writes(k), *tapes*(c, k))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L43) · `OAI.DepthThreeLowerBound.multiTapeUpdate`

## *literal code*

Let n ∈ ℕ. Let l be an element of *literal*({0, …, n − 1}).

By definition, *literal code*(l) = 2 · *underlying variable*(l) + (1 if *polarity*(l) = *true*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L140) · `OAI.Algorithms.SubexponentialSAT.Encoding.literalCode`

## *tape after head move*

Let Γ be a type that is *inhabited*. Let t be an element of *Turing tape*(Γ).

Then *tape after head move*(*head move left*, t) = *tape after moving*(*left direction*, t), *tape after head move*(*stay put*, t) = t and *tape after head move*(*head move right*, t) = *tape after moving*(*right direction*, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MultitapeWeakETH.lean#L31) · `OAI.DepthThreeLowerBound.HeadMove.apply`

## Labels

| Label | Lean constant |
|---|---|
| *CNF formula* | `OAI.Algorithms.SubexponentialSAT.SAT.CNF` |
| *Hamming distance* | `OAI.Computability.MultitapeWeakETH.errors` |
| *Turing tape* | `Turing.Tape` |
| *a time bound of an exact multiplication machine* | `OAI.Computability.MultitapeWeakETH.ExactClock` |
| *acceptance* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.accept` |
| *acceptance test* | `OAI.Computability.MultitapeWeakETH.Machine.accepts` |
| *accepts with output* | `OAI.Computability.MultitapeWeakETH.timely` |
| *accurate fraction* | `OAI.Computability.MultitapeWeakETH.accurateDensity` |
| *achievable for multiplication* | `OAI.Computability.MultitapeWeakETH.Achievable` |
| *alphabet* | `OAI.Computability.MultitapeWeakETH.Machine.Alphabet` |
| *background configuration* | `OAI.Computability.MultitapeWeakETH.InputLayout.background` |
| *binary digit of* | `Nat.testBit` |
| *binary value* | `OAI.Computability.IntegerMultiplication.bitValue` |
| *bit string* | `OAI.Computability.MultitapeWeakETH.Word` |
| *bit symbol* | `OAI.Computability.MultitapeWeakETH.Machine.bit` |
| *blank* | `OAI.Computability.MultitapeWeakETH.Machine.blank` |
| *choice rule* | `OAI.Computability.MultitapeWeakETH.Machine.rule` |
| *choice set* | `OAI.Computability.MultitapeWeakETH.Machine.Choice` |
| *clause* | `OAI.Algorithms.SubexponentialSAT.SAT.Clause` |
| *clause list encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNFBody` |
| *clause truth value* | `OAI.Algorithms.SubexponentialSAT.SAT.Clause.eval` |
| *coin law mk* | `OAI.Computability.MultitapeWeakETH.CoinLaw.mk` |
| *computable in power-saving time* | `OAI.Computability.MultitapeWeakETH.PowerSavingDecision` |
| *config mk* | `OAI.Computability.IntegerMultiplication.TM.Config.mk` |
| *configuration* | `OAI.Computability.MultitapeWeakETH.Config` |
| *configuration at time* | `OAI.Computability.MultitapeWeakETH.run` |
| *constant list* | `List.replicate` |
| *contains exactly* | `OAI.Computability.IntegerMultiplication.TM.whole` |
| *control state* | `OAI.Computability.IntegerMultiplication.TM.Config.pc` |
| *control state set* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Q` |
| *current state* | `OAI.DepthThreeLowerBound.MultiTapeCfg.q` |
| *custom input layout* | `OAI.Computability.MultitapeWeakETH.Machine.layout` |
| *default element* | `Inhabited.default` |
| *designated input tape* | `OAI.Computability.MultitapeWeakETH.Machine.input` |
| *designated output tape* | `OAI.Computability.MultitapeWeakETH.Machine.output` |
| *deterministic machine configuration* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Cfg` |
| *deterministic multitape machine* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine` |
| *distribution on choice sequences* | `OAI.Computability.MultitapeWeakETH.CoinLaw` |
| *equality test* | `BEq.beq` |
| *exact in the low bits on timely accepting runs* | `OAI.Computability.MultitapeWeakETH.Sound` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *finite multi tape machine mk* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.mk` |
| *finitely enumerated* | `Fintype` |
| *forcing deadlines of order at least n sqrt log n* | `OAI.Computability.MultitapeWeakETH.LowerBound` |
| *formula encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNF` |
| *formula truth value* | `OAI.Algorithms.SubexponentialSAT.SAT.CNF.eval` |
| *fraction of input pairs* | `OAI.Computability.MultitapeWeakETH.density` |
| *framed bits* | `OAI.Algorithms.SubexponentialSAT.Encoding.frame` |
| *halts with answer* | `OAI.DepthThreeLowerBound.MultiTapeHaltsIn` |
| *has written output* | `OAI.Computability.MultitapeWeakETH.writes` |
| *head move* | `OAI.DepthThreeLowerBound.HeadMove` |
| *head move left* | `OAI.DepthThreeLowerBound.HeadMove.left` |
| *head move right* | `OAI.DepthThreeLowerBound.HeadMove.right` |
| *head movement* | `OAI.Computability.IntegerMultiplication.TM.Move` |
| *head position* | `OAI.Computability.IntegerMultiplication.TM.Tape.pos` |
| *head symbol* | `Turing.Tape.head` |
| *head-centred tape* | `OAI.Computability.IntegerMultiplication.TM.Tape` |
| *image* | `Finset.image` |
| *inhabited* | `Inhabited` |
| *initial configuration* | `OAI.Computability.MultitapeWeakETH.initial` |
| *initial state* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.initialState` |
| *input layout* | `OAI.Computability.MultitapeWeakETH.InputLayout` |
| *input layout mk* | `OAI.Computability.MultitapeWeakETH.InputLayout.mk` |
| *input symbol* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputSymbol` |
| *input tape* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.inputTape` |
| *iterate* | `OAI.DepthThreeLowerBound.runSteps` |
| *leads to* | `OAI.Computability.IntegerMultiplication.Trace` |
| *left direction* | `Turing.Dir.left` |
| *left fold* | `List.foldl` |
| *left start* | `OAI.Computability.MultitapeWeakETH.InputLayout.leftStart` |
| *left tape* | `OAI.Computability.MultitapeWeakETH.InputLayout.leftTape` |
| *length* | `List.length` |
| *list encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeList` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *literal* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal` |
| *literal code* | `OAI.Algorithms.SubexponentialSAT.Encoding.literalCode` |
| *literal constructor* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.mk` |
| *literal truth value* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.eval` |
| *loaded configuration* | `OAI.Computability.MultitapeWeakETH.InputLayout.load` |
| *low part of product* | `OAI.Computability.MultitapeWeakETH.lowProduct` |
| *low-product time lower bound* | `OAI.Computability.MultitapeWeakETH.MainStatement` |
| *machine configuration* | `OAI.Computability.IntegerMultiplication.TM.Config` |
| *machine mk* | `OAI.Computability.MultitapeWeakETH.Machine.mk` |
| *move left* | `OAI.Computability.IntegerMultiplication.TM.Move.left` |
| *move right* | `OAI.Computability.IntegerMultiplication.TM.Move.right` |
| *multi tape cfg mk* | `OAI.DepthThreeLowerBound.MultiTapeCfg.mk` |
| *multitape configuration* | `OAI.DepthThreeLowerBound.MultiTapeCfg` |
| *multitape machine with choices* | `OAI.Computability.MultitapeWeakETH.Machine` |
| *multitape transition table* | `OAI.DepthThreeLowerBound.MultiTapeCode` |
| *natural as integer* | `Int.ofNat` |
| *natural logarithm* | `Real.log` |
| *negated successor* | `Int.negSucc` |
| *next configuration* | `OAI.Computability.IntegerMultiplication.TM.advance` |
| *nondeterministic success fraction* | `OAI.Computability.MultitapeWeakETH.nondetDensity` |
| *none* | `Option.none` |
| *nonempty* | `Nonempty` |
| *nonnegative part* | `Int.toNat` |
| *one-step transition* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.step` |
| *optional application* | `Option.bind` |
| *output offset* | `OAI.Computability.MultitapeWeakETH.Machine.offset` |
| *polarity* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.positive` |
| *probability mass* | `OAI.Computability.MultitapeWeakETH.CoinLaw.mass` |
| *right direction* | `Turing.Dir.right` |
| *right fold* | `List.foldr` |
| *right start* | `OAI.Computability.MultitapeWeakETH.InputLayout.rightStart` |
| *right tape* | `OAI.Computability.MultitapeWeakETH.InputLayout.rightTape` |
| *root-log time scale* | `OAI.Computability.MultitapeWeakETH.scale` |
| *satisfiability answer* | `OAI.Computability.MultitapeWeakETH.satAnswer` |
| *satisfiable* | `OAI.Algorithms.SubexponentialSAT.SAT.Satisfiable` |
| *separator* | `OAI.Computability.MultitapeWeakETH.Machine.sep` |
| *shift* | `OAI.Computability.IntegerMultiplication.TM.Move.shift` |
| *shifted logarithm* | `OAI.Computability.NearSquareRoot.logScale` |
| *some* | `Option.some` |
| *sorted clause codes* | `OAI.Algorithms.SubexponentialSAT.Encoding.cnfNumbers` |
| *sorted list* | `Finset.sort` |
| *sorted literal codes* | `OAI.Algorithms.SubexponentialSAT.Encoding.clauseNumbers` |
| *standard initial configuration* | `OAI.Computability.NearSquareRoot.initialConfig` |
| *start configuration* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.init` |
| *start state* | `OAI.Computability.MultitapeWeakETH.Machine.start` |
| *state set* | `OAI.Computability.MultitapeWeakETH.Machine.State` |
| *stay* | `OAI.Computability.IntegerMultiplication.TM.Move.stay` |
| *stay put* | `OAI.DepthThreeLowerBound.HeadMove.stay` |
| *success probability* | `OAI.Computability.MultitapeWeakETH.success` |
| *success threshold* | `OAI.Computability.MultitapeWeakETH.threshold` |
| *successor configuration* | `OAI.DepthThreeLowerBound.multiTapeStep` |
| *symbol at cell* | `OAI.Computability.IntegerMultiplication.TM.Tape.absolute` |
| *tape* | `OAI.Computability.IntegerMultiplication.TM.Config.tape` |
| *tape after head move* | `OAI.DepthThreeLowerBound.HeadMove.apply` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after write and move* | `OAI.Computability.IntegerMultiplication.TM.Tape.apply` |
| *tape after writing* | `Turing.Tape.write` |
| *tape alphabet* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.Γ` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tape index set* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.K` |
| *tape loaded with* | `OAI.Computability.IntegerMultiplication.TM.Tape.loaded` |
| *tape mk* | `OAI.Computability.IntegerMultiplication.TM.Tape.mk` |
| *tape set* | `OAI.Computability.MultitapeWeakETH.Machine.Tapes` |
| *tapes* | `OAI.DepthThreeLowerBound.MultiTapeCfg.tapes` |
| *transition function* | `OAI.Computability.IntegerMultiplication.TM.Rule` |
| *transition table* | `OAI.DepthThreeLowerBound.FiniteMultiTapeMachine.code` |
| *true* | `Bool.true` |
| *truth assignment* | `OAI.Algorithms.SubexponentialSAT.SAT.Assignment` |
| *unary code* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeNat` |
| *underlying variable* | `OAI.Algorithms.SubexponentialSAT.SAT.Literal.variable` |
| *updated configuration* | `OAI.DepthThreeLowerBound.multiTapeUpdate` |
| *view from head* | `OAI.Computability.IntegerMultiplication.TM.Tape.view` |
| *weak ETH* | `OAI.Computability.MultitapeWeakETH.WeakETH` |
| *width at most* | `OAI.Algorithms.SubexponentialSAT.SAT.WidthAtMost` |
| *zero-one value* | `Bool.toNat` |
