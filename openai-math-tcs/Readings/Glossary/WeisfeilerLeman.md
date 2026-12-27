# Glossary · The computational complexity of Weisfeiler–Leman refinement (result 133)

Definitions of the labels in [the WeisfeilerLeman readings](../WeisfeilerLeman.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A be a *word RAM*. Let n ∈ ℕ. Let w be a list of Booleans.

### Setting B

Let M be a *multitape Turing machine*. Let w be a list of Booleans.

### Setting C

Let M be a *multitape Turing machine*. Let C be an element of *Turing machine configuration*(M).

## *unconditional time lower bound*

By definition, *unconditional time lower bound* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- There is k₀ ∈ ℕ, depending only on c, with the following property. Let k ≥ k₀. Let convention be a *replacement convention*. Let p be an *input class*. Let A be a *machine model*. Suppose that A *decides Weisfeiler-Leman equivalence* under convention in dimension k on p. Then there is n₀ ∈ ℕ, depending only on c, k₀, k, convention, p and A, with the following property. For every n ≥ n₀, in ℝ, n<sup>c · (k : ℝ)</sup> ≤ *worst-case time*(A, p, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L259) · `OAI.WLTime.MainClaim`

## *replacement convention*

All of the following hold:
- x ∈ [*joint convention*, *separate convention*] for every *replacement convention* x.
- *joint convention* ≠ *separate convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L7) · `OAI.WLTime.Convention`

## *decides Weisfeiler-Leman equivalence*

Let A be a *machine model*. Let c be a *replacement convention*. Let k ∈ ℕ. Let p be an *input class*.

By definition, A *decides Weisfeiler-Leman equivalence* under c in dimension k on p if and only if the following holds.

Let n ∈ ℕ. Let G and H be elements of *graph*(n).

Suppose that p *contains* G and H.

All of the following hold:
- A *halts* on *pair encoding*(G, H) at order n.
- A *accepts* *pair encoding*(G, H) at order n if and only if G and H are *Weisfeiler-Leman equivalent* under c in dimension k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L249) · `OAI.WLTime.Decides`

## *input class*

All of the following hold:
- x ∈ [*unrestricted*, *diameter-two inputs*] for every *input class* x.
- *unrestricted* ≠ *diameter-two inputs*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L241) · `OAI.WLTime.InputClass`

## *machine model*

All of the following hold:
- *Turing machine model*(M) is a *machine model* for every *multitape Turing machine* M.
- *word RAM model*(M) is a *machine model* for every *word RAM* M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L225) · `OAI.WLTime.Model`

## *worst-case time*

Let A be a *machine model*. Let p be an *input class*. Let n ∈ ℕ.

By definition, *worst-case time*(A, p, n) = (the maximum of (*running time*(A, n, *pair encoding*((the first component of pair), (the second component of pair))) if p *contains* (the first component of pair) and (the second component of pair), and 0 otherwise) over all pair ∈ *full set*(the type (*graph*(n) × *graph*(n)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L254) · `OAI.WLTime.worstTime`

## *joint convention*

*joint convention* is a *replacement convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L8) · `OAI.WLTime.Convention.joint` · constructor of `OAI.WLTime.Convention`

## *separate convention*

*separate convention* is a *replacement convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L8) · `OAI.WLTime.Convention.separate` · constructor of `OAI.WLTime.Convention`

## *Weisfeiler-Leman equivalent*

Let n ∈ ℕ. Let c be a *replacement convention*. Let k ∈ ℕ. Let G and H be elements of *graph*(n).

By definition, G and H are *Weisfeiler-Leman equivalent* under c in dimension k if and only if the following holds.

Let t ∈ ℕ.

Then *color histogram*(c, k, G, t) = *color histogram*(c, k, H, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L54) · `OAI.WLTime.Equivalent`

## *graph*

Let n ∈ ℕ.

By definition, elements of *graph*(n) are members of (the set of functions a from {0, …, n − 1} and {0, …, n − 1} to Bool such that (for all elements of {0, …, n − 1} x and y, a(x, y) = a(y, x)) and (a(x, x) = *Boolean false* for every x ∈ {0, …, n − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L11) · `OAI.WLTime.Graph`

## *contains*

Let n ∈ ℕ. Let G and H be elements of *graph*(n).

All of the following hold:
- (*unrestricted*) *contains* G and H if and only if *true* holds.
- The following are equivalent:
  - (*diameter-two inputs*) *contains* G and H.
  - G is *of diameter at most two* and H is *of diameter at most two*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L245) · `OAI.WLTime.InputClass.contains`

## *diameter-two inputs*

*diameter-two inputs* is an *input class*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L242) · `OAI.WLTime.InputClass.diameterTwo` · constructor of `OAI.WLTime.InputClass`

## *unrestricted*

*unrestricted* is an *input class*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L242) · `OAI.WLTime.InputClass.unrestricted` · constructor of `OAI.WLTime.InputClass`

## *accepts*

Let n ∈ ℕ. Let w be a list of Booleans.

