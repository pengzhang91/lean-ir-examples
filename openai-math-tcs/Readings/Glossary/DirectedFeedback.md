# Glossary · The Unique Games Conjecture and optimal approximation thresholds (result 102)

Definitions of the labels in [the DirectedFeedback readings](../DirectedFeedback.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *gap reduction*

Let A ∈ ℝ. Let language be a function from lists of Booleans to Prop. Let construct be a function from lists of Booleans to *gap instance*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *gap instance encoding*, construct).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every list w of Booleans, if language(w), then the *directed feedback vertex number* of *graph*(construct(w)) ≤ the *size bound* of construct(w). Suppose that for every list w of Booleans, if language(w) does not hold, then A · (the *size bound* of construct(w)) < the *directed feedback vertex number* of *graph*(construct(w)).

Together, these make the element of *gap reduction*(A, language) whose *reduction map* is construct and whose *reduction computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L79) · `OAI.DirectedFeedback.GapReduction`

## *in NP*

Let language be a function from lists of Booleans to Prop.

By definition, language is *in NP* if and only if the following holds.

There is a *NP verifier* V, depending only on language, with the following property.

Let w be a list of Booleans.

Then language(w) if and only if V *accepts* w.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L30) · `OAI.DirectedFeedback.InNP`

## *directed feedback vertex number*

Let G be a *digraph*.

By definition, the *directed feedback vertex number* of G = *least witness*(*feasibility proof*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L54) · `OAI.DirectedFeedback.Digraph.dfvs`

## *has finite stack alphabets*

Let M be a *multi-stack Turing machine*.

By definition, M *has finite stack alphabets* if and only if the following holds.

Let k be an element of *stack index*(M).

Then *stack alphabet*(M, k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L14) · `OAI.DirectedFeedback.FiniteAlphabet`

## *gap instance*

Let graph be a *digraph*. Let k ∈ ℕ.

Suppose that 0 < k.

Together, these make the *gap instance* whose *graph* is graph and whose *size bound* is k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L70) · `OAI.DirectedFeedback.GapInstance`

## *gap instance encoding*

Let I be a *gap instance*.

By definition, *gap instance encoding*(I) = (the *unary code* of (the *size bound* of I)) ++ *digraph encoding*(*graph*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L76) · `OAI.DirectedFeedback.GapInstance.bits`

## *graph*

*graph* is a field of *gap instance*: the entry of *gap instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L72) · `OAI.DirectedFeedback.GapInstance.graph` · field of `OAI.DirectedFeedback.GapInstance`

## *size bound*

*size bound* is a field of *gap instance*: the entry of *gap instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L73) · `OAI.DirectedFeedback.GapInstance.k` · field of `OAI.DirectedFeedback.GapInstance`

## *reduction computation*

*reduction computation* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L83) · `OAI.DirectedFeedback.GapReduction.computation` · field of `OAI.DirectedFeedback.GapReduction`

## *reduction map*

*reduction map* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L82) · `OAI.DirectedFeedback.GapReduction.construct` · field of `OAI.DirectedFeedback.GapReduction`

## *gap reduction mk*

*gap reduction mk* is the constructor of *gap reduction*: the entry of *gap reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L81) · `OAI.DirectedFeedback.GapReduction.mk` · constructor of `OAI.DirectedFeedback.GapReduction`

## *NP verifier*

Let witnessBound be a *polynomial* over ℕ. Let verify be a function from (List Bool) × (List Bool) to Bool. Let computation be an element of *polynomial-time Turing computation*(*pair encoding*, (b ↦ [b]), verify).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*.

Together, these make the *NP verifier* whose *witness bound* is witnessBound, whose *verification function* is verify and whose *verifier computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L18) · `OAI.DirectedFeedback.NPVerifier`

## *accepts*

Let V be a *NP verifier*. Let w be a list of Booleans.

By definition, V *accepts* w if and only if the following holds.

There is a list witness of Booleans such that *length*(witness) ≤ (the value of *witness bound*(V) at *length*(w)) and *verification function*(V, (w, witness)) = *true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L26) · `OAI.DirectedFeedback.NPVerifier.Accepts`

## *digraph*

Let n ∈ ℕ. Let arcs be a list of pairs in {0, …, n − 1} × {0, …, n − 1}.

Suppose that (the first component of e) ≠ (the second component of e) for every e ∈ arcs. Suppose that arcs is *duplicate-free*.

Together, these make the *digraph* whose *vertex count* is n and whose *arcs* are arcs.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L34) · `OAI.DirectedFeedback.Digraph`

## *digraph encoding*

Let G be a *digraph*.

By definition, *digraph encoding*(G) = *concatenated images*(*unary code*, (([the *vertex count* of G] ++ [0, 1, …, (the *vertex count* of G) − 1]) ++ [*length*(*arcs*(G))]) ++ *concatenated images*((e ∈ ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}) ↦ [(↑(the first component of e) : ℕ), (↑(the second component of e) : ℕ)]), *arcs*(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L63) · `OAI.DirectedFeedback.Digraph.bits`

