# Glossary · Exponential state costs for two-way automata (result 129)

Definitions of the labels in [the TwoWayDeterminization readings](../TwoWayDeterminization.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let Σ and Q be types in universes u_1 and u_2, respectively. Let A be an element of *two-way nondeterministic automaton*(Σ, Q).

## *deterministic*

*Setting A.*

By definition, A is *deterministic* if and only if the following holds.

Let q be an element of Q. Let symbol be an element of {0, …, 1} ⊕ Σ.

Then *transition set*(A, q, symbol) *has at most one element*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L45) · `OAI.TwoWayComplementation.TwoNFA.Deterministic`

## *language*

*Setting A.*

By definition, *language*(A) = (the set of words w over Σ such that there is a pair c in Q × {0, …, (*length*(w) + 1)} such that (the first component of c) ∈ *accepting states*(A) and ((*initial state*(A), ⟨0⟩), c) ∈ *reflexive-transitive closure*(*step relation*(A, w))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L38) · `OAI.TwoWayComplementation.TwoNFA.language`

## *relational language*

Let H be a type.

By definition, *relational language*(H) = (the set of lists w of elements of *relation*(H, H) such that *relation product*(w) is *nonempty*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L53) · `OAI.TwoWayComplementation.sourceLanguage`

## *two-way nondeterministic automaton*

Let Σ and Q be types in universes u_1 and u_2, respectively. Let initial be an element of Q. Let accepting ⊆ Q. Let transition be a function from Q and ({0, …, 1} ⊕ Σ) to sets of pairs in Q × {0, …, 2}.

Together, these make the element of *two-way nondeterministic automaton*(Σ, Q) whose *initial state* is initial, whose *accepting states* are accepting and whose *transition set* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L13) · `OAI.TwoWayComplementation.TwoNFA`

## *accepting states*

*accepting states* is a field of *two-way nondeterministic automaton*: the entry of *two-way nondeterministic automaton* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L19) · `OAI.TwoWayComplementation.TwoNFA.accepting` · field of `OAI.TwoWayComplementation.TwoNFA`

## *initial state*

*initial state* is a field of *two-way nondeterministic automaton*: the entry of *two-way nondeterministic automaton* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L17) · `OAI.TwoWayComplementation.TwoNFA.initial` · field of `OAI.TwoWayComplementation.TwoNFA`

## *mk*

*mk* is the constructor of *two-way nondeterministic automaton*: the entry of *two-way nondeterministic automaton* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L15) · `OAI.TwoWayComplementation.TwoNFA.mk` · constructor of `OAI.TwoWayComplementation.TwoNFA`

## *step relation*

*Setting A.* Let w be a word over Σ.

Then *step relation*(A, w) = (the set of tuples (c, d) in (Q × {0, …, (*length*(w) + 1)}) × Q × {0, …, (*length*(w) + 1)} such that there is move ∈ {0, …, 2} such that (((the first component of d), move) : (Q × {0, …, 2})) ∈ *transition set*(A, (the first component of c), *symbol at position*(w, (the second component of c))) and (↑(↑(the second component of d) : ℕ) : ℤ) = (↑(↑(the second component of c) : ℕ) : ℤ) + (↑(↑move : ℕ) : ℤ) − 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L31) · `OAI.TwoWayComplementation.TwoNFA.step`

## *transition set*

*transition set* is a field of *two-way nondeterministic automaton*: the entry of *two-way nondeterministic automaton* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L21) · `OAI.TwoWayComplementation.TwoNFA.transition` · field of `OAI.TwoWayComplementation.TwoNFA`

## *reflexive-transitive closure*

Let α be a type. Let R be an element of *relation*(α, α).

Then *reflexive-transitive closure*(R) = (the set of pairs (x, y) in α × α such that x is related to y by the *reflexive transitive closure* of (a ↦ the property b ↦ (a, b) ∈ R)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L9) · `OAI.TwoWayComplementation.relStar`

## *relation product*

Let H be a type. Let w be a list of elements of *relation*(H, H).

By definition, *relation product*(w) = *right fold*(*forward composition*, *identity relation*, w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L49) · `OAI.TwoWayComplementation.relationProduct`

## *symbol at position*

Let Σ be a type. Let w be a word over Σ. Let p ∈ {0, …, (*length*(w) + 1)}.

By definition, *symbol at position*(w, p) = (*left injection*(0) if (p : ℕ) = 0, and otherwise (*left injection*(1) if (p : ℕ) = *length*(w) + 1, and *right injection*(*entry*(w, ((p : ℕ) − 1)₊)) otherwise)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L23) · `OAI.TwoWayComplementation.tapeSymbol`

## Labels

| Label | Lean constant |
|---|---|
| *accepting states* | `OAI.TwoWayComplementation.TwoNFA.accepting` |
| *deterministic* | `OAI.TwoWayComplementation.TwoNFA.Deterministic` |
| *entry* | `GetElem.getElem` |
| *forward composition* | `SetRel.comp` |
| *has at most one element* | `Set.Subsingleton` |
| *identity relation* | `SetRel.id` |
| *initial state* | `OAI.TwoWayComplementation.TwoNFA.initial` |
| *language* | `OAI.TwoWayComplementation.TwoNFA.language` |
| *left injection* | `Sum.inl` |
| *length* | `List.length` |
| *mk* | `OAI.TwoWayComplementation.TwoNFA.mk` |
| *nonempty* | `Set.Nonempty` |
| *reflexive transitive closure* | `Relation.ReflTransGen` |
| *reflexive-transitive closure* | `OAI.TwoWayComplementation.relStar` |
| *relation* | `SetRel` |
| *relation product* | `OAI.TwoWayComplementation.relationProduct` |
| *relational language* | `OAI.TwoWayComplementation.sourceLanguage` |
| *right fold* | `List.foldr` |
| *right injection* | `Sum.inr` |
| *step relation* | `OAI.TwoWayComplementation.TwoNFA.step` |
| *symbol at position* | `OAI.TwoWayComplementation.tapeSymbol` |
| *transition set* | `OAI.TwoWayComplementation.TwoNFA.transition` |
| *two-way nondeterministic automaton* | `OAI.TwoWayComplementation.TwoNFA` |
