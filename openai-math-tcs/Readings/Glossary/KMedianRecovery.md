# Glossary · The metric k-median approximation threshold and recovery (result 125)

Definitions of the labels in [the KMedianRecovery readings](../KMedianRecovery.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A be a *fair-bit algorithm*. Let I be a *rational pseudometric instance*.

### Setting B

Let I be a *rational pseudometric instance*. Let S be a finite set of elements of {0, …, *number of points*(I) − 1}.

## *clients*

*clients* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L10) · `OAI.MetricKMedianRecovery.RationalMetricInput.clients` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *expected cost*

*Setting A.*

By definition, *expected cost*(A, I) = (the sum of *real value*(*cost*(I, *output*(A, I, s))) over all elements s of *seed*(A, I)) / 2<sup>*number of random bits*(A, I)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L89) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.expectedCost`

## *facilities*

*facilities* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L11) · `OAI.MetricKMedianRecovery.RationalMetricInput.facilities` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *fair-bit algorithm*

Let randomBits be a *polynomial* over ℕ. Let run be a function from (List Bool) × (List Bool) to lists of Booleans. Let computation be an element of *polynomial-time Turing computation*(*interleaved pair encoding*, *identity*, run).

Suppose that *stack alphabet*(the *underlying machine* of (the *computation data* of computation), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of computation)).

Together, these make the *fair-bit algorithm* whose *random bit polynomial* is randomBits, whose *run* is run and whose *machine computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L65) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *feasible*

*Setting B.*

By definition, S is *feasible* for I if and only if the following holds.

All of the following hold:
- S ≤ *facilities*(I).
- #S ≤ *budget*(I).
- Suppose that *clients*(I) is *nonempty*. Then S is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L25) · `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible`

## *optimum*

Let I be a *rational pseudometric instance*.

By definition, *optimum*(I) = *minimum over*(*candidate solutions*(I), *nonemptiness of candidate solutions*(I), *cost*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L41) · `OAI.MetricKMedianRecovery.RationalMetricInput.optimum`

## *output*

*Setting A.* Let s be an element of *seed*(A, I).

By definition, *output*(A, I, s) = *decoded solution*(I, *run*(A, (*instance encoding*(I), *list of values*(s)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L79) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.output`

## *rational pseudometric instance*

Let pointCount ∈ ℕ. Let distance be a function from {0, …, pointCount − 1} and {0, …, pointCount − 1} to ℚ. Let clients and facilities be finite sets of elements of {0, …, pointCount − 1}. Let k ∈ ℕ.

Suppose that facilities is *nonempty*. Suppose that 0 < k. Suppose that clients ∪ facilities = *full set*. Suppose that for all elements of {0, …, pointCount − 1} x and y, 0 ≤ distance(x, y). Suppose that distance(x, x) = 0 for every x ∈ {0, …, pointCount − 1}. Suppose that for all elements of {0, …, pointCount − 1} x and y, distance(x, y) = distance(y, x). Suppose that for all elements of {0, …, pointCount − 1} x, y and z, distance(x, z) ≤ distance(x, y) + distance(y, z).

Together, these make the *rational pseudometric instance* whose *number of points* is pointCount, whose *distance* is distance, whose *clients* are clients, whose *facilities* are facilities and whose *budget* is k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L7) · `OAI.MetricKMedianRecovery.RationalMetricInput`

## *seed*

*Setting A.*

By definition, elements of *seed*(A, I) are functions from {0, …, *number of random bits*(A, I) − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L76) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.Seed`

## *success probability*

*Setting A.* Let bound ∈ ℝ.

By definition, *success probability*(A, I, bound) = (the number of elements s of *seed*(A, I) such that *real value*(*cost*(I, *output*(A, I, s))) ≤ bound) / 2<sup>*number of random bits*(A, I)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L83) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.successProbability`

## *number of random bits*

*Setting A.*

By definition, *number of random bits*(A, I) = (the value of *random bit polynomial*(A) at *length*(*instance encoding*(I))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L73) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.bitCount`

## *machine computation*

*machine computation* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L68) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.computation` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *binary randomized algorithm mk*

*binary randomized algorithm mk* is the constructor of *fair-bit algorithm*: the entry of *fair-bit algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L65) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.mk` · constructor of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *random bit polynomial*

*random bit polynomial* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L66) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.randomBits` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *run*