All of the following hold:
- Let M be a *multitape Turing machine*. Then *Turing machine model*(M) *accepts* w at order n if and only if *TM accepts*(M, w).
- Let M be a *word RAM*. Then *word RAM model*(M) *accepts* w at order n if and only if *RAM accepts*(M, n, w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L233) · `OAI.WLTime.Model.accepts`

## *halts*

Let n ∈ ℕ. Let w be a list of Booleans.

All of the following hold:
- Let M be a *multitape Turing machine*. Then *Turing machine model*(M) *halts* on w at order n if and only if *TM halts*(M, w).
- Let M be a *word RAM*. Then *word RAM model*(M) *halts* on w at order n if and only if *RAM halts*(M, n, w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L229) · `OAI.WLTime.Model.halts`

## *word RAM model*

Let M be a *word RAM*.

Then *word RAM model*(M) is a *machine model*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L227) · `OAI.WLTime.Model.ram` · constructor of `OAI.WLTime.Model`

## *running time*

Let n ∈ ℕ. Let w be a list of Booleans.

All of the following hold:
- *running time*(*Turing machine model*(M), n, w) = *Turing machine running time*(M, w) for every *multitape Turing machine* M.
- *running time*(*word RAM model*(M), n, w) = *word RAM running time*(M, n, w) for every *word RAM* M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L237) · `OAI.WLTime.Model.time`

## *Turing machine model*

Let M be a *multitape Turing machine*.

Then *Turing machine model*(M) is a *machine model*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L226) · `OAI.WLTime.Model.turing` · constructor of `OAI.WLTime.Model`

## *word RAM*

Let registers and locations be natural numbers.

Suppose that 0 < locations.

Let width be a *logarithmic word length*. Let program be a function from {0, …, locations − 1} to *RAM instruction*(registers, locations).

Suppose that for every n ∈ ℕ, for all elements G and H of *graph*(n), *length*(*pair encoding*(G, H)) ≤ *bits*(width, n) · 2<sup>*bits*(width, n)</sup>.

Together, these make the *word RAM* whose *number of registers* is registers, whose *number of program locations* is locations, whose *word length* is width and whose *program* is program.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L165) · `OAI.WLTime.RAM`

## *multitape Turing machine*

Let tapes, states and symbols be natural numbers.

Suppose that 0 < tapes. Suppose that 3 ≤ states. Suppose that 3 ≤ symbols.

Let transition be a function from {0, …, states − 1} and ({0, …, tapes − 1} → {0, …, symbols − 1}) to {0, …, states − 1} × ({0, …, tapes − 1} → {0, …, symbols − 1}) × ({0, …, tapes − 1} → *head move*).

Together, these make the *multitape Turing machine* whose *number of tapes* is tapes, whose *number of states* is states, whose *number of symbols* is symbols and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L76) · `OAI.WLTime.TM`

## *pair encoding*

Let n ∈ ℕ. Let G and H be elements of *graph*(n).

By definition, *pair encoding*(G, H) = (*self-delimiting code*(n) ++ *matrix encoding*(G)) ++ *matrix encoding*(H).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L64) · `OAI.WLTime.encodePair`

## *of diameter at most two*

Let n ∈ ℕ. Let G be an element of *graph*(n).

By definition, G is *of diameter at most two* if and only if the following holds.

All of the following hold:
- 0 < n.
- Let x and y be elements of {0, …, n − 1}. At least one of the following holds:
  - x = y.
  - At least one of the following holds:
    - *adjacency matrix*(G, x, y) = *Boolean true*.
    - There is z ∈ {0, …, n − 1} such that *adjacency matrix*(G, x, z) = *Boolean true* and *adjacency matrix*(G, z, y) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L19) · `OAI.WLTime.Graph.diameterTwo`

## *head move*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *head move* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L67) · `OAI.WLTime.Move`

## *RAM accepts*

*Setting A.*

By definition, *RAM accepts*(A, n, w) if and only if the following holds.

There is t ∈ ℕ such that *answer*(*word RAM configuration at time*(A, n, w, t)) = *some*(*Boolean true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L220) · `OAI.WLTime.RAM.accepts`

## *RAM halts*

*Setting A.*

By definition, *RAM halts*(A, n, w) if and only if the following holds.

There is t ∈ ℕ such that *has a value*(*answer*(*word RAM configuration at time*(A, n, w, t))) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L213) · `OAI.WLTime.RAM.halts`

## *number of program locations*

*number of program locations* is a field of *word RAM*: the entry of *word RAM* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L167) · `OAI.WLTime.RAM.locations` · field of `OAI.WLTime.RAM`

## *RAM mk*

*RAM mk* is the constructor of *word RAM*: the entry of *word RAM* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L165) · `OAI.WLTime.RAM.mk` · constructor of `OAI.WLTime.RAM`

## *program*

*program* is a field of *word RAM*: the entry of *word RAM* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L170) · `OAI.WLTime.RAM.program` · field of `OAI.WLTime.RAM`