## *gap instance mk*

*gap instance mk* is the constructor of *gap instance*: the entry of *gap instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L71) · `OAI.DirectedFeedback.GapInstance.mk` · constructor of `OAI.DirectedFeedback.GapInstance`

## *verifier computation*

*verifier computation* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L23) · `OAI.DirectedFeedback.NPVerifier.computation` · field of `OAI.DirectedFeedback.NPVerifier`

## *NP verifier mk*

*NP verifier mk* is the constructor of *NP verifier*: the entry of *NP verifier* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L20) · `OAI.DirectedFeedback.NPVerifier.mk` · constructor of `OAI.DirectedFeedback.NPVerifier`

## *verification function*

*verification function* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L22) · `OAI.DirectedFeedback.NPVerifier.verify` · field of `OAI.DirectedFeedback.NPVerifier`

## *witness bound*

*witness bound* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L21) · `OAI.DirectedFeedback.NPVerifier.witnessBound` · field of `OAI.DirectedFeedback.NPVerifier`

## *unary code*

Let n ∈ ℕ.

By definition, the *unary code* of n = *constant list*(n, *true*) ++ [*false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L7) · `OAI.DirectedFeedback.natBits`

## *pair encoding*

Let p be a pair in (List Bool) × (List Bool).

By definition, *pair encoding*(p) = ((the *unary code* of *length*((the first component of p))) ++ (the first component of p)) ++ (the second component of p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L10) · `OAI.DirectedFeedback.pairBits`

## *arcs*

*arcs* is a field of *digraph*: the entry of *digraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L38) · `OAI.DirectedFeedback.Digraph.arcs` · field of `OAI.DirectedFeedback.Digraph`

## *digraph mk*

*digraph mk* is the constructor of *digraph*: the entry of *digraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L36) · `OAI.DirectedFeedback.Digraph.mk` · constructor of `OAI.DirectedFeedback.Digraph`

## *vertex count*

*vertex count* is a field of *digraph*: the entry of *digraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DirectedFeedback.lean#L37) · `OAI.DirectedFeedback.Digraph.n` · field of `OAI.DirectedFeedback.Digraph`

## Labels

| Label | Lean constant |
|---|---|
| *NP verifier* | `OAI.DirectedFeedback.NPVerifier` |
| *NP verifier mk* | `OAI.DirectedFeedback.NPVerifier.mk` |
| *accepts* | `OAI.DirectedFeedback.NPVerifier.Accepts` |
| *arcs* | `OAI.DirectedFeedback.Digraph.arcs` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *constant list* | `List.replicate` |
| *digraph* | `OAI.DirectedFeedback.Digraph` |
| *digraph encoding* | `OAI.DirectedFeedback.Digraph.bits` |
| *digraph mk* | `OAI.DirectedFeedback.Digraph.mk` |
| *directed feedback vertex number* | `OAI.DirectedFeedback.Digraph.dfvs` |
| *duplicate-free* | `List.Nodup` |
| *false* | `Bool.false` |
| *feasibility proof* | `OAI.DirectedFeedback.Digraph.dfvs._proof_1` |
| *finite* | `Finite` |
| *gap instance* | `OAI.DirectedFeedback.GapInstance` |
| *gap instance encoding* | `OAI.DirectedFeedback.GapInstance.bits` |
| *gap instance mk* | `OAI.DirectedFeedback.GapInstance.mk` |
| *gap reduction* | `OAI.DirectedFeedback.GapReduction` |
| *gap reduction mk* | `OAI.DirectedFeedback.GapReduction.mk` |
| *graph* | `OAI.DirectedFeedback.GapInstance.graph` |
| *has finite stack alphabets* | `OAI.DirectedFeedback.FiniteAlphabet` |
| *identity* | `id` |
| *in NP* | `OAI.DirectedFeedback.InNP` |
| *least witness* | `Nat.find` |
| *length* | `List.length` |
| *multi-stack Turing machine* | `Turing.FinTM2` |
| *pair encoding* | `OAI.DirectedFeedback.pairBits` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *reduction computation* | `OAI.DirectedFeedback.GapReduction.computation` |
| *reduction map* | `OAI.DirectedFeedback.GapReduction.construct` |
| *size bound* | `OAI.DirectedFeedback.GapInstance.k` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *true* | `Bool.true` |
| *unary code* | `OAI.DirectedFeedback.natBits` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *verification function* | `OAI.DirectedFeedback.NPVerifier.verify` |
| *verifier computation* | `OAI.DirectedFeedback.NPVerifier.computation` |
| *vertex count* | `OAI.DirectedFeedback.Digraph.n` |
| *witness bound* | `OAI.DirectedFeedback.NPVerifier.witnessBound` |
