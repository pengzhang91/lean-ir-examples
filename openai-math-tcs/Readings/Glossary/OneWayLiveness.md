# Glossary · Exponential state costs for two-way automata (result 129)

Definitions of the labels in [the OneWayLiveness readings](../OneWayLiveness.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let Alpha be a type. Let s ∈ ℕ. Let M be an element of *deterministic recognizer*(Alpha, s).

### Setting B

Let Alpha be a type. Let n ∈ ℕ. Let M be an element of *nondeterministic recognizer*(Alpha, n).

## *alphabet*

Let h ∈ ℕ.

By definition, elements of *alphabet*(h) are elements of *binary relation*({0, …, h − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L27) · `OAI.OneWayLiveness.Alphabet`

## *deterministic recognizer*

Let Alpha be a type. Let s ∈ ℕ. Let initial ∈ {0, …, s − 1}. Let accepting be a set of elements of {0, …, s − 1}. Let transition be a function from {0, …, s − 1} and *tape symbol*(Alpha) to optional elements of ({0, …, s − 1} × *move*).

Suppose that for all elements of {0, …, s − 1} q and q', transition(q, *left endmarker*(Alpha)) ≠ *some*((q', *left*)). Suppose that for all elements of {0, …, s − 1} q and q', transition(q, *right endmarker*(Alpha)) ≠ *some*((q', *right*)).

Together, these make the element of *deterministic recognizer*(Alpha, s) whose *deterministic initial state* is initial, whose *deterministic accepting states* are accepting and whose *deterministic transition* is transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L52) · `OAI.OneWayLiveness.DMachine`

## *deterministically recognizes*

*Setting A.* Let b be a Boolean. Let L be a set of words over Alpha.

By definition, M *deterministically recognizes* L with nonempty-run flag b if and only if the following holds.

Let w be a word over Alpha.

Then M *deterministically accepts* w with nonempty-run flag b if and only if w ∈ L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L92) · `OAI.OneWayLiveness.DMachine.Recognizes`

## *nondeterministic recognizer*

Let Alpha be a type. Let n ∈ ℕ. Let initial ∈ {0, …, n − 1}. Let accepting be a set of elements of {0, …, n − 1}. Let transition be a function from {0, …, n − 1} and *tape symbol*(Alpha) to sets of pairs in {0, …, n − 1} × *move*.

Suppose that for all elements of {0, …, n − 1} q and q', (q', *left*) ∉ transition(q, *left endmarker*(Alpha)). Suppose that for all elements of {0, …, n − 1} q and q', (q', *right*) ∉ transition(q, *right endmarker*(Alpha)).

Together, these make the element of *nondeterministic recognizer*(Alpha, n) whose *nondeterministic initial state* is initial, whose *nondeterministic accepting states* are accepting and whose *nondeterministic transitions* are transition.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L59) · `OAI.OneWayLiveness.NMachine`

## *nondeterministically recognizes*

*Setting B.* Let b be a Boolean. Let L be a set of words over Alpha.

By definition, M *nondeterministically recognizes* L with nonempty-run flag b if and only if the following holds.

Let w be a word over Alpha.

Then M *nondeterministically accepts* w with nonempty-run flag b if and only if w ∈ L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L89) · `OAI.OneWayLiveness.NMachine.Recognizes`

## *one-way*

*Setting B.*

By definition, M is *one-way* if and only if the following holds.

Let q ∈ {0, …, n − 1}. Let a be an element of *tape symbol*(Alpha). Let q' ∈ {0, …, n − 1}.

Then (q', *left*) ∉ *nondeterministic transitions*(M, q, a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L86) · `OAI.OneWayLiveness.NMachine.NoLeft`

## *one-way liveness*

Let h ∈ ℕ.

By definition, *one-way liveness*(h) = (the set of lists w of elements of *alphabet*(h) such that w is *live*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L28) · `OAI.OneWayLiveness.OWL`

## *binary relation*

Let H be a type. Let R be a function from H and H to Prop.

Together, these make the element of *binary relation*(H) whose *relates* are R.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L7) · `OAI.OneWayLiveness.BRel`