## *number of registers*

*number of registers* is a field of *word RAM*: the entry of *word RAM* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L166) · `OAI.WLTime.RAM.registers` · field of `OAI.WLTime.RAM`

## *word RAM running time*

*Setting A.*

By definition, *word RAM running time*(A, n, w) = (*least witness* if *RAM halts*(A, n, w), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L216) · `OAI.WLTime.RAM.time`

## *word length*

*word length* is a field of *word RAM*: the entry of *word RAM* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L169) · `OAI.WLTime.RAM.width` · field of `OAI.WLTime.RAM`

## *RAM instruction*

Let R and P be natural numbers. Let K = *RAM instruction*(R, P).

All of the following hold:
- *halt*(R, P, answer) is an element of K for every Boolean answer.
- *jump*(R, pc) is an element of K for every pc ∈ {0, …, P − 1}.
- Let op be an element of *word operation*(R). Let next be an element of K. Then *compute*(op, next) is an element of K.
- Let dest and addr be elements of {0, …, R − 1}. Let next be an element of K. Then *load*(dest, addr, next) is an element of K.
- Let addr and src be elements of {0, …, R − 1}. Let next be an element of K. Then *store*(addr, src, next) is an element of K.
- Let reg ∈ {0, …, R − 1}. Let yes and no be elements of K. Then *branch on zero*(reg, yes, no) is an element of K.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L151) · `OAI.WLTime.RAMInstruction`

## *TM accepts*

*Setting B.*

By definition, *TM accepts*(M, w) if and only if the following holds.

There is t ∈ ℕ such that (*state*(*Turing machine configuration at time*(M, w, t)) : ℕ) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L123) · `OAI.WLTime.TM.accepts`

## *TM halts*

*Setting B.*

By definition, *TM halts*(M, w) if and only if the following holds.

There is t ∈ ℕ such that *Turing machine configuration at time*(M, w, t) is a *halting configuration* of M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L117) · `OAI.WLTime.TM.halts`

## *TM mk*

*TM mk* is the constructor of *multitape Turing machine*: the entry of *multitape Turing machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L76) · `OAI.WLTime.TM.mk` · constructor of `OAI.WLTime.TM`

## *number of states*

*number of states* is a field of *multitape Turing machine*: the entry of *multitape Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L78) · `OAI.WLTime.TM.states` · field of `OAI.WLTime.TM`

## *number of symbols*

*number of symbols* is a field of *multitape Turing machine*: the entry of *multitape Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L79) · `OAI.WLTime.TM.symbols` · field of `OAI.WLTime.TM`

## *number of tapes*

*number of tapes* is a field of *multitape Turing machine*: the entry of *multitape Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L77) · `OAI.WLTime.TM.tapes` · field of `OAI.WLTime.TM`

## *Turing machine running time*

*Setting B.*

By definition, *Turing machine running time*(M, w) = (*least witness* if *TM halts*(M, w), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L119) · `OAI.WLTime.TM.time`

## *transition function*

*transition function* is a field of *multitape Turing machine*: the entry of *multitape Turing machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L83) · `OAI.WLTime.TM.transition` · field of `OAI.WLTime.TM`

## *logarithmic word length*

Let bits be a sequence of natural numbers.

Suppose that 0 < bits(n) for every n ∈ ℕ.

Let bound ∈ ℕ.

Suppose that bits(n) ≤ bound · (*integer binary logarithm*(n + 2) + 1) for every n ∈ ℕ.

Together, these make the *logarithmic word length* whose *bits* are bits and whose *word length constant* is bound.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L159) · `OAI.WLTime.WordWidth`

## *bits*

*bits* is a field of *logarithmic word length*: the entry of *logarithmic word length* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L160) · `OAI.WLTime.WordWidth.bits` · field of `OAI.WLTime.WordWidth`

## *self-delimiting code*

Let n ∈ ℕ. Let bits be the list of (*Boolean true* if b = 1, and *Boolean false* otherwise) for the entries b of *digits*(2, n).

Then *self-delimiting code*(n) = (*constant list*(*length*(bits), *Boolean true*) ++ [*Boolean false*]) ++ bits.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L57) · `OAI.WLTime.encodeNat`

## *color histogram*

Let n ∈ ℕ. Let c be a *replacement convention*. Let k ∈ ℕ. Let G be an element of *graph*(n). Let t ∈ ℕ.

By definition, *color histogram*(c, k, G, t) = *multiset image*(*tuple color*(c, k, G, t), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L50) · `OAI.WLTime.histogram`

## *matrix encoding*

Let n ∈ ℕ. Let G be an element of *graph*(n).

By definition, *matrix encoding*(G) = *concatenation*(*list of values*((i ↦ *list of values*((j ↦ *adjacency matrix*(G, i, j)))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L61) · `OAI.WLTime.matrixBits`

## *adjacency matrix*

Let n ∈ ℕ. Let G be an element of *graph*(n).

By definition, *adjacency matrix*(G) = *underlying element*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L17) · `OAI.WLTime.Graph.adj`

## *left*

*left* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L68) · `OAI.WLTime.Move.left` · constructor of `OAI.WLTime.Move`

