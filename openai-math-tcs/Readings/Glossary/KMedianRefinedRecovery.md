# Glossary · The metric k-median approximation threshold and recovery (result 125)

Definitions of the labels in [the KMedianRefinedRecovery readings](../KMedianRefinedRecovery.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let I be a *rational pseudometric instance*. Let S be a finite set of elements of {0, …, *number of points*(I) − 1}.

### Setting B

Let A be a *fair-bit algorithm*. Let I be an *anchored integral instance*.

### Setting C

Let I be an *anchored integral instance*. Let O be a finite set of elements of *point*(I).

## *anchored integral instance*

Let metric be a *rational pseudometric instance*. Let F = *facilities*(metric).

Suppose that *clients*(metric) and F are *disjoint*. Suppose that for all elements of {0, …, *number of points*(metric) − 1} x and y, there is z ∈ ℕ such that *distance*(metric, x, y) = z. Suppose that for all elements of {0, …, *number of points*(metric) − 1} x and y, if x ≠ y, then 0 < *distance*(metric, x, y).

Let anchor be a finite set of elements of {0, …, *number of points*(metric) − 1}.

Suppose that anchor ≤ F. Suppose that #anchor = *budget*(metric).

Together, these make the *anchored integral instance* whose *underlying instance* is metric and whose *anchor* is anchor.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L65) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input`

## *centers*

*centers* is a field of *proxy certificate*: the entry of *proxy certificate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L100) · `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.centers` · field of `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate`

## *cost*

*Setting A.*

By definition, *cost*(I, S) = ((the sum of *minimum over*(S, *distance*(I, p)) over all p ∈ *clients*(I)) if S is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L28) · `OAI.MetricKMedianRecovery.RationalMetricInput.cost`

## *fair-bit algorithm*

Let randomBits be a *polynomial* over ℕ. Let run be a function from (List Bool) × (List Bool) to lists of Booleans. Let computation be an element of *polynomial-time Turing computation*(*interleaved pair encoding*, *identity*, run).

Suppose that *stack alphabet*(the *underlying machine* of (the *computation data* of computation), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of computation)).

Together, these make the *fair-bit algorithm* whose *random bit polynomial* is randomBits, whose *run* is run and whose *machine computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L52) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *feasible*

*Setting A.*

By definition, S is *feasible* for I if and only if the following holds.

All of the following hold:
- S ≤ *facilities*(I).
- #S ≤ *budget*(I).
- Suppose that *clients*(I) is *nonempty*. Then S is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L25) · `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible`

## *output*

*Setting B.* Let ζ ∈ ℝ. Let s be an element of *seed*(A, I, ζ).

By definition, *output*(A, I, ζ, s) = *decoded solution*(*underlying instance*(I), *run*(A, (*query encoding*(I, ζ), *list of values*(s)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L126) · `OAI.MetricKMedianRecovery.RefinedRecovery.output`

## *polynomial work*

Let A be a *fair-bit algorithm*. Let bound be a *polynomial* over ℕ.

By definition, A has *polynomial work* on inputs bounded by bound if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- There is d ∈ ℕ, depending only on A, bound and c, with the following property. Let I be an *anchored integral instance*. Suppose that I is *polynomially bounded* by bound. Let ζ ∈ ℝ. Suppose that 0 < ζ. Suppose that ζ < 1. Then *work bound*(A, I, ζ) ≤ c · (*size*(I) + 1)<sup>d</sup> · (1 + *natural logarithm*(1 / ζ))<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L142) · `OAI.MetricKMedianRecovery.RefinedRecovery.PolynomialWork`

## *polynomially bounded*

Let I be an *anchored integral instance*. Let bound be a *polynomial* over ℕ.

By definition, I is *polynomially bounded* by bound if and only if the following holds.

Let x and y be elements of {0, …, *number of points*(*underlying instance*(I)) − 1}.

Then *distance*(*underlying instance*(I), x, y) ≤ (the value of bound at *size*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L79) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.Bounded`

## *proxy certificate*

Let I be an *anchored integral instance*. Let M = *underlying instance*(I). Let μ ∈ ℚ. Let L₀ ∈ ℝ. Let centers be a finite set of elements of *point*(I). Let C = *real value*(*cost*(M, centers)).

Suppose that centers ≤ *facilities*(M). Suppose that #centers = #*anchor*(I). Suppose that 0 < C.

Let good be a finite set of elements of *point*(I).

Suppose that good ≤ centers.

Let proxy be a function from *point*(I) to *point*(I).