## *live*

Let H be a type. Let w be a list of elements of *binary relation*(H).

By definition, w is *live* if and only if the following holds.

There are elements x and y of H with the following property. *product*(w) *relates* x to y.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L23) · `OAI.OneWayLiveness.BRel.live`

## *deterministically accepts*

*Setting A.* Let b be a Boolean. Let w be a word over Alpha.

By definition, M *deterministically accepts* w with nonempty-run flag b if and only if the following holds.

There is an element c of *configuration*(w, s) such that (⟨0⟩, *deterministic initial state*(M)) reaches c by *finite run* of *deterministic step*(M, w) with nonempty-run flag b and (the second component of c) ∈ *deterministic accepting states*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L78) · `OAI.OneWayLiveness.DMachine.Accepts`

## *deterministic accepting states*

*deterministic accepting states* is a field of *deterministic recognizer*: the entry of *deterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L54) · `OAI.OneWayLiveness.DMachine.accepting` · field of `OAI.OneWayLiveness.DMachine`

## *deterministic initial state*

*deterministic initial state* is a field of *deterministic recognizer*: the entry of *deterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L53) · `OAI.OneWayLiveness.DMachine.initial` · field of `OAI.OneWayLiveness.DMachine`

## *D machine mk*

*D machine mk* is the constructor of *deterministic recognizer*: the entry of *deterministic recognizer* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L52) · `OAI.OneWayLiveness.DMachine.mk` · constructor of `OAI.OneWayLiveness.DMachine`

## *deterministic transition*

*deterministic transition* is a field of *deterministic recognizer*: the entry of *deterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L55) · `OAI.OneWayLiveness.DMachine.transition` · field of `OAI.OneWayLiveness.DMachine`

## *move*

All of the following hold:
- x ∈ [*left*, *stay*, *right*] for every *move* x.
- *left* ≠ *stay*.
- *left* ≠ *right*.
- *stay* ≠ *right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L35) · `OAI.OneWayLiveness.Move`

## *left*

*left* is a *move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L36) · `OAI.OneWayLiveness.Move.left` · constructor of `OAI.OneWayLiveness.Move`

## *right*

*right* is a *move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L36) · `OAI.OneWayLiveness.Move.right` · constructor of `OAI.OneWayLiveness.Move`

## *nondeterministically accepts*

*Setting B.* Let b be a Boolean. Let w be a word over Alpha.

By definition, M *nondeterministically accepts* w with nonempty-run flag b if and only if the following holds.

There is an element c of *configuration*(w, n) such that (⟨0⟩, *nondeterministic initial state*(M)) reaches c by *finite run* of *nondeterministic step*(M, w) with nonempty-run flag b and (the second component of c) ∈ *nondeterministic accepting states*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L82) · `OAI.OneWayLiveness.NMachine.Accepts`

## *nondeterministic accepting states*

*nondeterministic accepting states* is a field of *nondeterministic recognizer*: the entry of *nondeterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L61) · `OAI.OneWayLiveness.NMachine.accepting` · field of `OAI.OneWayLiveness.NMachine`

## *nondeterministic initial state*

*nondeterministic initial state* is a field of *nondeterministic recognizer*: the entry of *nondeterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L60) · `OAI.OneWayLiveness.NMachine.initial` · field of `OAI.OneWayLiveness.NMachine`

## *N machine mk*

*N machine mk* is the constructor of *nondeterministic recognizer*: the entry of *nondeterministic recognizer* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L59) · `OAI.OneWayLiveness.NMachine.mk` · constructor of `OAI.OneWayLiveness.NMachine`

## *nondeterministic transitions*