## *right*

*right* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L68) · `OAI.WLTime.Move.right` · constructor of `OAI.WLTime.Move`

## *stay*

*stay* is a *head move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L68) · `OAI.WLTime.Move.stay` · constructor of `OAI.WLTime.Move`

## *answer*

*answer* is a field of *word RAM configuration*: the entry of *word RAM configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L180) · `OAI.WLTime.RAM.Config.answer` · field of `OAI.WLTime.RAM.Config`

## *word RAM configuration at time*

*Setting A.* Let t ∈ ℕ.

By definition, *word RAM configuration at time*(A, n, w, t) = (*next word RAM configuration*(A) applied t times to *initial word RAM configuration*(A, n, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L210) · `OAI.WLTime.RAM.run`

## *branch on zero*

Let R and P be natural numbers. Let reg ∈ {0, …, R − 1}. Let yes and no be elements of *RAM instruction*(R, P).

Then *branch on zero*(reg, yes, no) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L157) · `OAI.WLTime.RAMInstruction.branchZero` · constructor of `OAI.WLTime.RAMInstruction`

## *compute*

Let R and P be natural numbers. Let op be an element of *word operation*(R). Let next be an element of *RAM instruction*(R, P).

Then *compute*(op, next) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L154) · `OAI.WLTime.RAMInstruction.compute` · constructor of `OAI.WLTime.RAMInstruction`

## *halt*

Let R and P be natural numbers. Let answer be a Boolean.

Then *halt*(R, P, answer) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L152) · `OAI.WLTime.RAMInstruction.halt` · constructor of `OAI.WLTime.RAMInstruction`

## *jump*

Let R and P be natural numbers. Let pc ∈ {0, …, P − 1}.

Then *jump*(R, pc) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L153) · `OAI.WLTime.RAMInstruction.jump` · constructor of `OAI.WLTime.RAMInstruction`

## *load*

Let R and P be natural numbers. Let dest and addr be elements of {0, …, R − 1}. Let next be an element of *RAM instruction*(R, P).

Then *load*(dest, addr, next) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L155) · `OAI.WLTime.RAMInstruction.load` · constructor of `OAI.WLTime.RAMInstruction`

## *store*

Let R and P be natural numbers. Let addr and src be elements of {0, …, R − 1}. Let next be an element of *RAM instruction*(R, P).

Then *store*(addr, src, next) is an element of *RAM instruction*(R, P).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L156) · `OAI.WLTime.RAMInstruction.store` · constructor of `OAI.WLTime.RAMInstruction`

## *state*

*state* is a field of *Turing machine configuration*: the entry of *Turing machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L89) · `OAI.WLTime.TM.Config.state` · field of `OAI.WLTime.TM.Config`

## *halting configuration*

*Setting C.*

By definition, C is a *halting configuration* of M if and only if the following holds.

(*state*(C) : ℕ) = 1 or (*state*(C) : ℕ) = 2.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L103) · `OAI.WLTime.TM.halted`

## *Turing machine configuration at time*

*Setting B.* Let t ∈ ℕ.

By definition, *Turing machine configuration at time*(M, w, t) = (*next Turing machine configuration*(M) applied t times to *initial Turing machine configuration*(M, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L115) · `OAI.WLTime.TM.run`

## *word operation*

Let R ∈ ℕ. Let apply be a function assigning to each w ∈ ℕ a function from ({0, …, R − 1} → *word*(w)) and {0, …, R − 1} to *word*(w). Let implementation be a *multitape Turing machine*. Let exponent and constant be natural numbers.

Suppose that for every w ∈ ℕ, *outputs*(implementation, *self-delimiting code*(w) ++ *register bit string*(a), *register bit string*(apply(w, a))) for every function a from {0, …, R − 1} to *word*(w). Suppose that for every w ∈ ℕ, *Turing machine running time*(implementation, *self-delimiting code*(w) ++ *register bit string*(a)) ≤ constant · (w + 1)<sup>exponent</sup> for every function a from {0, …, R − 1} to *word*(w).

Together, these make the element of *word operation*(R) whose *apply* is apply, whose *implementing machine* is implementation, whose *time exponent* is exponent and whose *time constant* is constant.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L141) · `OAI.WLTime.WordOperation`

## *word length constant*

*word length constant* is a field of *logarithmic word length*: the entry of *logarithmic word length* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L162) · `OAI.WLTime.WordWidth.bound` · field of `OAI.WLTime.WordWidth`

## *word width mk*

*word width mk* is the constructor of *logarithmic word length*: the entry of *logarithmic word length* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L159) · `OAI.WLTime.WordWidth.mk` · constructor of `OAI.WLTime.WordWidth`

## *tuple color*

Let n ∈ ℕ.