Suppose that proxy(i) ∈ *anchor*(I) for every i ∈ good. Suppose that proxy is *injective* on *underlying set*(good). Suppose that (the sum of (the sum of *real value*(*distance*(M, p, proxy(i))) over all p ∈ *cluster*(I, centers, i)) over all i ∈ good) ≤ (the sum of *cluster cost*(I, centers, i) over all i ∈ good) + *real value*(μ) · C. Suppose that #(centers ∖ good) ≤ L₀ · *natural logarithm*(*size*(I)).

Together, these make the element of *proxy certificate*(I, μ, L₀) whose *centers* are centers, whose *good centers* are good and whose *proxy* is proxy.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L99) · `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate`

## *seed*

*Setting B.* Let ζ ∈ ℝ.

By definition, elements of *seed*(A, I, ζ) are functions from {0, …, *seed length*(A, I, ζ) − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L123) · `OAI.MetricKMedianRecovery.RefinedRecovery.Seed`

## *success probability*

*Setting B.* Let ζ and target be real numbers.

By definition, *success probability*(A, I, ζ, target) = (the number of elements s of *seed*(A, I, ζ) such that *real value*(*cost*(*underlying instance*(I), *output*(A, I, ζ, s))) ≤ target) / 2<sup>*seed length*(A, I, ζ)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L130) · `OAI.MetricKMedianRecovery.RefinedRecovery.successProbability`

## *underlying instance*

*underlying instance* is a field of *anchored integral instance*: the entry of *anchored integral instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L66) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.metric` · field of `OAI.MetricKMedianRecovery.RefinedRecovery.Input`

## *machine computation*

*machine computation* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L55) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.computation` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *binary randomized algorithm mk*

*binary randomized algorithm mk* is the constructor of *fair-bit algorithm*: the entry of *fair-bit algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L52) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.mk` · constructor of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *random bit polynomial*

*random bit polynomial* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L53) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.randomBits` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *run*

*run* is a field of *fair-bit algorithm*: the entry of *fair-bit algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L54) · `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.run` · field of `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm`

## *rational pseudometric instance*

Let pointCount ∈ ℕ. Let distance be a function from {0, …, pointCount − 1} and {0, …, pointCount − 1} to ℚ. Let clients and facilities be finite sets of elements of {0, …, pointCount − 1}. Let k ∈ ℕ.

Suppose that facilities is *nonempty*. Suppose that 0 < k. Suppose that clients ∪ facilities = *full set*. Suppose that for all elements of {0, …, pointCount − 1} x and y, 0 ≤ distance(x, y). Suppose that distance(x, x) = 0 for every x ∈ {0, …, pointCount − 1}. Suppose that for all elements of {0, …, pointCount − 1} x and y, distance(x, y) = distance(y, x). Suppose that for all elements of {0, …, pointCount − 1} x, y and z, distance(x, z) ≤ distance(x, y) + distance(y, z).

Together, these make the *rational pseudometric instance* whose *number of points* is pointCount, whose *distance* is distance, whose *clients* are clients, whose *facilities* are facilities and whose *budget* is k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L7) · `OAI.MetricKMedianRecovery.RationalMetricInput`

## *budget*

*budget* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L12) · `OAI.MetricKMedianRecovery.RationalMetricInput.budget` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *clients*

*clients* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L10) · `OAI.MetricKMedianRecovery.RationalMetricInput.clients` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *decoded solution*

Let I be a *rational pseudometric instance*. Let out be a list of Booleans.

By definition, *decoded solution*(I, out) = {i ∈ *facilities*(I) : (x if x is the entry of out at position i, and *false* if out has no entry at position i) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L44) · `OAI.MetricKMedianRecovery.RationalMetricInput.decodeOutput`

## *distance*

*distance* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L9) · `OAI.MetricKMedianRecovery.RationalMetricInput.distance` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *facilities*

*facilities* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L11) · `OAI.MetricKMedianRecovery.RationalMetricInput.facilities` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *number of points*

*number of points* is a field of *rational pseudometric instance*: the entry of *rational pseudometric instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L8) · `OAI.MetricKMedianRecovery.RationalMetricInput.pointCount` · field of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *good centers*

*good centers* is a field of *proxy certificate*: the entry of *proxy certificate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L104) · `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.good` · field of `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate`

## *certificate mk*

*certificate mk* is the constructor of *proxy certificate*: the entry of *proxy certificate* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L99) · `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.mk` · constructor of `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate`

## *proxy*

*proxy* is a field of *proxy certificate*: the entry of *proxy certificate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L106) · `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.proxy` · field of `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate`

## *point*

Let I be an *anchored integral instance*.

By definition, elements of *point*(I) are elements of {0, …, *number of points*(*underlying instance*(I)) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L75) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.Point`

## *anchor*

*anchor* is a field of *anchored integral instance*: the entry of *anchored integral instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L70) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.anchor` · field of `OAI.MetricKMedianRecovery.RefinedRecovery.Input`

