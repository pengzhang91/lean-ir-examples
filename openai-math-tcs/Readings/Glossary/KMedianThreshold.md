# Glossary · The metric k-median approximation threshold and recovery (result 125)

Definitions of the labels in [the KMedianThreshold readings](../KMedianThreshold.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *NP*

By definition, *NP* = (the set of *languages* L such that there are a function verify from *binary word* × *binary word* to Bool and a *polynomial* p over ℕ such that verify is *computable in polynomial time* with encodings *length-prefixed pair encoding* and *one-bit encoding* and for every *binary word* x, x ∈ L if and only if (there is a *binary word* w such that *length*(w) ≤ (the value of p at *length*(x)) and verify((x, w)) = *true*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L79) · `OAI.MetricKMedian.Complexity.NP`

## *P*

By definition, *P* = (the set of *languages* L such that there is a function decideL from *binary word* to Bool such that decideL is *computable in polynomial time* with encodings *identity* and *one-bit encoding* and for every *binary word* x, decideL(x) = *true* if and only if x ∈ L).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L76) · `OAI.MetricKMedian.Complexity.P`

## *polynomial-time approximation factors*

By definition, *polynomial-time approximation factors* = {α ∈ ℝ : there is a function algorithm from *k-median instance* to lists of Booleans such that algorithm is *computable in polynomial time* with encodings *instance encoding* and *identity* and (algorithm(I) is *approximately optimal* for I within factor α for every *k-median instance* I)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L93) · `OAI.MetricKMedian.approximationFactors`

## *computable in polynomial time*

Let α and β be types. Let ea be a function from α to lists of Booleans. Let eb be a function from β to lists of Booleans. Let f be a function from α to β.

By definition, f is *computable in polynomial time* with encodings ea and eb if and only if the following holds.

There is an element p of *polynomial-time Turing computation*(ea, eb, f), depending only on α, β, ea, eb and f, with the following property.

Let k be an element of *stack index*(the *underlying machine* of (the *computation data* of p)).

Then *stack alphabet*(the *underlying machine* of (the *computation data* of p), k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L62) · `OAI.MetricKMedian.Complexity.FinitePolyTime`

## *language*

By definition, *languages* are sets of *binary words*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L69) · `OAI.MetricKMedian.Complexity.Language`

## *binary word*

By definition, *binary words* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L68) · `OAI.MetricKMedian.Complexity.Word`

## *one-bit encoding*

Let b be a Boolean.

By definition, *one-bit encoding*(b) = [b].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L71) · `OAI.MetricKMedian.Complexity.encodeBit`

## *length-prefixed pair encoding*

Let x be a pair in *binary word* × *binary word*.

By definition, *length-prefixed pair encoding*(x) = (*natural number encoding*(*length*((the first component of x))) ++ (the first component of x)) ++ (the second component of x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L73) · `OAI.MetricKMedian.Complexity.encodePair`

## *approximately optimal*

Let α ∈ ℝ. Let I be a *k-median instance*. Let output be a list of Booleans.

By definition, output is *approximately optimal* for I within factor α if and only if the following holds.

There is a finite set S of elements of {0, …, *number of instance points*(I) − 1} such that S ≤ *facilities*(I) and S is *nonempty* and #S ≤ *number of centers*(I) and output = *list of values*((i ↦ (*true* if i ∈ S, and *false* otherwise))) and *cost*(I, S) ≤ α · *optimum*(I).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L87) · `OAI.MetricKMedian.FactorCorrect`

## *k-median instance*

Let n ∈ ℕ. Let distance be a function from {0, …, n − 1} and {0, …, n − 1} to ℚ. Let clients and facilities be finite sets of elements of {0, …, n − 1}. Let k ∈ ℕ.

Suppose that for all elements of {0, …, n − 1} i and j, 0 ≤ distance(i, j). Suppose that for all elements of {0, …, n − 1} i and j, distance(i, j) = 0 if and only if i = j. Suppose that for all elements of {0, …, n − 1} i and j, distance(i, j) = distance(j, i). Suppose that for all elements of {0, …, n − 1} i, j and h, distance(i, h) ≤ distance(i, j) + distance(j, h). Suppose that 1 ≤ k. Suppose that k ≤ #facilities.

Together, these make the *k-median instance* whose *number of instance points* is n, whose *distance* is distance, whose *clients* are clients, whose *facilities* are facilities and whose *number of centers* is k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L9) · `OAI.MetricKMedian.Instance`

## *instance encoding*

Let I be a *k-median instance*.

By definition, *instance encoding*(I) = (((*natural number encoding*(*number of instance points*(I)) ++ *natural number encoding*(*number of centers*(I))) ++ *list of values*((i ↦ (*true* if i ∈ *clients*(I), and *false* otherwise)))) ++ *list of values*((i ↦ (*true* if i ∈ *facilities*(I), and *false* otherwise)))) ++ *concatenation*(*list of values*((i ↦ *concatenation*(*list of values*((j ↦ *rational number encoding*(*distance*(I, i, j)))))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L28) · `OAI.MetricKMedian.encodeInstance`

## *clients*

*clients* is a field of *k-median instance*: the entry of *k-median instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L12) · `OAI.MetricKMedian.Instance.clients` · field of `OAI.MetricKMedian.Instance`

## *distance*

*distance* is a field of *k-median instance*: the entry of *k-median instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L11) · `OAI.MetricKMedian.Instance.distance` · field of `OAI.MetricKMedian.Instance`