All of the following hold:
- Let c be a *replacement convention*. Let k ∈ ℕ. Let G be an element of *graph*(n). Let x be a function from {0, …, k − 1} to {0, …, n − 1}. Then *tuple color*(c, k, G, 0, x) = ((i ↦ (j ↦ (*Boolean true* if x(i) = x(j), and *Boolean false* otherwise))), (i ↦ (j ↦ *adjacency matrix*(G, x(i), x(j))))).
- Let k ∈ ℕ. Let G be an element of *graph*(n). Let x be a function from {0, …, k − 1} to {0, …, n − 1}. Let t ∈ ℕ. Then *tuple color*(*joint convention*, k, G, t + 1, x) = (*tuple color*(*joint convention*, k, G, t, x), *multiset image*((z ↦ (i ↦ *tuple color*(*joint convention*, k, G, t, (x with i sent to z)))), *underlying multiset*(*full set*))).
- Let k ∈ ℕ. Let G be an element of *graph*(n). Let x be a function from {0, …, k − 1} to {0, …, n − 1}. Let t ∈ ℕ. Then *tuple color*(*separate convention*, k, G, t + 1, x) = (*tuple color*(*separate convention*, k, G, t, x), (i ↦ *multiset image*((z ↦ *tuple color*(*separate convention*, k, G, t, (x with i sent to z))), *underlying multiset*(*full set*)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L39) · `OAI.WLTime.tupleColor`

## *word RAM configuration*

Let A be a *word RAM*. Let n ∈ ℕ. Let pc ∈ {0, …, *number of program locations*(A) − 1}. Let registers be a function from {0, …, *number of registers*(A) − 1} to *word*(*bits*(*word length*(A), n)). Let memory be a function from *word*(*bits*(*word length*(A), n)) to *word*(*bits*(*word length*(A), n)). Let answer be an optional element of Bool.

Together, these make the element of *word RAM configuration*(A, n) whose *program counter* is pc, whose *register contents* are registers, whose *memory* is memory and whose *answer* is answer.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L176) · `OAI.WLTime.RAM.Config`

## *memory*

*memory* is a field of *word RAM configuration*: the entry of *word RAM configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L179) · `OAI.WLTime.RAM.Config.memory` · field of `OAI.WLTime.RAM.Config`

## *program counter*

*program counter* is a field of *word RAM configuration*: the entry of *word RAM configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L177) · `OAI.WLTime.RAM.Config.pc` · field of `OAI.WLTime.RAM.Config`

## *register contents*

*register contents* is a field of *word RAM configuration*: the entry of *word RAM configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L178) · `OAI.WLTime.RAM.Config.registers` · field of `OAI.WLTime.RAM.Config`

## *initial word RAM configuration*

*Setting A.*

By definition, *initial word RAM configuration*(A, n, w) = (the *word RAM configuration* whose *program counter* is *bounded index*(0, *positive location count proof*(A)), whose *register contents* are (the constant function *bounded index*(0, *proof 1*(A, n))), whose *memory* is *packed input word*(*bits*(*word length*(A), n), w) and whose *answer* is *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L186) · `OAI.WLTime.RAM.initial`

## *next word RAM configuration*

Let A be a *word RAM*. Let n ∈ ℕ. Let C be an element of *word RAM configuration*(A, n). Let K = *program*(A, *program counter*(C)).

Then *next word RAM configuration*(A, C) = (C if *answer*(C) = *some*(b), and *result of executing*(A, K, C) if *answer*(C) = *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L205) · `OAI.WLTime.RAM.step`

## *Turing machine configuration*

Let M be a *multitape Turing machine*. Let state ∈ {0, …, *number of states*(M) − 1}. Let head be a function from {0, …, *number of tapes*(M) − 1} to ℤ. Let tape be a function from {0, …, *number of tapes*(M) − 1} and ℤ to {0, …, *number of symbols*(M) − 1}.

Together, these make the element of *Turing machine configuration*(M) whose *state* is state, whose *head* is head and whose *tape* is tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L88) · `OAI.WLTime.TM.Config`

## *head*

*head* is a field of *Turing machine configuration*: the entry of *Turing machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L90) · `OAI.WLTime.TM.Config.head` · field of `OAI.WLTime.TM.Config`

## *tape*

*tape* is a field of *Turing machine configuration*: the entry of *Turing machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L91) · `OAI.WLTime.TM.Config.tape` · field of `OAI.WLTime.TM.Config`

## *initial Turing machine configuration*

*Setting B.*

