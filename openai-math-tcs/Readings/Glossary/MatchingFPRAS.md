# Glossary · Approximate counting and entropy of perfect matchings (result 113)

Definitions of the labels in [the MatchingFPRAS readings](../MatchingFPRAS.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A be a *randomized machine*. Let w be a list of *tape symbols*. Let t ∈ ℕ. Let β be a function from {0, …, t − 1} to Bool.

## *existence of a fully polynomial randomized approximation scheme for perfect matchings*

By definition, *existence of a fully polynomial randomized approximation scheme for perfect matchings* holds if and only if the following holds.

There are a *randomized machine* A, C ∈ ℕ and d ∈ ℕ with the following properties:
- 0 < C.
- Let G be a *graph input*. Let ε and δ be rational numbers. Let E = *graph input encoding*(G, ε, δ). Suppose that 0 < ε. Suppose that ε < 1. Suppose that 0 < δ. Suppose that δ < 1 / 2. Let t = *time bound*(C, d, G, ε, δ). All of the following hold:
  - Let β be a function from {0, …, t − 1} to Bool. Then there is q ∈ ℚ such that 0 ≤ q and A *returns* q on input E with random bits β.
  - Suppose that *perfect matching count*(G) = 0. Let β be a function from {0, …, t − 1} to Bool. Then A *returns* 0 on input E with random bits β.
  - #*good random tapes*(A, G, ε, δ, t) / 2<sup>t</sup> ≥ 1 − δ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L91) · `OAI.MatchingFPRAS.MainStatement`

## *graph input*

Let n ∈ ℕ. Let edges be a finite set of pairs in {0, …, n − 1} × {0, …, n − 1}.

Suppose that (the first component of e) < (the second component of e) for every e ∈ edges.

Together, these make the *graph input* whose *vertex count* is n and whose *edges* are edges.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L7) · `OAI.MatchingFPRAS.GraphInput`

## *returns*

*Setting A.* Let q ∈ ℚ.

By definition, A *returns* q on input w with random bits β if and only if the following holds.

*running state*(*configuration after execution*(A, w, β)) = *none* and *head and right part*(*tape contents*(*configuration after execution*(A, w, β))) = *blank-padded list*(*rational encoding*(q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L74) · `OAI.MatchingFPRAS.Outputs`

## *randomized machine*

Let states ∈ ℕ. Let transition be a function from {0, …, states}, *tape symbol* and Bool to optional elements of ({0, …, states} × *tape instruction*(*tape symbol*)).

Together, these make the *randomized machine* whose *largest state index* is states and whose *transition function* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L44) · `OAI.MatchingFPRAS.RandomMachine`

## *perfect matching count*

Let G be a *graph input*.

By definition, *perfect matching count*(G) = #*set of perfect matchings*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L22) · `OAI.MatchingFPRAS.Z`

## *graph input encoding*

Let G be a *graph input*. Let ε and δ be rational numbers.

By definition, *graph input encoding*(G, ε, δ) = (((*delimited binary numeral*(the *vertex count* of G) ++ *delimited binary numeral*(#*edges*(G))) ++ *concatenated images*((e ∈ *lexicographic order*(the type ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1})) ↦ *delimited binary numeral*(↑(the first component of (*from lexicographic order*)(e))) ++ *delimited binary numeral*(↑(the second component of (*from lexicographic order*)(e)))), *sorted list*(*image under embedding*(*underlying embedding*(*to lexicographic order*), *edges*(G)), (l ↦ the property l_1 ↦ l ≤ l_1)))) ++ *rational encoding*(ε)) ++ *rational encoding*(δ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L37) · `OAI.MatchingFPRAS.encodeInput`

## *good random tapes*

Let A be a *randomized machine*. Let G be a *graph input*. Let ε and δ be rational numbers. Let t ∈ ℕ.

By definition, *good random tapes*(A, G, ε, δ, t) = {β ∈ *full set* : there is q ∈ ℚ such that A *returns* q on input *graph input encoding*(G, ε, δ) with random bits β and (1 − ε) · *perfect matching count*(G) ≤ q ≤ (1 + ε) · *perfect matching count*(G)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L84) · `OAI.MatchingFPRAS.goodTapes`

## *time bound*

Let C and d be natural numbers. Let G be a *graph input*. Let ε and δ be rational numbers.

By definition, *time bound*(C, d, G, ε, δ) = C · (*length*(*graph input encoding*(G, ε, δ)) + *natural ceiling*(ε⁻¹) + *ceiling logarithm*(2, *natural ceiling*(δ⁻¹)) + 1)<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L79) · `OAI.MatchingFPRAS.timeBound`

## *running state*

*running state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L51) · `OAI.MatchingFPRAS.Configuration.state` · field of `OAI.MatchingFPRAS.Configuration`

## *tape contents*

*tape contents* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L52) · `OAI.MatchingFPRAS.Configuration.tape` · field of `OAI.MatchingFPRAS.Configuration`

## *edges*

*edges* is a field of *graph input*: the entry of *graph input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L10) · `OAI.MatchingFPRAS.GraphInput.edges` · field of `OAI.MatchingFPRAS.GraphInput`

