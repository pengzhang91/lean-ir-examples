# Glossary · Sampling and counting contingency tables with arbitrary margins (result 115)

Definitions of the labels in [the ContingencyTables readings](../ContingencyTables.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A be a *machine*. Let w be a list of *sampler tape symbols*.

### Setting B

Let m and n be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ.

### Setting C

Let I and J be types in universes u_1 and u_2, respectively. Assume that I and J are *finite*.

### Setting D

Let A be a *randomized machine*. Let w be a list of *tape symbols*. Let t ∈ ℕ. Let β be a function from {0, …, t − 1} to Bool.

## *approximate sampling in polynomial time*

By definition, *approximate sampling in polynomial time* holds if and only if the following holds.

There are a *machine* A, C ∈ ℕ and d ∈ ℕ with the following properties:
- 0 < C.
- Let m and n be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ. Suppose that (the sum of r(i) over all i ∈ {0, …, m − 1}) = (the sum of c(j) over all j ∈ {0, …, n − 1}). Let k ≥ 1. Let w = *sampling input encoding*(r, c, k). Let t = C · *sampling input size*(n, r, k)<sup>d</sup>. All of the following hold:
  - Let β be a function from {0, …, t − 1} to Bool. Then there is an element X of *contingency table*(r, c) such that A *halts with table* *underlying element*(X) on input w with random bits β.
  - (the sum of |*output probability*(A, w, t, *underlying element*(X)) − ((the number of elements of *contingency table*(r, c) : ℝ)⁻¹)| over all elements X of *contingency table*(r, c)) / 2 ≤ (2<sup>k</sup>)⁻¹.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L146) · `OAI.ContingencyTables.Algorithms.BoundedSamplingStatement`

## *exact uniform sampling*

Let U = *unconditional summation*(ℕ).

By definition, *exact uniform sampling* holds if and only if the following holds.

There are a *machine* A, C ∈ ℕ and d ∈ ℕ with the following properties:
- 0 < C.
- Let m and n be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ. Suppose that (the sum of r(i) over all i ∈ {0, …, m − 1}) = (the sum of c(j) over all j ∈ {0, …, n − 1}). Let w = *margins encoding*(r, c). Let tail = (t ↦ 1 − *halting probability*(A, w, t)). All of the following hold:
  - Let t ∈ ℕ. Let β be a function from {0, …, t − 1} to Bool. Suppose that *running state*(*run*(A, w, β)) = *none*. Then there is an element X of *contingency table*(r, c) such that A *halts with table* *underlying element*(X) on input w with random bits β.
  - *output probability*(A, w, t, *underlying element*(X)) → (the number of elements of *contingency table*(r, c) : ℝ)⁻¹ as t → ∞ in ℕ for every element X of *contingency table*(r, c).
  - *halting probability*(A, w) *tends to* the *neighbourhood filter* of 1 along *filter at infinity*.
  - tail is *summable* along U.
  - In ℝ, *infinite sum*(tail, U) ≤ C · *sampling input size*(n, r, 0)<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L159) · `OAI.ContingencyTables.Algorithms.ExactSamplingStatement`

## *FPRAS for cell-bounded tables*

By definition, *FPRAS for cell-bounded tables* holds if and only if the following holds.

There are a *machine* A, C ∈ ℕ and d ∈ ℕ with the following properties:
- 0 < C.
- Let m and n be natural numbers. Suppose that 0 < m. Suppose that 0 < n. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ. Let b be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ. Suppose that (the sum of r(i) over all i ∈ {0, …, m − 1}) = (the sum of c(j) over all j ∈ {0, …, n − 1}). Let ε and δ be rational numbers. Suppose that 0 < ε. Suppose that ε < 1. Suppose that 0 < δ. Suppose that δ < 1. Let w = *counting input encoding*(r, c, b, ε, δ). Let t = *counting time bound*(C, d, r, c, b, ε, δ). All of the following hold:
  - Let β be a function from {0, …, t − 1} to Bool. Then there is q ∈ ℚ such that 0 ≤ q and A *halts with output* q on input w with random bits β.
  - Suppose that *number of cell-bounded tables*(r, c, b) = 0. Let β be a function from {0, …, t − 1} to Bool. Then A *halts with output* 0 on input w with random bits β.
  - #*good counting tapes*(A, r, c, b, ε, δ, t) / 2<sup>t</sup> ≥ 1 − δ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L192) · `OAI.ContingencyTables.Algorithms.CountingStatement`

## *machine*

By definition, *machines* are *randomized machines*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L103) · `OAI.ContingencyTables.Algorithms.Machine`

## *halts with table*

*Setting A.* Let t, m and n be natural numbers. Let β be a function from {0, …, t − 1} to Bool. Let X be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ.