*nondeterministic transitions* is a field of *nondeterministic recognizer*: the entry of *nondeterministic recognizer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L62) · `OAI.OneWayLiveness.NMachine.transition` · field of `OAI.OneWayLiveness.NMachine`

## *tape symbol*

Let Alpha be a type. Let S = *tape symbol*(Alpha).

All of the following hold:
- *left endmarker*(Alpha) is an element of S.
- *letter*(x) is an element of S for every element x of Alpha.
- *right endmarker*(Alpha) is an element of S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L30) · `OAI.OneWayLiveness.Symbol`

## *left endmarker*

Let Alpha be a type.

Then *left endmarker*(Alpha) is an element of *tape symbol*(Alpha).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L31) · `OAI.OneWayLiveness.Symbol.left` · constructor of `OAI.OneWayLiveness.Symbol`

## *right endmarker*

Let Alpha be a type.

Then *right endmarker*(Alpha) is an element of *tape symbol*(Alpha).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L33) · `OAI.OneWayLiveness.Symbol.right` · constructor of `OAI.OneWayLiveness.Symbol`

## *relates*

*relates* is a field of *binary relation*: the entry of *binary relation* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L8) · `OAI.OneWayLiveness.BRel.holds` · field of `OAI.OneWayLiveness.BRel`

## *B rel mk*

*B rel mk* is the constructor of *binary relation*: the entry of *binary relation* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L7) · `OAI.OneWayLiveness.BRel.mk` · constructor of `OAI.OneWayLiveness.BRel`

## *configuration*

Let Alpha be a type. Let w be a word over Alpha. Let n ∈ ℕ.

By definition, elements of *configuration*(w, n) are pairs in {0, …, (*length*(w) + 1)} × {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L50) · `OAI.OneWayLiveness.Configuration`

## *deterministic step*

*Setting A.* Let w be a word over Alpha. Let c and c' be elements of *configuration*(w, s).

By definition, M makes *deterministic step* on w from c to c' if and only if the following holds.

There is a *move* d such that *deterministic transition*(M, (the second component of c), *scanned symbol*(w, (the first component of c))) = *some*(((the second component of c'), d)) and d *takes position* ↑(the first component of c) to ↑(the first component of c').

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L66) · `OAI.OneWayLiveness.DMachine.Step`

## *finite run*

Let C be a type. Let b be a Boolean. Let step be a function from C and C to Prop. Let c and c' be elements of C.

By definition, c reaches c' by *finite run* of step with nonempty-run flag b if and only if *conditional*(*equality*(b, *true*), *transitive closure*(step, c, c'), *reflexive transitive closure*(step, c, c')).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L74) · `OAI.OneWayLiveness.FiniteRun`

## *stay*

*stay* is a *move*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L36) · `OAI.OneWayLiveness.Move.stay` · constructor of `OAI.OneWayLiveness.Move`

## *nondeterministic step*

*Setting B.* Let w be a word over Alpha. Let c and c' be elements of *configuration*(w, n).

By definition, M makes *nondeterministic step* on w from c to c' if and only if the following holds.

There is a *move* d such that ((the second component of c'), d) ∈ *nondeterministic transitions*(M, (the second component of c), *scanned symbol*(w, (the first component of c))) and d *takes position* ↑(the first component of c) to ↑(the first component of c').

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L70) · `OAI.OneWayLiveness.NMachine.Step`

## *letter*

Let Alpha be a type. Let x be an element of Alpha.

Then *letter*(x) is an element of *tape symbol*(Alpha).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L32) · `OAI.OneWayLiveness.Symbol.letter` · constructor of `OAI.OneWayLiveness.Symbol`

## *takes position*

Let x and x_1 be natural numbers.

All of the following hold:
- (*left*) *takes position* x to x_1 if and only if x_1 + 1 = x.
- (*stay*) *takes position* x to x_1 if and only if x_1 = x.
- (*right*) *takes position* x to x_1 if and only if x_1 = x + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L39) · `OAI.OneWayLiveness.Move.Rel`