*run* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L67) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.run` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *instance encoding*

Let I be a *rational pseudometric instance*.

By definition, *instance encoding*(I) = (((*natural number encoding*(*number of points*(I)) ++ *natural number encoding*(*budget*(I))) ++ *list of values*((i ↦ (*true* if i ∈ *clients*(I), and *false* otherwise)))) ++ *list of values*((i ↦ (*true* if i ∈ *facilities*(I), and *false* otherwise)))) ++ *concatenation*(*list of values*((i ↦ *concatenation*(*list of values*((j ↦ *rational number encoding*(*distance*(I, i, j)))))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L50) · `OAI.MetricKMedianRecovery.RationalMetricInput.bits`

## *budget*

*budget* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L12) · `OAI.MetricKMedianRecovery.RationalMetricInput.budget` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *candidate solutions*

Let I be a *rational pseudometric instance*.

By definition, *candidate solutions*(I) = {S ∈ *power set*(*facilities*(I)) : S is *nonempty* and #S ≤ *budget*(I)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L31) · `OAI.MetricKMedianRecovery.RationalMetricInput.comparisonSets`

## *nonemptiness of candidate solutions*

Let I be a *rational pseudometric instance*.

Then *candidate solutions*(I) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L34) · `OAI.MetricKMedianRecovery.RationalMetricInput.comparisonSets_nonempty`

## *cost*

*Setting B.*

By definition, *cost*(I, S) = ((the sum of *minimum over*(S, *distance*(I, p)) over all p ∈ *clients*(I)) if S is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L28) · `OAI.MetricKMedianRecovery.RationalMetricInput.cost`

## *decoded solution*

Let I be a *rational pseudometric instance*. Let out be a list of Booleans.

By definition, *decoded solution*(I, out) = {i ∈ *facilities*(I) : (x if x is the entry of out at position i, and *false* if out has no entry at position i) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L57) · `OAI.MetricKMedianRecovery.RationalMetricInput.decodeOutput`

## *distance*

*distance* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L9) · `OAI.MetricKMedianRecovery.RationalMetricInput.distance` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *rational metric input mk*

*rational metric input mk* is the constructor of *rational pseudometric instance*: the entry of *rational pseudometric instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L7) · `OAI.MetricKMedianRecovery.RationalMetricInput.mk` · constructor of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *number of points*

*number of points* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L8) · `OAI.MetricKMedianRecovery.RationalMetricInput.pointCount` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *interleaved pair encoding*

Let p be a pair in (List Bool) × (List Bool).

By definition, *interleaved pair encoding*(p) = (*concatenated images*((b ↦ [*true*, b]), (the first component of p)) ++ [*false*]) ++ (the second component of p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L62) · `OAI.MetricKMedianRecovery.pairBits`

## *natural number encoding*

Let n ∈ ℕ.

By definition, *natural number encoding*(n) = (*constant list*(*length*(the *binary digits* of n), *true*) ++ [*false*]) ++ (the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L44) · `OAI.MetricKMedianRecovery.RationalMetricInput.natBits`

## *rational number encoding*

Let r ∈ ℚ.

By definition, *rational number encoding*(r) = ([(*true* if r < 0, and *false* otherwise)] ++ *natural number encoding*(*absolute value*(the *numerator* of r))) ++ *natural number encoding*(the *denominator* of r).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRecovery.lean#L47) · `OAI.MetricKMedianRecovery.RationalMetricInput.rationalBits`

## Labels

| Label | Lean constant |
|---|---|
| *absolute value* | `Int.natAbs` |
| *binary digits* | `Nat.bits` |
| *binary randomized algorithm mk* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.mk` |
| *budget* | `OAI.MetricKMedianRecovery.RationalMetricInput.budget` |
| *candidate solutions* | `OAI.MetricKMedianRecovery.RationalMetricInput.comparisonSets` |
| *clients* | `OAI.MetricKMedianRecovery.RationalMetricInput.clients` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *concatenation* | `List.flatten` |
| *constant list* | `List.replicate` |
| *cost* | `OAI.MetricKMedianRecovery.RationalMetricInput.cost` |
| *decoded solution* | `OAI.MetricKMedianRecovery.RationalMetricInput.decodeOutput` |
| *denominator* | `Rat.den` |
| *distance* | `OAI.MetricKMedianRecovery.RationalMetricInput.distance` |
| *expected cost* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.expectedCost` |
| *facilities* | `OAI.MetricKMedianRecovery.RationalMetricInput.facilities` |
| *fair-bit algorithm* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm` |
| *false* | `Bool.false` |
| *feasible* | `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible` |
| *finite* | `Finite` |
| *full set* | `Finset.univ` |
| *identity* | `id` |
| *instance encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.bits` |
| *interleaved pair encoding* | `OAI.MetricKMedianRecovery.pairBits` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *machine computation* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.computation` |
| *minimum over* | `Finset.inf'` |
| *natural number encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.natBits` |
| *nonemptiness of candidate solutions* | `OAI.MetricKMedianRecovery.RationalMetricInput.comparisonSets_nonempty` |
| *nonempty* | `Finset.Nonempty` |
| *number of points* | `OAI.MetricKMedianRecovery.RationalMetricInput.pointCount` |
| *number of random bits* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.bitCount` |
| *numerator* | `Rat.num` |
| *optimum* | `OAI.MetricKMedianRecovery.RationalMetricInput.optimum` |
| *output* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.output` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *power set* | `Finset.powerset` |
| *random bit polynomial* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.randomBits` |
| *rational metric input mk* | `OAI.MetricKMedianRecovery.RationalMetricInput.mk` |
| *rational number encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.rationalBits` |
| *rational pseudometric instance* | `OAI.MetricKMedianRecovery.RationalMetricInput` |
| *real value* | `Rat.cast` |
| *run* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.run` |
| *seed* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.Seed` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *success probability* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.successProbability` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