## *graph input mk*

*graph input mk* is the constructor of *graph input*: the entry of *graph input* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L8) · `OAI.MatchingFPRAS.GraphInput.mk` · constructor of `OAI.MatchingFPRAS.GraphInput`

## *vertex count*

*vertex count* is a field of *graph input*: the entry of *graph input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L9) · `OAI.MatchingFPRAS.GraphInput.n` · field of `OAI.MatchingFPRAS.GraphInput`

## *random machine mk*

*random machine mk* is the constructor of *randomized machine*: the entry of *randomized machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L45) · `OAI.MatchingFPRAS.RandomMachine.mk` · constructor of `OAI.MatchingFPRAS.RandomMachine`

## *largest state index*

*largest state index* is a field of *randomized machine*: the entry of *randomized machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L46) · `OAI.MatchingFPRAS.RandomMachine.states` · field of `OAI.MatchingFPRAS.RandomMachine`

## *transition function*

*transition function* is a field of *randomized machine*: the entry of *randomized machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L47) · `OAI.MatchingFPRAS.RandomMachine.transition` · field of `OAI.MatchingFPRAS.RandomMachine`

## *tape symbol*

By definition, *tape symbols* are elements of {0, …, 7}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L25) · `OAI.MatchingFPRAS.Symbol`

## *rational encoding*

Let q ∈ ℚ.

By definition, *rational encoding*(q) = *integer numeral*(the *numerator* of q) ++ *delimited binary numeral*(the *denominator* of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L34) · `OAI.MatchingFPRAS.encodeRat`

## *set of perfect matchings*

Let G be a *graph input*.

By definition, *set of perfect matchings*(G) = {x ∈ *power set*(*edges*(G)) : x is a *perfect matching* of G}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L17) · `OAI.MatchingFPRAS.perfectMatchings`

## *configuration after execution*

*Setting A.*

By definition, *configuration after execution*(A, w, β) = *left fold*(*step*(A), *initial configuration*(A, w), *list of values*(β)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L69) · `OAI.MatchingFPRAS.run`

## *machine configuration*

Let A be a *randomized machine*. Let state be an optional element of {0, …, *largest state index*(A)}. Let tape be an element of *Turing tape*(*tape symbol*).

Together, these make the element of *machine configuration*(A) whose *running state* is state and whose *tape contents* are tape.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L50) · `OAI.MatchingFPRAS.Configuration`

## *perfect matching*

Let G be a *graph input*. Let M be a finite set of pairs in {0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}.

By definition, M is a *perfect matching* of G if and only if the following holds.

All of the following hold:
- M ≤ *edges*(G).
- (the property e ↦ e ∈ M and ((the first component of e) = v or (the second component of e) = v)) is *satisfied by exactly one element* for every v ∈ {0, …, (the *vertex count* of G) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L13) · `OAI.MatchingFPRAS.Perfect`

## *initial configuration*

Let A be a *randomized machine*. Let w be a list of *tape symbols*.