## *scanned symbol*

Let Alpha be a type. Let w be a word over Alpha. Let i ∈ {0, …, (*length*(w) + 1)}.

By definition, *scanned symbol*(w, i) = (*left endmarker*(Alpha) if (i : ℕ) = 0, and otherwise (*letter*(*entry*(w, ((i : ℕ) − 1)₊)) if (i : ℕ) < *length*(w) + 1, and *right endmarker*(Alpha) otherwise)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L44) · `OAI.OneWayLiveness.scanned`

## Labels

| Label | Lean constant |
|---|---|
| *B rel mk* | `OAI.OneWayLiveness.BRel.mk` |
| *D machine mk* | `OAI.OneWayLiveness.DMachine.mk` |
| *N machine mk* | `OAI.OneWayLiveness.NMachine.mk` |
| *alphabet* | `OAI.OneWayLiveness.Alphabet` |
| *binary relation* | `OAI.OneWayLiveness.BRel` |
| *conditional* | `ite` |
| *configuration* | `OAI.OneWayLiveness.Configuration` |
| *deterministic accepting states* | `OAI.OneWayLiveness.DMachine.accepting` |
| *deterministic initial state* | `OAI.OneWayLiveness.DMachine.initial` |
| *deterministic recognizer* | `OAI.OneWayLiveness.DMachine` |
| *deterministic step* | `OAI.OneWayLiveness.DMachine.Step` |
| *deterministic transition* | `OAI.OneWayLiveness.DMachine.transition` |
| *deterministically accepts* | `OAI.OneWayLiveness.DMachine.Accepts` |
| *deterministically recognizes* | `OAI.OneWayLiveness.DMachine.Recognizes` |
| *entry* | `GetElem.getElem` |
| *equality* | `Eq` |
| *finite run* | `OAI.OneWayLiveness.FiniteRun` |
| *left* | `OAI.OneWayLiveness.Move.left` |
| *left endmarker* | `OAI.OneWayLiveness.Symbol.left` |
| *length* | `List.length` |
| *letter* | `OAI.OneWayLiveness.Symbol.letter` |
| *live* | `OAI.OneWayLiveness.BRel.live` |
| *move* | `OAI.OneWayLiveness.Move` |
| *nondeterministic accepting states* | `OAI.OneWayLiveness.NMachine.accepting` |
| *nondeterministic initial state* | `OAI.OneWayLiveness.NMachine.initial` |
| *nondeterministic recognizer* | `OAI.OneWayLiveness.NMachine` |
| *nondeterministic step* | `OAI.OneWayLiveness.NMachine.Step` |
| *nondeterministic transitions* | `OAI.OneWayLiveness.NMachine.transition` |
| *nondeterministically accepts* | `OAI.OneWayLiveness.NMachine.Accepts` |
| *nondeterministically recognizes* | `OAI.OneWayLiveness.NMachine.Recognizes` |
| *one-way* | `OAI.OneWayLiveness.NMachine.NoLeft` |
| *one-way liveness* | `OAI.OneWayLiveness.OWL` |
| *product* | `List.prod` |
| *reflexive transitive closure* | `Relation.ReflTransGen` |
| *relates* | `OAI.OneWayLiveness.BRel.holds` |
| *right* | `OAI.OneWayLiveness.Move.right` |
| *right endmarker* | `OAI.OneWayLiveness.Symbol.right` |
| *scanned symbol* | `OAI.OneWayLiveness.scanned` |
| *some* | `Option.some` |
| *stay* | `OAI.OneWayLiveness.Move.stay` |
| *takes position* | `OAI.OneWayLiveness.Move.Rel` |
| *tape symbol* | `OAI.OneWayLiveness.Symbol` |
| *transitive closure* | `Relation.TransGen` |
| *true* | `Bool.true` |