By definition, A *halts with table* X on input w with random bits β if and only if the following holds.

*running state*(*run*(A, w, β)) = *none* and *head and right part*(*tape contents*(*run*(A, w, β))) = *blank-padded list*(*matrix encoding*(X)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L124) · `OAI.ContingencyTables.Algorithms.OutputsTable`

## *number of cell-bounded tables*

*Setting B.* Let b be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ.

By definition, *number of cell-bounded tables*(r, c, b) = (the number of elements of *cell-bounded table*(r, c, b)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L176) · `OAI.ContingencyTables.Algorithms.count`

## *counting time bound*

Let C, d, m and n be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ. Let b be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ. Let ε and δ be rational numbers.

By definition, *counting time bound*(C, d, r, c, b, ε, δ) = C · (*length*(*counting input encoding*(r, c, b, ε, δ)) + *natural ceiling*(ε⁻¹) + *ceiling logarithm*(2, *natural ceiling*(δ⁻¹)) + 1)<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L179) · `OAI.ContingencyTables.Algorithms.countingTime`

## *counting input encoding*

*Setting B.* Let b be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ. Let ε and δ be rational numbers.

By definition, *counting input encoding*(r, c, b, ε, δ) = ((*margins encoding*(r, c) ++ *matrix encoding*(b)) ++ *rational encoding*(ε)) ++ *rational encoding*(δ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L117) · `OAI.ContingencyTables.Algorithms.encodeCountingInput`

## *margins encoding*

*Setting B.*

By definition, *margins encoding*(r, c) = ((*number encoding*(m) ++ *number encoding*(n)) ++ *concatenation*(*list of values*((i ↦ *number encoding*(r(i)))))) ++ *concatenation*(*list of values*((j ↦ *number encoding*(c(j))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L109) · `OAI.ContingencyTables.Algorithms.encodeMargins`

## *sampling input encoding*

*Setting B.* Let k ∈ ℕ.

By definition, *sampling input encoding*(r, c, k) = *margins encoding*(r, c) ++ *number encoding*(k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L114) · `OAI.ContingencyTables.Algorithms.encodeSamplingInput`

## *good counting tapes*

Let A be a *machine*. Let m and n be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let c be a function from {0, …, n − 1} to ℕ. Let b be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ. Let ε and δ be rational numbers. Let t ∈ ℕ.

By definition, *good counting tapes*(A, r, c, b, ε, δ, t) = {β ∈ *full set* : there is q ∈ ℚ such that A *halts with output* q on input *counting input encoding*(r, c, b, ε, δ) with random bits β and (1 − ε) · *number of cell-bounded tables*(r, c, b) ≤ q ≤ (1 + ε) · *number of cell-bounded tables*(r, c, b)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L184) · `OAI.ContingencyTables.Algorithms.goodCountingTapes`

## *halting probability*

*Setting A.* Let t ∈ ℕ.

By definition, *halting probability*(A, w, t) = (the number of functions β from {0, …, t − 1} to Bool such that *running state*(*run*(A, w, β)) = *none*) / 2<sup>t</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L138) · `OAI.ContingencyTables.Algorithms.haltMass`

## *sampling input size*

Let n and m be natural numbers. Let r be a function from {0, …, m − 1} to ℕ. Let k ∈ ℕ.

By definition, *sampling input size*(n, r, k) = m + n + *ceiling logarithm*(2, (the sum of r(i) over all i ∈ {0, …, m − 1}) + 1) + k + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L143) · `OAI.ContingencyTables.Algorithms.samplingSize`

## *output probability*

*Setting A.* Let t, m and n be natural numbers. Let X be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ.

By definition, *output probability*(A, w, t, X) = (the number of functions β from {0, …, t − 1} to Bool such that A *halts with table* X on input w with random bits β) / 2<sup>t</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L132) · `OAI.ContingencyTables.Algorithms.tableMass`

## *contingency table*

*Setting C.* Let r be a function from I to ℕ. Let c be a function from J to ℕ.

By definition, elements of *contingency table*(r, c) are members of (the set of functions X from I and J to ℕ such that X has *margins* with row sums r and column sums c).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L64) · `OAI.ContingencyTables.Table`

## *running state*

*running state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L26) · `OAI.MatchingFPRAS.Configuration.state` · field of `OAI.MatchingFPRAS.Configuration`

## *halts with output*

*Setting D.* Let q ∈ ℚ.

By definition, A *halts with output* q on input w with random bits β if and only if the following holds.

