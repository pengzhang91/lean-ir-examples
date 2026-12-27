# Glossary · Subpolynomial query complexity for log-concave sampling (result 139)

Definitions of the labels in [the LogConcaveQuery readings](../LogConcaveQuery.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d ∈ ℕ. Let V be a function from *point*(d) to ℝ.

### Setting B

Let Ω be a type that is a *measurable space*. Let d and q be natural numbers. Let A be an element of *randomized query algorithm*(Ω, d, q). Let V be a function from *point*(d) to ℝ. Let ω be an element of Ω.

## *infimal polynomial exponent*

By definition, *infimal polynomial exponent* = the *infimum* of {γ ∈ ℝ : γ is *an upper query-complexity exponent*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L79) · `OAI.LogConcaveSampling.gammaStar`

## *query complexity*

Let d ∈ ℕ.

By definition, *query complexity*(d) = the *infimum* of (the image of {q ∈ ℕ : q queries are *enough for sampling within one tenth* in dimension d} under (q ∈ ℕ ↦ (q : *extended natural number*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L70) · `OAI.LogConcaveSampling.queryComplexity`

## *enough for sampling within one tenth*

Let d and q be natural numbers.

By definition, q queries are *enough for sampling within one tenth* in dimension d if and only if the following holds.

There are a type Ω, an element x of *measurable space*(Ω) and an element μ of *measure*(Ω) with the following property. μ is *a probability measure*; call this fact h.

There is an element A of *randomized query algorithm*(Ω, d, q), depending only on d, q, Ω, x and μ, with the following property.

Let V be a function from *point*(d) to ℝ.

Suppose that V is *a normalized well-conditioned potential*.

Then *output point*(A, V) is *measurable* and *pushforward*(*output point*(A, V), μ) is *within total variation* 1 / 10 of the *Gibbs measure* of V.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L63) · `OAI.LogConcaveSampling.CanSample`

## *an upper query-complexity exponent*

Let γ ∈ ℝ.

By definition, γ is *an upper query-complexity exponent* if and only if the following holds.

All of the following hold:
- 0 ≤ γ.
- Let ε ∈ ℝ. Suppose that 0 < ε. Then there is d₀ ∈ ℕ, depending only on γ and ε, with the following property. For every d ≥ d₀, *extended real value*(*query complexity*(d)) ≤ *extended positive part*(d<sup>γ + ε</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L74) · `OAI.LogConcaveSampling.ExponentBound`

## *a normalized well-conditioned potential*

*Setting A.*

By definition, V is *a normalized well-conditioned potential* if and only if the following holds.

All of the following hold:
- V is *continuously differentiable* of order 2 over (the type ℝ).
- V(0) = 0.
- *gradient*(V, 0) = 0.
- Let x and v be elements of *point*(d). Let I = *inner product*(ℝ, v, *derivative*(ℝ, *gradient*(V), x)(v)). Then ‖v‖<sup>2</sup> ≤ I and I ≤ 2 · ‖v‖<sup>2</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L16) · `OAI.LogConcaveSampling.Admissible`

## *randomized query algorithm*

Let Ω be a type that is a *measurable space*. Let d and q be natural numbers. Let query be a function from {0, …, q − 1} and Ω × *transcript*(d, q) to *point*(d).

Suppose that query(i) is *measurable* for every i ∈ {0, …, q − 1}.

Let output be a function from Ω × *transcript*(d, q) to *point*(d).

Suppose that output is *measurable*.

Together, these make the element of *randomized query algorithm*(Ω, d, q) whose *query map* is query and whose *output map* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L43) · `OAI.LogConcaveSampling.OracleAlgorithm`

## *output point*

*Setting B.*

By definition, *output point*(A, V, ω) = *output map*(A, (ω, *partial transcript*(A, V, ω, q))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L59) · `OAI.LogConcaveSampling.OracleAlgorithm.run`

## *point*

Let d ∈ ℕ.

By definition, elements of *point*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L12) · `OAI.LogConcaveSampling.Point`

## *within total variation*

Let E be a type that is a *measurable space*. Let μ and ν be elements of *measure*(E). Let ε ∈ ℝ.

By definition, μ is *within total variation* ε of ν if and only if the following holds.

Let s ⊆ E.

Suppose that s *is a measurable set*.

Then |*real mass*(μ, s) − *real mass*(ν, s)| ≤ ε.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L36) · `OAI.LogConcaveSampling.TVAtMost`

## *Gibbs measure*

*Setting A.*

By definition, the *Gibbs measure* of V = ((the *partition function* of V)⁻¹) • *measure with density*(*Lebesgue measure*, *unnormalized Gibbs density*(V)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L32) · `OAI.LogConcaveSampling.gibbs`