## *facilities*

*facilities* is a field of *k-median instance*: the entry of *k-median instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L13) · `OAI.MetricKMedian.Instance.facilities` · field of `OAI.MetricKMedian.Instance`

## *number of centers*

*number of centers* is a field of *k-median instance*: the entry of *k-median instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L14) · `OAI.MetricKMedian.Instance.k` · field of `OAI.MetricKMedian.Instance`

## *mk*

*mk* is the constructor of *k-median instance*: the entry of *k-median instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L9) · `OAI.MetricKMedian.Instance.mk` · constructor of `OAI.MetricKMedian.Instance`

## *number of instance points*

*number of instance points* is a field of *k-median instance*: the entry of *k-median instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L10) · `OAI.MetricKMedian.Instance.n` · field of `OAI.MetricKMedian.Instance`

## *cost*

Let I be a *k-median instance*. Let S be a finite set of elements of {0, …, *number of instance points*(I) − 1}.

By definition, *cost*(I, S) = (the sum of *nearest distance*(I, j, S) over all j ∈ *clients*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L40) · `OAI.MetricKMedian.cost`

## *natural number encoding*

Let n ∈ ℕ.

By definition, *natural number encoding*(n) = (*constant list*(*length*(the *binary digits* of n), *true*) ++ [*false*]) ++ (the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L22) · `OAI.MetricKMedian.encodeNat`

## *rational number encoding*

Let q ∈ ℚ.

By definition, *rational number encoding*(q) = ([(*true* if the *numerator* of q < 0, and *false* otherwise)] ++ *natural number encoding*(*absolute value*(the *numerator* of q))) ++ *natural number encoding*(the *denominator* of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L25) · `OAI.MetricKMedian.encodeRat`

## *optimum*

Let I be a *k-median instance*.

By definition, *optimum*(I) = (*minimum*(*image*(*cost*(I), *feasible solutions*(I))) if *feasible solutions*(I) is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L46) · `OAI.MetricKMedian.optimum`

## *feasible solutions*

Let I be a *k-median instance*.

By definition, *feasible solutions*(I) = {S ∈ *power set*(*facilities*(I)) : S is *nonempty* and #S ≤ *number of centers*(I)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L43) · `OAI.MetricKMedian.feasibleSets`

## *nearest distance*

Let I be a *k-median instance*. Let j ∈ {0, …, *number of instance points*(I) − 1}. Let S be a finite set of elements of {0, …, *number of instance points*(I) − 1}.

By definition, *nearest distance*(I, j, S) = (*minimum*(*image*((i ↦ *real value*(*distance*(I, j, i))), S)) if S is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianThreshold.lean#L35) · `OAI.MetricKMedian.nearest`

## Labels

| Label | Lean constant |
|---|---|
| *NP* | `OAI.MetricKMedian.Complexity.NP` |
| *P* | `OAI.MetricKMedian.Complexity.P` |
| *absolute value* | `Int.natAbs` |
| *approximately optimal* | `OAI.MetricKMedian.FactorCorrect` |
| *binary digits* | `Nat.bits` |
| *binary word* | `OAI.MetricKMedian.Complexity.Word` |
| *clients* | `OAI.MetricKMedian.Instance.clients` |
| *computable in polynomial time* | `OAI.MetricKMedian.Complexity.FinitePolyTime` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenation* | `List.flatten` |
| *constant list* | `List.replicate` |
| *cost* | `OAI.MetricKMedian.cost` |
| *denominator* | `Rat.den` |
| *distance* | `OAI.MetricKMedian.Instance.distance` |
| *facilities* | `OAI.MetricKMedian.Instance.facilities` |
| *false* | `Bool.false` |
| *feasible solutions* | `OAI.MetricKMedian.feasibleSets` |
| *finite* | `Finite` |
| *identity* | `id` |
| *image* | `Finset.image` |
| *instance encoding* | `OAI.MetricKMedian.encodeInstance` |
| *k-median instance* | `OAI.MetricKMedian.Instance` |
| *language* | `OAI.MetricKMedian.Complexity.Language` |
| *length* | `List.length` |
| *length-prefixed pair encoding* | `OAI.MetricKMedian.Complexity.encodePair` |
| *list of values* | `List.ofFn` |
| *minimum* | `Finset.min'` |
| *mk* | `OAI.MetricKMedian.Instance.mk` |
| *natural number encoding* | `OAI.MetricKMedian.encodeNat` |
| *nearest distance* | `OAI.MetricKMedian.nearest` |
| *nonempty* | `Finset.Nonempty` |
| *number of centers* | `OAI.MetricKMedian.Instance.k` |
| *number of instance points* | `OAI.MetricKMedian.Instance.n` |
| *numerator* | `Rat.num` |
| *one-bit encoding* | `OAI.MetricKMedian.Complexity.encodeBit` |
| *optimum* | `OAI.MetricKMedian.optimum` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time approximation factors* | `OAI.MetricKMedian.approximationFactors` |
| *power set* | `Finset.powerset` |
| *rational number encoding* | `OAI.MetricKMedian.encodeRat` |
| *real value* | `Rat.cast` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