By definition, *initial Turing machine configuration*(M, w) = (the *Turing machine configuration* whose *state* is *bounded index*(0, *initial proof 3*(M)), whose *head* is (the constant function 0) and whose *tape* is (a ∈ {0, …, *number of tapes*(M) − 1} ↦ (z ↦ (*Boolean symbol*(M, *entry with default*(w, *nonnegative part*(z), *Boolean false*)) if (a : ℕ) = 0 and 0 ≤ z and *nonnegative part*(z) < *length*(w), and *bounded index*(0, *initial proof 4*(M)) otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L97) · `OAI.WLTime.TM.initial`

## *outputs*

Let M be a *multitape Turing machine*. Let input and output be lists of Booleans.

By definition, *outputs*(M, input, output) if and only if the following holds.

All of the following hold:
- *TM halts*(M, input).
- *tape*(*Turing machine configuration at time*(M, input, *Turing machine running time*(M, input)), *bounded index*(0, *positive tape count proof*(M)), i) = *Boolean symbol*(M, *list entry*(output, i)) for every i ∈ {0, …, *length*(output) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L126) · `OAI.WLTime.TM.outputs`

## *next Turing machine configuration*

*Setting C.* Let tr = *transition function*(M, *state*(C), (a ↦ *tape*(C, a, *head*(C, a)))).

Then *next Turing machine configuration*(M, C) = (C if C is a *halting configuration* of M, and (the *Turing machine configuration* whose *state* is (the first component of tr), whose *head* is (a ↦ *head*(C, a) + *displacement*(*second projection*((the second component of tr), a))) and whose *tape* is (a ↦ (z ↦ (*first projection*((the second component of tr), a) if z = *head*(C, a), and *tape*(C, a, z) otherwise)))) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L108) · `OAI.WLTime.TM.step`

## *word*

Let w ∈ ℕ.

By definition, elements of *word*(w) are elements of {0, …, (2<sup>w</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L133) · `OAI.WLTime.Word`

## *apply*

*apply* is a field of *word operation*: the entry of *word operation* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L142) · `OAI.WLTime.WordOperation.apply` · field of `OAI.WLTime.WordOperation`

## *time constant*

*time constant* is a field of *word operation*: the entry of *word operation* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L145) · `OAI.WLTime.WordOperation.constant` · field of `OAI.WLTime.WordOperation`

## *time exponent*

*time exponent* is a field of *word operation*: the entry of *word operation* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L144) · `OAI.WLTime.WordOperation.exponent` · field of `OAI.WLTime.WordOperation`

## *implementing machine*

*implementing machine* is a field of *word operation*: the entry of *word operation* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L143) · `OAI.WLTime.WordOperation.implementation` · field of `OAI.WLTime.WordOperation`

## *word operation mk*

*word operation mk* is the constructor of *word operation*: the entry of *word operation* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L141) · `OAI.WLTime.WordOperation.mk` · constructor of `OAI.WLTime.WordOperation`

## *register bit string*

Let R and w be natural numbers. Let a be a function from {0, …, R − 1} to *word*(w).

By definition, *register bit string*(a) = *concatenation*(*list of values*((i ↦ *bit list*(a(i))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L138) · `OAI.WLTime.registerBits`

## *displacement*

*displacement*(*left*) = −1 and *displacement*(*stay*) = 0 and *displacement*(*right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L71) · `OAI.WLTime.Move.displacement`

## *RAM config mk*

*RAM config mk* is the constructor of *word RAM configuration*: the entry of *word RAM configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L176) · `OAI.WLTime.RAM.Config.mk` · constructor of `OAI.WLTime.RAM.Config`

## *result of executing*

Let A be a *word RAM*. Let n ∈ ℕ. Let x be an element of *word RAM configuration*(A, n). Let K = *register contents*(x). Let N = *memory*(x). Let Q = *answer*(x). Let U = *program counter*(x).

All of the following hold:
- *result of executing*(A, *halt*(*number of registers*(A), *number of program locations*(A), b), x) = (the *word RAM configuration* whose *program counter* is U, whose *register contents* are K, whose *memory* is N and whose *answer* is *some*(b)) for every Boolean b.
- *result of executing*(A, *jump*(*number of registers*(A), p), x) = (the *word RAM configuration* whose *program counter* is p, whose *register contents* are K, whose *memory* is N and whose *answer* is Q) for every p ∈ {0, …, *number of program locations*(A) − 1}.
- Let op be an element of *word operation*(*number of registers*(A)). Let next be an element of *RAM instruction*(*number of registers*(A), *number of program locations*(A)). Then *result of executing*(A, *compute*(op, next), x) = *result of executing*(A, next, (the *word RAM configuration* whose *program counter* is U, whose *register contents* are *apply*(op, *bits*(*word length*(A), n), K), whose *memory* is N and whose *answer* is Q)).
- Let dest and addr be elements of {0, …, *number of registers*(A) − 1}. Let next be an element of *RAM instruction*(*number of registers*(A), *number of program locations*(A)). Then *result of executing*(A, *load*(dest, addr, next), x) = *result of executing*(A, next, (the *word RAM configuration* whose *program counter* is U, whose *register contents* are (K with dest sent to N(K(addr))), whose *memory* is N and whose *answer* is Q)).
- Let addr and src be elements of {0, …, *number of registers*(A) − 1}. Let next be an element of *RAM instruction*(*number of registers*(A), *number of program locations*(A)). Then *result of executing*(A, *store*(addr, src, next), x) = *result of executing*(A, next, (the *word RAM configuration* whose *program counter* is U, whose *register contents* are K, whose *memory* is (N with K(addr) sent to K(src)) and whose *answer* is Q)).
- Let reg ∈ {0, …, *number of registers*(A) − 1}. Let yes and no be elements of *RAM instruction*(*number of registers*(A), *number of program locations*(A)). Then *result of executing*(A, *branch on zero*(reg, yes, no), x) = (*result of executing*(A, yes, x) if K(reg) = 0, and *result of executing*(A, no, x) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L192) · `OAI.WLTime.RAM.execute`

## *positive location count proof*

Let M be a *word RAM*.

Then 0 < *number of program locations*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L168) · `OAI.WLTime.RAM.locations_pos` · field of `OAI.WLTime.RAM`