## *partial transcript*

*Setting B.*

All of the following hold:
- *partial transcript*(A, V, ω, 0) = 0.
- *partial transcript*(A, V, ω, n + 1) = ((*partial transcript*(A, V, ω, n) with ⟨n⟩ sent to *first-order reply*(V, *query map*(A, ⟨n⟩, (ω, *partial transcript*(A, V, ω, n))))) if n < q, and *partial transcript*(A, V, ω, n) otherwise) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L50) · `OAI.LogConcaveSampling.OracleAlgorithm.history`

## *mk*

*mk* is the constructor of *randomized query algorithm*: the entry of *randomized query algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L44) · `OAI.LogConcaveSampling.OracleAlgorithm.mk` · constructor of `OAI.LogConcaveSampling.OracleAlgorithm`

## *output map*

*output map* is a field of *randomized query algorithm*: the entry of *randomized query algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L47) · `OAI.LogConcaveSampling.OracleAlgorithm.output` · field of `OAI.LogConcaveSampling.OracleAlgorithm`

## *query map*

*query map* is a field of *randomized query algorithm*: the entry of *randomized query algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L45) · `OAI.LogConcaveSampling.OracleAlgorithm.query` · field of `OAI.LogConcaveSampling.OracleAlgorithm`

## *transcript*

Let d and q be natural numbers.

By definition, elements of *transcript*(d, q) are functions from {0, …, q − 1} to *reply*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L14) · `OAI.LogConcaveSampling.Transcript`

## *unnormalized Gibbs density*

*Setting A.* Let x be an element of *point*(d).

By definition, *unnormalized Gibbs density*(V, x) = *extended positive part*(*exp*(−V(x))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L25) · `OAI.LogConcaveSampling.gibbsDensity`

## *partition function*

*Setting A.*

By definition, the *partition function* of V = (∫⁻ element x of *point*(d), *unnormalized Gibbs density*(V, x) ∂*Lebesgue measure*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L29) · `OAI.LogConcaveSampling.partition`

## *reply*

Let d ∈ ℕ.

By definition, elements of *reply*(d) are pairs in ℝ × *point*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L13) · `OAI.LogConcaveSampling.Reply`

## *first-order reply*

*Setting A.* Let x be an element of *point*(d).

By definition, *first-order reply*(V, x) = (V(x), *gradient*(V, x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L40) · `OAI.LogConcaveSampling.firstOrderReply`

## Labels

| Label | Lean constant |
|---|---|
| *Gibbs measure* | `OAI.LogConcaveSampling.gibbs` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *a normalized well-conditioned potential* | `OAI.LogConcaveSampling.Admissible` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *an upper query-complexity exponent* | `OAI.LogConcaveSampling.ExponentBound` |
| *continuously differentiable* | `ContDiff` |
| *derivative* | `fderiv` |
| *enough for sampling within one tenth* | `OAI.LogConcaveSampling.CanSample` |
| *exp* | `Real.exp` |
| *extended natural number* | `ENat` |
| *extended positive part* | `ENNReal.ofReal` |
| *extended real value* | `ENat.toENNReal` |
| *first-order reply* | `OAI.LogConcaveSampling.firstOrderReply` |
| *gradient* | `gradient` |
| *infimal polynomial exponent* | `OAI.LogConcaveSampling.gammaStar` |
| *infimum* | `InfSet.sInf` |
| *inner product* | `Inner.inner` |
| *is a measurable set* | `MeasurableSet` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *mk* | `OAI.LogConcaveSampling.OracleAlgorithm.mk` |
| *output map* | `OAI.LogConcaveSampling.OracleAlgorithm.output` |
| *output point* | `OAI.LogConcaveSampling.OracleAlgorithm.run` |
| *partial transcript* | `OAI.LogConcaveSampling.OracleAlgorithm.history` |
| *partition function* | `OAI.LogConcaveSampling.partition` |
| *point* | `OAI.LogConcaveSampling.Point` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *query complexity* | `OAI.LogConcaveSampling.queryComplexity` |
| *query map* | `OAI.LogConcaveSampling.OracleAlgorithm.query` |
| *randomized query algorithm* | `OAI.LogConcaveSampling.OracleAlgorithm` |
| *real mass* | `MeasureTheory.Measure.real` |
| *reply* | `OAI.LogConcaveSampling.Reply` |
| *transcript* | `OAI.LogConcaveSampling.Transcript` |
| *unnormalized Gibbs density* | `OAI.LogConcaveSampling.gibbsDensity` |
| *within total variation* | `OAI.LogConcaveSampling.TVAtMost` |