*running state*(*run*(A, w, β)) = *none* and *head and right part*(*tape contents*(*run*(A, w, β))) = *blank-padded list*(*rational encoding*(q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L49) · `OAI.MatchingFPRAS.Outputs`

## *run*

*Setting D.*

By definition, *run*(A, w, β) = *left fold*(*step*(A), *start configuration*(A, w), *list of values*(β)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L44) · `OAI.MatchingFPRAS.run`

## *sampler tape symbol*

By definition, *sampler tape symbols* are *tape symbols*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L104) · `OAI.ContingencyTables.Algorithms.Symbol`

## *matrix encoding*

Let m and n be natural numbers. Let X be a function from {0, …, m − 1} and {0, …, n − 1} to ℕ.

By definition, *matrix encoding*(X) = *concatenation*(*list of values*((i ↦ *concatenation*(*list of values*((j ↦ *number encoding*(X(i, j)))))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L106) · `OAI.ContingencyTables.Algorithms.encodeMatrix`

## *cell-bounded table*

*Setting C.* Let r be a function from I to ℕ. Let c be a function from J to ℕ. Let b be a function from I and J to ℕ.

By definition, elements of *cell-bounded table*(r, c, b) are members of (the set of elements X of *contingency table*(r, c) such that for every element i of I, *underlying element*(X, i, j) ≤ b(i, j) for every element j of J).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L66) · `OAI.ContingencyTables.BoundedTable`

## *margins*

*Setting C.* Let X be a function from I and J to ℕ. Let r be a function from I to ℕ. Let c be a function from J to ℕ.

By definition, X has *margins* with row sums r and column sums c if and only if the following holds.

All of the following hold:
- (the sum of X(i, j) over all elements j of J) = r(i) for every element i of I.
- (the sum of X(i, j) over all elements i of I) = c(j) for every element j of J.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L61) · `OAI.ContingencyTables.HasMargins`

## *machine configuration*

Let A be a *randomized machine*. Let state be an optional element of {0, …, *largest state index*(A)}. Let tape be an element of *Turing tape*(*tape symbol*).

Together, these make the element of *machine configuration*(A) whose *running state* is state and whose *tape contents* are tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L25) · `OAI.MatchingFPRAS.Configuration`

## *tape contents*

*tape contents* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L27) · `OAI.MatchingFPRAS.Configuration.tape` · field of `OAI.MatchingFPRAS.Configuration`

## *randomized machine*

Let states ∈ ℕ. Let transition be a function from {0, …, states}, *tape symbol* and Bool to optional elements of ({0, …, states} × *tape instruction*(*tape symbol*)).

Together, these make the *randomized machine* whose *largest state index* is states and whose *transition* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L19) · `OAI.MatchingFPRAS.RandomMachine`

## *largest state index*

*largest state index* is a field of *randomized machine*: the entry of *randomized machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L21) · `OAI.MatchingFPRAS.RandomMachine.states` · field of `OAI.MatchingFPRAS.RandomMachine`

## *tape symbol*

By definition, *tape symbols* are elements of {0, …, 7}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L7) · `OAI.MatchingFPRAS.Symbol`

## *rational encoding*

Let q ∈ ℚ.

By definition, *rational encoding*(q) = *integer encoding*(the *numerator* of q) ++ *number encoding*(the *denominator* of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L16) · `OAI.MatchingFPRAS.encodeRat`

## *start configuration*

Let A be a *randomized machine*. Let w be a list of *tape symbols*.

By definition, *start configuration*(A, w) = (the *machine configuration* whose *running state* is *some*(0) and whose *tape contents* are *tape holding*(w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L41) · `OAI.MatchingFPRAS.initial`

## *step*

Let A be a *randomized machine*. Let S = *largest state index*(A). Let c be an element of *machine configuration*(A). Let T = *tape contents*(c). Let H = *head symbol*(T). Let bit be a Boolean.

Then *step*(A, c, bit) = (c if *running state*(c) = *none*, and ((the *machine configuration* whose *running state* is *none* and whose *tape contents* are T) if *transition*(A, s, H, bit) = *none*, and (the *machine configuration* whose *running state* is *some*(s') and whose *tape contents* are (*tape after moving*(d, T) if action = *move instruction*(d), and *tape after writing*(a, T) if action = *write instruction*(a))) if *transition*(A, s, H, bit) = *some*((s', action))) if *running state*(c) = *some*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L29) · `OAI.MatchingFPRAS.tick`

## *configuration mk*

*configuration mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L25) · `OAI.MatchingFPRAS.Configuration.mk` · constructor of `OAI.MatchingFPRAS.Configuration`

## *random machine mk*

*random machine mk* is the constructor of *randomized machine*: the entry of *randomized machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L20) · `OAI.MatchingFPRAS.RandomMachine.mk` · constructor of `OAI.MatchingFPRAS.RandomMachine`

## *transition*