## *packed input word*

Let w ∈ ℕ. Let input be a list of Booleans. Let a be an element of *word*(w).

By definition, *packed input word*(w, input, a) = ⟨(the sum of (2<sup>i</sup> if *entry with default*(input, w · a + i, *Boolean false*) = *Boolean true*, and 0 otherwise) over all i ∈ {0, 1, …, w − 1}) mod (2<sup>w</sup>)⟩.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L182) · `OAI.WLTime.RAM.packedWord`

## *TM config mk*

*TM config mk* is the constructor of *Turing machine configuration*: the entry of *Turing machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L88) · `OAI.WLTime.TM.Config.mk` · constructor of `OAI.WLTime.TM.Config`

## *Boolean symbol*

Let M be a *multitape Turing machine*. Let b be a Boolean.

By definition, *Boolean symbol*(M, b) = (*bounded index*(2, *symbol proof 3*(M)) if b = *Boolean true*, and *bounded index*(1, *symbol proof 4*(M)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L93) · `OAI.WLTime.TM.symbol`

## *positive tape count proof*

Let M be a *multitape Turing machine*.

Then 0 < *number of tapes*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L80) · `OAI.WLTime.TM.tapes_pos` · field of `OAI.WLTime.TM`

## *bit list*

Let w ∈ ℕ. Let a be an element of *word*(w).

