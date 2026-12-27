# Glossary · Threshold repetition for entangled games (result 277)

Definitions of the labels in [the EntangledGames readings](../EntangledGames.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let x, y, a and b be natural numbers. Let G be an element of *two-player game*(x, y, a, b).

### Setting B

Let x, y, a, b and k be natural numbers. Let G be an element of *two-player game*(x, y, a, b).

## *entangled value*

*Setting A.*

By definition, *entangled value*(G) = *supremum*(*range*(*success probability*(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L41) · `OAI.ThresholdParallelRepetition.entangledValue`

## *repeated-game strategy*

Let x, y, a, b and k be natural numbers.

By definition, elements of *repeated-game strategy*(x, y, a, b, k) are elements of *finite-dimensional strategy*(the type ({0, …, k − 1} → {0, …, x}), the type ({0, …, k − 1} → {0, …, y}), the type ({0, …, k − 1} → {0, …, a}), the type ({0, …, k − 1} → {0, …, b})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L44) · `OAI.ThresholdParallelRepetition.RepeatedStrategy`

## *threshold value*

*Setting B.* Let δ ∈ ℝ.

By definition, *threshold value*(k, G, δ) = *supremum*(*range*((S ∈ *repeated-game strategy*(x, y, a, b, k) ↦ *threshold winning probability*(G, δ, S)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L61) · `OAI.ThresholdParallelRepetition.thresholdValue`

## *threshold winning probability*

*Setting B.* Let δ ∈ ℝ. Let S be an element of *repeated-game strategy*(x, y, a, b, k).

By definition, *threshold winning probability*(G, δ, S) = (the sum of (the sum of ((the product of *question distribution*(G, (xs(i), ys(i))) over all i ∈ {0, …, k − 1}) · (the sum of (the sum of (*Born probability*(S, xs, ys, as, bs) if *natural ceiling*((*entangled value*(G) + δ) · k) ≤ *win count*(G, xs, ys, as, bs), and 0 otherwise) over all functions bs from {0, …, k − 1} to {0, …, b}) over all functions as from {0, …, k − 1} to {0, …, a})) over all functions ys from {0, …, k − 1} to {0, …, y}) over all functions xs from {0, …, k − 1} to {0, …, x}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L53) · `OAI.ThresholdParallelRepetition.thresholdProbability`

## *two-player game*

Let x, y, a and b be natural numbers. Let questionProb be a function from {0, …, x} × {0, …, y} to ℝ.

Suppose that 0 ≤ questionProb(z) for every pair z in {0, …, x} × {0, …, y}. Suppose that (the sum of questionProb(z) over all pairs z in {0, …, x} × {0, …, y}) = 1.

Let accepts be a function from {0, …, x}, {0, …, y}, {0, …, a} and {0, …, b} to Bool.

Together, these make the element of *two-player game*(x, y, a, b) whose *question distribution* is questionProb and whose *verdict* is accepts.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L10) · `OAI.ThresholdParallelRepetition.Game`

## *verdict*

*verdict* is a field of *two-player game*: the entry of *two-player game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L14) · `OAI.ThresholdParallelRepetition.Game.accepts` · field of `OAI.ThresholdParallelRepetition.Game`

## *two-player game constructor*

*two-player game constructor* is the constructor of *two-player game*: the entry of *two-player game* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L10) · `OAI.ThresholdParallelRepetition.Game.mk` · constructor of `OAI.ThresholdParallelRepetition.Game`

## *question distribution*

*question distribution* is a field of *two-player game*: the entry of *two-player game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L11) · `OAI.ThresholdParallelRepetition.Game.questionProb` · field of `OAI.ThresholdParallelRepetition.Game`

## *Born probability*

Let X, Y, A and B be types. Assume that A and B are *finite*. Let S be an element of *finite-dimensional strategy*(X, Y, A, B). Let x be an element of X. Let y be an element of Y. Let a be an element of A. Let b be an element of B.

By definition, *Born probability*(S, x, y, a, b) = (the sum of (the sum of Re(*conjugate*(*shared state*(S, i)) · (*Alice measurement operator*(S, x, a, (the first component of i), (the first component of j)) · *Bob measurement operator*(S, y, b, (the second component of i), (the second component of j))) · *shared state*(S, j)) over all pairs j in {0, …, *Alice largest index*(S)} × {0, …, *Bob largest index*(S)}) over all pairs i in {0, …, *Alice largest index*(S)} × {0, …, *Bob largest index*(S)}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L28) · `OAI.ThresholdParallelRepetition.Strategy.born`

## *success probability*

*Setting A.* Let S be an element of *single-game strategy*(x, y, a, b).

By definition, *success probability*(G, S) = (the sum of (*question distribution*(G, z) · (the sum of (*Born probability*(S, (the first component of z), (the second component of z), (the first component of w), (the second component of w)) if *verdict*(G, (the first component of z), (the second component of z), (the first component of w), (the second component of w)) = *true*, and 0 otherwise) over all pairs w in {0, …, a} × {0, …, b})) over all pairs z in {0, …, x} × {0, …, y}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L36) · `OAI.ThresholdParallelRepetition.successProbability`

## *win count*

*Setting B.* Let xs be a function from {0, …, k − 1} to {0, …, x}. Let ys be a function from {0, …, k − 1} to {0, …, y}. Let as be a function from {0, …, k − 1} to {0, …, a}. Let bs be a function from {0, …, k − 1} to {0, …, b}.

By definition, *win count*(G, xs, ys, as, bs) = (the sum of (1 if *verdict*(G, xs(i), ys(i), as(i), bs(i)) = *true*, and 0 otherwise) over all i ∈ {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L48) · `OAI.ThresholdParallelRepetition.wins`

## *single-game strategy*

Let x, y, a and b be natural numbers.

By definition, elements of *single-game strategy*(x, y, a, b) are elements of *finite-dimensional strategy*({0, …, x}, {0, …, y}, {0, …, a}, {0, …, b}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L33) · `OAI.ThresholdParallelRepetition.SingleStrategy`

## *Alice measurement operator*

*Alice measurement operator* is a field of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L21) · `OAI.ThresholdParallelRepetition.Strategy.alice`

## *Bob measurement operator*

*Bob measurement operator* is a field of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L22) · `OAI.ThresholdParallelRepetition.Strategy.bob`