## *cluster*

*Setting C.* Let i be an element of *point*(I).

By definition, *cluster*(I, O, i) = {p ∈ *clients*(*underlying instance*(I)) : *assigned center*(I, O, p) = i}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L88) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.cluster`

## *cluster cost*

*Setting C.* Let i be an element of *point*(I).

By definition, *cluster cost*(I, O, i) = (the sum of *real value*(*distance*(*underlying instance*(I), p, i)) over all p ∈ *cluster*(I, O, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L91) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.clusterCost`

## *input mk*

*input mk* is the constructor of *anchored integral instance*: the entry of *anchored integral instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L65) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.mk` · constructor of `OAI.MetricKMedianRecovery.RefinedRecovery.Input`

## *size*

Let I be an *anchored integral instance*.

By definition, *size*(I) = *instance size*(*underlying instance*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L77) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.size`

## *query encoding*

Let I be an *anchored integral instance*. Let ζ ∈ ℝ.

By definition, *query encoding*(I, ζ) = *interleaved pair encoding*((*instance encoding*(*underlying instance*(I)), *anchor encoding*(I) ++ *constant list*(*bits of precision*(ζ), *true*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L117) · `OAI.MetricKMedianRecovery.RefinedRecovery.queryBits`

## *seed length*

*Setting B.* Let ζ ∈ ℝ.

By definition, *seed length*(A, I, ζ) = (the value of *random bit polynomial*(A) at *length*(*query encoding*(I, ζ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L120) · `OAI.MetricKMedianRecovery.RefinedRecovery.seedLength`

## *work bound*

*Setting B.* Let ζ ∈ ℝ. Let K = *seed length*(A, I, ζ).

By definition, *work bound*(A, I, ζ) = *length*(*query encoding*(I, ζ)) + K + (the value of *polynomial time bound*(*machine computation*(A)) at *length*(*interleaved pair encoding*((*query encoding*(I, ζ), *constant list*(K, *false*))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L137) · `OAI.MetricKMedianRecovery.RefinedRecovery.workBound`

## *interleaved pair encoding*

Let p be a pair in (List Bool) × (List Bool).

By definition, *interleaved pair encoding*(p) = (*concatenated images*((b ↦ [*true*, b]), (the first component of p)) ++ [*false*]) ++ (the second component of p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L49) · `OAI.MetricKMedianRecovery.pairBits`

## *instance encoding*

Let I be a *rational pseudometric instance*.

By definition, *instance encoding*(I) = (((*natural number encoding*(*number of points*(I)) ++ *natural number encoding*(*budget*(I))) ++ *list of values*((i ↦ (*true* if i ∈ *clients*(I), and *false* otherwise)))) ++ *list of values*((i ↦ (*true* if i ∈ *facilities*(I), and *false* otherwise)))) ++ *concatenation*(*list of values*((i ↦ *concatenation*(*list of values*((j ↦ *rational number encoding*(*distance*(I, i, j)))))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L37) · `OAI.MetricKMedianRecovery.RationalMetricInput.bits`

## *rational metric input mk*

*rational metric input mk* is the constructor of *rational pseudometric instance*: the entry of *rational pseudometric instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L7) · `OAI.MetricKMedianRecovery.RationalMetricInput.mk` · constructor of `OAI.MetricKMedianRecovery.RationalMetricInput`

## *instance size*

Let I be a *rational pseudometric instance*.

By definition, *instance size*(I) = #*clients*(I) + #*facilities*(I).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L23) · `OAI.MetricKMedianRecovery.RationalMetricInput.size`

## *anchor encoding*

Let I be an *anchored integral instance*.

By definition, *anchor encoding*(I) = *list of values*((i ↦ (*true* if i ∈ *anchor*(I), and *false* otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L94) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.anchorBits`

## *assigned center*

*Setting C.* Let p be an element of *point*(I).

By definition, *assigned center*(I, O, p) = (*chosen witness*(*proof 1*(I, O, p)) if O is *nonempty*, and p otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L82) · `OAI.MetricKMedianRecovery.RefinedRecovery.Input.assign`

## *bits of precision*

Let ζ ∈ ℝ.

By definition, *bits of precision*(ζ) = *natural ceiling*(*natural logarithm*(1 / ζ) / *natural logarithm*(2)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L114) · `OAI.MetricKMedianRecovery.RefinedRecovery.precision`

## *natural number encoding*

Let n ∈ ℕ.

By definition, *natural number encoding*(n) = (*constant list*(*length*(the *binary digits* of n), *true*) ++ [*false*]) ++ (the *binary digits* of n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L31) · `OAI.MetricKMedianRecovery.RationalMetricInput.natBits`

## *rational number encoding*

Let r ∈ ℚ.

By definition, *rational number encoding*(r) = ([(*true* if r < 0, and *false* otherwise)] ++ *natural number encoding*(*absolute value*(the *numerator* of r))) ++ *natural number encoding*(the *denominator* of r).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KMedianRefinedRecovery.lean#L34) · `OAI.MetricKMedianRecovery.RationalMetricInput.rationalBits`

## Labels

| Label | Lean constant |
|---|---|
| *absolute value* | `Int.natAbs` |
| *anchor* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.anchor` |
| *anchor encoding* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.anchorBits` |
| *anchored integral instance* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input` |
| *assigned center* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.assign` |
| *binary digits* | `Nat.bits` |
| *binary randomized algorithm mk* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.mk` |
| *bits of precision* | `OAI.MetricKMedianRecovery.RefinedRecovery.precision` |
| *budget* | `OAI.MetricKMedianRecovery.RationalMetricInput.budget` |
| *centers* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.centers` |
| *certificate mk* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.mk` |
| *chosen witness* | `Classical.choose` |
| *clients* | `OAI.MetricKMedianRecovery.RationalMetricInput.clients` |
| *cluster* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.cluster` |
| *cluster cost* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.clusterCost` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *concatenation* | `List.flatten` |
| *constant list* | `List.replicate` |
| *cost* | `OAI.MetricKMedianRecovery.RationalMetricInput.cost` |
| *decoded solution* | `OAI.MetricKMedianRecovery.RationalMetricInput.decodeOutput` |
| *denominator* | `Rat.den` |
| *disjoint* | `Disjoint` |
| *distance* | `OAI.MetricKMedianRecovery.RationalMetricInput.distance` |
| *facilities* | `OAI.MetricKMedianRecovery.RationalMetricInput.facilities` |
| *fair-bit algorithm* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm` |
| *false* | `Bool.false` |
| *feasible* | `OAI.MetricKMedianRecovery.RationalMetricInput.Feasible` |
| *finite* | `Finite` |
| *full set* | `Finset.univ` |
| *good centers* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.good` |
| *identity* | `id` |
| *injective* | `Set.InjOn` |
| *input mk* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.mk` |
| *instance encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.bits` |
| *instance size* | `OAI.MetricKMedianRecovery.RationalMetricInput.size` |
| *interleaved pair encoding* | `OAI.MetricKMedianRecovery.pairBits` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *machine computation* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.computation` |
| *minimum over* | `Finset.inf'` |
| *natural ceiling* | `Nat.ceil` |
| *natural logarithm* | `Real.log` |
| *natural number encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.natBits` |
| *nonempty* | `Finset.Nonempty` |
| *number of points* | `OAI.MetricKMedianRecovery.RationalMetricInput.pointCount` |
| *numerator* | `Rat.num` |
| *output* | `OAI.MetricKMedianRecovery.RefinedRecovery.output` |
| *point* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.Point` |
| *polynomial* | `Polynomial` |
| *polynomial time bound* | `Turing.TM2ComputableInPolyTime.time` |
| *polynomial work* | `OAI.MetricKMedianRecovery.RefinedRecovery.PolynomialWork` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomially bounded* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.Bounded` |
| *proof 1* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.assign._proof_1` |
| *proxy* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate.proxy` |
| *proxy certificate* | `OAI.MetricKMedianRecovery.RefinedRecovery.Certificate` |
| *query encoding* | `OAI.MetricKMedianRecovery.RefinedRecovery.queryBits` |
| *random bit polynomial* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.randomBits` |
| *rational metric input mk* | `OAI.MetricKMedianRecovery.RationalMetricInput.mk` |
| *rational number encoding* | `OAI.MetricKMedianRecovery.RationalMetricInput.rationalBits` |
| *rational pseudometric instance* | `OAI.MetricKMedianRecovery.RationalMetricInput` |
| *real value* | `Rat.cast` |
| *run* | `OAI.MetricKMedianRecovery.BinaryRandomizedAlgorithm.run` |
| *seed* | `OAI.MetricKMedianRecovery.RefinedRecovery.Seed` |
| *seed length* | `OAI.MetricKMedianRecovery.RefinedRecovery.seedLength` |
| *size* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.size` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *success probability* | `OAI.MetricKMedianRecovery.RefinedRecovery.successProbability` |
| *true* | `Bool.true` |
| *underlying instance* | `OAI.MetricKMedianRecovery.RefinedRecovery.Input.metric` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *underlying set* | `SetLike.coe` |
| *work bound* | `OAI.MetricKMedianRecovery.RefinedRecovery.workBound` |