By definition, *bit list*(a) = *list of values*((i ∈ {0, …, w − 1} ↦ *binary digit of*(a, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WeisfeilerLeman.lean#L135) · `OAI.WLTime.wordBits`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean symbol* | `OAI.WLTime.TM.symbol` |
| *Boolean true* | `Bool.true` |
| *RAM accepts* | `OAI.WLTime.RAM.accepts` |
| *RAM config mk* | `OAI.WLTime.RAM.Config.mk` |
| *RAM halts* | `OAI.WLTime.RAM.halts` |
| *RAM instruction* | `OAI.WLTime.RAMInstruction` |
| *RAM mk* | `OAI.WLTime.RAM.mk` |
| *TM accepts* | `OAI.WLTime.TM.accepts` |
| *TM config mk* | `OAI.WLTime.TM.Config.mk` |
| *TM halts* | `OAI.WLTime.TM.halts` |
| *TM mk* | `OAI.WLTime.TM.mk` |
| *Turing machine configuration* | `OAI.WLTime.TM.Config` |
| *Turing machine configuration at time* | `OAI.WLTime.TM.run` |
| *Turing machine model* | `OAI.WLTime.Model.turing` |
| *Turing machine running time* | `OAI.WLTime.TM.time` |
| *Weisfeiler-Leman equivalent* | `OAI.WLTime.Equivalent` |
| *accepts* | `OAI.WLTime.Model.accepts` |
| *adjacency matrix* | `OAI.WLTime.Graph.adj` |
| *answer* | `OAI.WLTime.RAM.Config.answer` |
| *apply* | `OAI.WLTime.WordOperation.apply` |
| *binary digit of* | `Nat.testBit` |
| *bit list* | `OAI.WLTime.wordBits` |
| *bits* | `OAI.WLTime.WordWidth.bits` |
| *bounded index* | `Fin.mk` |
| *branch on zero* | `OAI.WLTime.RAMInstruction.branchZero` |
| *color histogram* | `OAI.WLTime.histogram` |
| *compute* | `OAI.WLTime.RAMInstruction.compute` |
| *concatenation* | `List.flatten` |
| *constant list* | `List.replicate` |
| *contains* | `OAI.WLTime.InputClass.contains` |
| *decides Weisfeiler-Leman equivalence* | `OAI.WLTime.Decides` |
| *diameter-two inputs* | `OAI.WLTime.InputClass.diameterTwo` |
| *digits* | `Nat.digits` |
| *displacement* | `OAI.WLTime.Move.displacement` |
| *entry with default* | `List.getD` |
| *first projection* | `Prod.fst` |
| *full set* | `Finset.univ` |
| *graph* | `OAI.WLTime.Graph` |
| *halt* | `OAI.WLTime.RAMInstruction.halt` |
| *halting configuration* | `OAI.WLTime.TM.halted` |
| *halts* | `OAI.WLTime.Model.halts` |
| *has a value* | `Option.isSome` |
| *head* | `OAI.WLTime.TM.Config.head` |
| *head move* | `OAI.WLTime.Move` |
| *implementing machine* | `OAI.WLTime.WordOperation.implementation` |
| *initial Turing machine configuration* | `OAI.WLTime.TM.initial` |
| *initial proof 3* | `OAI.WLTime.TM.initial._proof_3` |
| *initial proof 4* | `OAI.WLTime.TM.initial._proof_4` |
| *initial word RAM configuration* | `OAI.WLTime.RAM.initial` |
| *input class* | `OAI.WLTime.InputClass` |
| *integer binary logarithm* | `Nat.log2` |
| *joint convention* | `OAI.WLTime.Convention.joint` |
| *jump* | `OAI.WLTime.RAMInstruction.jump` |
| *least witness* | `Nat.find` |
| *left* | `OAI.WLTime.Move.left` |
| *length* | `List.length` |
| *list entry* | `List.get` |
| *list of values* | `List.ofFn` |
| *load* | `OAI.WLTime.RAMInstruction.load` |
| *logarithmic word length* | `OAI.WLTime.WordWidth` |
| *machine model* | `OAI.WLTime.Model` |
| *matrix encoding* | `OAI.WLTime.matrixBits` |
| *memory* | `OAI.WLTime.RAM.Config.memory` |
| *multiset image* | `Multiset.map` |
| *multitape Turing machine* | `OAI.WLTime.TM` |
| *next Turing machine configuration* | `OAI.WLTime.TM.step` |
| *next word RAM configuration* | `OAI.WLTime.RAM.step` |
| *none* | `Option.none` |
| *nonnegative part* | `Int.toNat` |
| *number of program locations* | `OAI.WLTime.RAM.locations` |
| *number of registers* | `OAI.WLTime.RAM.registers` |
| *number of states* | `OAI.WLTime.TM.states` |
| *number of symbols* | `OAI.WLTime.TM.symbols` |
| *number of tapes* | `OAI.WLTime.TM.tapes` |
| *of diameter at most two* | `OAI.WLTime.Graph.diameterTwo` |
| *outputs* | `OAI.WLTime.TM.outputs` |
| *packed input word* | `OAI.WLTime.RAM.packedWord` |
| *pair encoding* | `OAI.WLTime.encodePair` |
| *positive location count proof* | `OAI.WLTime.RAM.locations_pos` |
| *positive tape count proof* | `OAI.WLTime.TM.tapes_pos` |
| *program* | `OAI.WLTime.RAM.program` |
| *program counter* | `OAI.WLTime.RAM.Config.pc` |
| *proof 1* | `OAI.WLTime.RAM.initial._proof_1` |
| *register bit string* | `OAI.WLTime.registerBits` |
| *register contents* | `OAI.WLTime.RAM.Config.registers` |
| *replacement convention* | `OAI.WLTime.Convention` |
| *result of executing* | `OAI.WLTime.RAM.execute` |
| *right* | `OAI.WLTime.Move.right` |
| *running time* | `OAI.WLTime.Model.time` |
| *second projection* | `Prod.snd` |
| *self-delimiting code* | `OAI.WLTime.encodeNat` |
| *separate convention* | `OAI.WLTime.Convention.separate` |
| *some* | `Option.some` |
| *state* | `OAI.WLTime.TM.Config.state` |
| *stay* | `OAI.WLTime.Move.stay` |
| *store* | `OAI.WLTime.RAMInstruction.store` |
| *symbol proof 3* | `OAI.WLTime.TM.symbol._proof_3` |
| *symbol proof 4* | `OAI.WLTime.TM.symbol._proof_4` |
| *tape* | `OAI.WLTime.TM.Config.tape` |
| *time constant* | `OAI.WLTime.WordOperation.constant` |
| *time exponent* | `OAI.WLTime.WordOperation.exponent` |
| *transition function* | `OAI.WLTime.TM.transition` |
| *true* | `True` |
| *tuple color* | `OAI.WLTime.tupleColor` |
| *unconditional time lower bound* | `OAI.WLTime.MainClaim` |
| *underlying element* | `Subtype.val` |
| *underlying multiset* | `Finset.val` |
| *unrestricted* | `OAI.WLTime.InputClass.unrestricted` |
| *word* | `OAI.WLTime.Word` |
| *word RAM* | `OAI.WLTime.RAM` |
| *word RAM configuration* | `OAI.WLTime.RAM.Config` |
| *word RAM configuration at time* | `OAI.WLTime.RAM.run` |
| *word RAM model* | `OAI.WLTime.Model.ram` |
| *word RAM running time* | `OAI.WLTime.RAM.time` |
| *word length* | `OAI.WLTime.RAM.width` |
| *word length constant* | `OAI.WLTime.WordWidth.bound` |
| *word operation* | `OAI.WLTime.WordOperation` |
| *word operation mk* | `OAI.WLTime.WordOperation.mk` |
| *word width mk* | `OAI.WLTime.WordWidth.mk` |
| *worst-case time* | `OAI.WLTime.worstTime` |