*transition* is a field of *randomized machine*: the entry of *randomized machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContingencyTables.lean#L22) · `OAI.MatchingFPRAS.RandomMachine.transition` · field of `OAI.MatchingFPRAS.RandomMachine`

## Labels without a checked definition

- *integer encoding* `OAI.MatchingFPRAS.encodeInt`: no reading yet (ValueError: the numeral 4 of a type that wraps around may be another number, which a reading does not write yet)
- *number encoding* `OAI.MatchingFPRAS.encodeNat`: no reading yet (ValueError: the numeral 1 of a type that wraps around may be another number, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *FPRAS for cell-bounded tables* | `OAI.ContingencyTables.Algorithms.CountingStatement` |
| *Turing tape* | `Turing.Tape` |
| *approximate sampling in polynomial time* | `OAI.ContingencyTables.Algorithms.BoundedSamplingStatement` |
| *blank-padded list* | `Turing.ListBlank.mk` |
| *ceiling logarithm* | `Nat.clog` |
| *cell-bounded table* | `OAI.ContingencyTables.BoundedTable` |
| *concatenation* | `List.flatten` |
| *configuration mk* | `OAI.MatchingFPRAS.Configuration.mk` |
| *contingency table* | `OAI.ContingencyTables.Table` |
| *counting input encoding* | `OAI.ContingencyTables.Algorithms.encodeCountingInput` |
| *counting time bound* | `OAI.ContingencyTables.Algorithms.countingTime` |
| *denominator* | `Rat.den` |
| *exact uniform sampling* | `OAI.ContingencyTables.Algorithms.ExactSamplingStatement` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Fintype` |
| *full set* | `Finset.univ` |
| *good counting tapes* | `OAI.ContingencyTables.Algorithms.goodCountingTapes` |
| *halting probability* | `OAI.ContingencyTables.Algorithms.haltMass` |
| *halts with output* | `OAI.MatchingFPRAS.Outputs` |
| *halts with table* | `OAI.ContingencyTables.Algorithms.OutputsTable` |
| *head and right part* | `Turing.Tape.right₀` |
| *head symbol* | `Turing.Tape.head` |
| *infinite sum* | `tsum` |
| *integer encoding* | `OAI.MatchingFPRAS.encodeInt` |
| *largest state index* | `OAI.MatchingFPRAS.RandomMachine.states` |
| *left fold* | `List.foldl` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *machine* | `OAI.ContingencyTables.Algorithms.Machine` |
| *machine configuration* | `OAI.MatchingFPRAS.Configuration` |
| *margins* | `OAI.ContingencyTables.HasMargins` |
| *margins encoding* | `OAI.ContingencyTables.Algorithms.encodeMargins` |
| *matrix encoding* | `OAI.ContingencyTables.Algorithms.encodeMatrix` |
| *move instruction* | `Turing.TM0.Stmt.move` |
| *natural ceiling* | `Nat.ceil` |
| *neighbourhood filter* | `nhds` |
| *none* | `Option.none` |
| *number encoding* | `OAI.MatchingFPRAS.encodeNat` |
| *number of cell-bounded tables* | `OAI.ContingencyTables.Algorithms.count` |
| *numerator* | `Rat.num` |
| *output probability* | `OAI.ContingencyTables.Algorithms.tableMass` |
| *random machine mk* | `OAI.MatchingFPRAS.RandomMachine.mk` |
| *randomized machine* | `OAI.MatchingFPRAS.RandomMachine` |
| *rational encoding* | `OAI.MatchingFPRAS.encodeRat` |
| *run* | `OAI.MatchingFPRAS.run` |
| *running state* | `OAI.MatchingFPRAS.Configuration.state` |
| *sampler tape symbol* | `OAI.ContingencyTables.Algorithms.Symbol` |
| *sampling input encoding* | `OAI.ContingencyTables.Algorithms.encodeSamplingInput` |
| *sampling input size* | `OAI.ContingencyTables.Algorithms.samplingSize` |
| *some* | `Option.some` |
| *start configuration* | `OAI.MatchingFPRAS.initial` |
| *step* | `OAI.MatchingFPRAS.tick` |
| *summable* | `Summable` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after writing* | `Turing.Tape.write` |
| *tape contents* | `OAI.MatchingFPRAS.Configuration.tape` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tape instruction* | `Turing.TM0.Stmt` |
| *tape symbol* | `OAI.MatchingFPRAS.Symbol` |
| *tends to* | `Filter.Tendsto` |
| *transition* | `OAI.MatchingFPRAS.RandomMachine.transition` |
| *unconditional summation* | `SummationFilter.unconditional` |
| *underlying element* | `Subtype.val` |
| *write instruction* | `Turing.TM0.Stmt.write` |