By definition, *initial configuration*(A, w) = (the *machine configuration* whose *running state* is *some*(0) and whose *tape contents* are *tape holding*(w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L66) · `OAI.MatchingFPRAS.initial`

## *step*

Let A be a *randomized machine*. Let S = *largest state index*(A). Let c be an element of *machine configuration*(A). Let T = *tape contents*(c). Let H = *head symbol*(T). Let bit be a Boolean.

Then *step*(A, c, bit) = (c if *running state*(c) = *none*, and ((the *machine configuration* whose *running state* is *none* and whose *tape contents* are T) if *transition function*(A, s, H, bit) = *none*, and (the *machine configuration* whose *running state* is *some*(s') and whose *tape contents* are (*tape after moving*(d, T) if action = *move instruction*(d), and *tape after writing*(a, T) if action = *write instruction*(a))) if *transition function*(A, s, H, bit) = *some*((s', action))) if *running state*(c) = *some*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L54) · `OAI.MatchingFPRAS.tick`

## *configuration mk*

*configuration mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingFPRAS.lean#L50) · `OAI.MatchingFPRAS.Configuration.mk` · constructor of `OAI.MatchingFPRAS.Configuration`

## Labels without a checked definition

- *delimited binary numeral* `OAI.MatchingFPRAS.encodeNat`: no reading yet (ValueError: the numeral 1 of a type that wraps around may be another number, which a reading does not write yet)
- *integer numeral* `OAI.MatchingFPRAS.encodeInt`: no reading yet (ValueError: the numeral 4 of a type that wraps around may be another number, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Turing tape* | `Turing.Tape` |
| *blank-padded list* | `Turing.ListBlank.mk` |
| *ceiling logarithm* | `Nat.clog` |
| *concatenated images* | `List.flatMap` |
| *configuration after execution* | `OAI.MatchingFPRAS.run` |
| *configuration mk* | `OAI.MatchingFPRAS.Configuration.mk` |
| *delimited binary numeral* | `OAI.MatchingFPRAS.encodeNat` |
| *denominator* | `Rat.den` |
| *edges* | `OAI.MatchingFPRAS.GraphInput.edges` |
| *existence of a fully polynomial randomized approximation scheme for perfect matchings* | `OAI.MatchingFPRAS.MainStatement` |
| *from lexicographic order* | `ofLex` |
| *full set* | `Finset.univ` |
| *good random tapes* | `OAI.MatchingFPRAS.goodTapes` |
| *graph input* | `OAI.MatchingFPRAS.GraphInput` |
| *graph input encoding* | `OAI.MatchingFPRAS.encodeInput` |
| *graph input mk* | `OAI.MatchingFPRAS.GraphInput.mk` |
| *head and right part* | `Turing.Tape.right₀` |
| *head symbol* | `Turing.Tape.head` |
| *image under embedding* | `Finset.map` |
| *initial configuration* | `OAI.MatchingFPRAS.initial` |
| *integer numeral* | `OAI.MatchingFPRAS.encodeInt` |
| *largest state index* | `OAI.MatchingFPRAS.RandomMachine.states` |
| *left fold* | `List.foldl` |
| *length* | `List.length` |
| *lexicographic order* | `Lex` |
| *list of values* | `List.ofFn` |
| *machine configuration* | `OAI.MatchingFPRAS.Configuration` |
| *move instruction* | `Turing.TM0.Stmt.move` |
| *natural ceiling* | `Nat.ceil` |
| *none* | `Option.none` |
| *numerator* | `Rat.num` |
| *perfect matching* | `OAI.MatchingFPRAS.Perfect` |
| *perfect matching count* | `OAI.MatchingFPRAS.Z` |
| *power set* | `Finset.powerset` |
| *random machine mk* | `OAI.MatchingFPRAS.RandomMachine.mk` |
| *randomized machine* | `OAI.MatchingFPRAS.RandomMachine` |
| *rational encoding* | `OAI.MatchingFPRAS.encodeRat` |
| *returns* | `OAI.MatchingFPRAS.Outputs` |
| *running state* | `OAI.MatchingFPRAS.Configuration.state` |
| *satisfied by exactly one element* | `ExistsUnique` |
| *set of perfect matchings* | `OAI.MatchingFPRAS.perfectMatchings` |
| *some* | `Option.some` |
| *sorted list* | `Finset.sort` |
| *step* | `OAI.MatchingFPRAS.tick` |
| *tape after moving* | `Turing.Tape.move` |
| *tape after writing* | `Turing.Tape.write` |
| *tape contents* | `OAI.MatchingFPRAS.Configuration.tape` |
| *tape holding* | `Turing.Tape.mk₁` |
| *tape instruction* | `Turing.TM0.Stmt` |
| *tape symbol* | `OAI.MatchingFPRAS.Symbol` |
| *time bound* | `OAI.MatchingFPRAS.timeBound` |
| *to lexicographic order* | `toLex` |
| *transition function* | `OAI.MatchingFPRAS.RandomMachine.transition` |
| *underlying embedding* | `Equiv.toEmbedding` |
| *vertex count* | `OAI.MatchingFPRAS.GraphInput.n` |
| *write instruction* | `Turing.TM0.Stmt.write` |