## *Alice largest index*

*Alice largest index* is a field of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L17) · `OAI.ThresholdParallelRepetition.Strategy.dimA`

## *Bob largest index*

*Bob largest index* is a field of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L18) · `OAI.ThresholdParallelRepetition.Strategy.dimB`

## *strategy constructor*

*strategy constructor* is the constructor of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L16) · `OAI.ThresholdParallelRepetition.Strategy.mk`

## *shared state*

*shared state* is a field of *finite-dimensional strategy*: the entry of *finite-dimensional strategy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EntangledGames.lean#L19) · `OAI.ThresholdParallelRepetition.Strategy.state`

## Labels without a checked definition

- *finite-dimensional strategy* `OAI.ThresholdParallelRepetition.Strategy`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)

## Labels

| Label | Lean constant |
|---|---|
| *Alice largest index* | `OAI.ThresholdParallelRepetition.Strategy.dimA` |
| *Alice measurement operator* | `OAI.ThresholdParallelRepetition.Strategy.alice` |
| *Bob largest index* | `OAI.ThresholdParallelRepetition.Strategy.dimB` |
| *Bob measurement operator* | `OAI.ThresholdParallelRepetition.Strategy.bob` |
| *Born probability* | `OAI.ThresholdParallelRepetition.Strategy.born` |
| *conjugate* | `Star.star` |
| *entangled value* | `OAI.ThresholdParallelRepetition.entangledValue` |
| *finite* | `Fintype` |
| *finite-dimensional strategy* | `OAI.ThresholdParallelRepetition.Strategy` |
| *natural ceiling* | `Nat.ceil` |
| *question distribution* | `OAI.ThresholdParallelRepetition.Game.questionProb` |
| *range* | `Set.range` |
| *repeated-game strategy* | `OAI.ThresholdParallelRepetition.RepeatedStrategy` |
| *shared state* | `OAI.ThresholdParallelRepetition.Strategy.state` |
| *single-game strategy* | `OAI.ThresholdParallelRepetition.SingleStrategy` |
| *strategy constructor* | `OAI.ThresholdParallelRepetition.Strategy.mk` |
| *success probability* | `OAI.ThresholdParallelRepetition.successProbability` |
| *supremum* | `SupSet.sSup` |
| *threshold value* | `OAI.ThresholdParallelRepetition.thresholdValue` |
| *threshold winning probability* | `OAI.ThresholdParallelRepetition.thresholdProbability` |
| *true* | `Bool.true` |
| *two-player game* | `OAI.ThresholdParallelRepetition.Game` |
| *two-player game constructor* | `OAI.ThresholdParallelRepetition.Game.mk` |
| *verdict* | `OAI.ThresholdParallelRepetition.Game.accepts` |
| *win count* | `OAI.ThresholdParallelRepetition.wins` |
