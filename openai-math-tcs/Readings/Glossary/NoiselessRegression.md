# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the NoiselessRegression readings](../NoiselessRegression.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *learner*(d, M, T, Ω). Let ρ be an element of *measure*(Ω).

### Setting B

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let s be a member of *unit sphere*(d). Let ω be an element of Ω. Let x be an element of *sample sequence*(d, T).

## *fixed-quadratic memory bound*

By definition, *fixed-quadratic memory bound* holds if and only if the following holds.

Let A ∈ ℝ.

Suppose that 0 < A.

Then there is c ∈ ℝ with the following properties:
- 0 < c.
- There is d₀ ∈ ℕ, depending only on A and c, with the following property. Let d ≥ d₀. Let M and T be natural numbers. Suppose that M ≤ A · d<sup>2</sup>. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let L be an element of *learner*(d, M, T, Ω). Suppose that L is *admissible* for the seed law ρ. Suppose that 2 / 3 ≤ *uniform-prior success probability*(L, ρ, ε). Then c · d · *natural logarithm*(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L109) · `OAI.NoiselessRegression.FixedQuadraticMemory`

## *subquadratic memory bound*

By definition, *subquadratic memory bound* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on c and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let L be an element of *learner*(d, M(d), T, Ω). Suppose that L is *admissible* for the seed law ρ. Suppose that (2 : [0, ∞]) / (3 : [0, ∞]) ≤ *uniform-prior success probability*(L, ρ, ε) or ((2 : [0, ∞]) / (3 : [0, ∞]) ≤ *success probability*(L, ρ, ε, s) for every member s of *unit sphere*(d)). Then in ℝ, c · d · *natural logarithm*(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L98) · `OAI.NoiselessRegression.SubquadraticMemory`

## *learner*

Let d, M and T be natural numbers. Let Ω be a type. Let initialChoice be a function from Ω to Bool × *memory state*(M). Let transition be a sequence of functions from Ω, *memory state*(M) and *vector*(d) × ℝ to Bool × *memory state*(M). Let output be a sequence of functions from Ω and *memory state*(M) to ↥*unit sphere*(d).

Together, these make the element of *learner*(d, M, T, Ω) whose *initial choice* is initialChoice, whose *transition map* is transition and whose *output map* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L33) · `OAI.NoiselessRegression.Learner`

## *admissible*

*Setting A.* Let P = ρ ⊗ *Gaussian sample law*(d, T).

By definition, L is *admissible* for the seed law ρ if and only if the following holds.

All of the following hold:
- *initial choice*(L) is *almost everywhere measurable* with respect to ρ.
- Let t ∈ ℕ. Let a be an element of *memory state*(M). Then ((z₁, z₂) ↦ *transition map*(L, t, z₁, a, z₂)) is *almost everywhere measurable* with respect to ρ ⊗ *observation reference measure*(d).
- Let t ∈ ℕ. Let a be an element of *memory state*(M). Then (ω ↦ *output map*(L, t, ω, a)) is *almost everywhere measurable* with respect to ρ.
- (z ↦ *estimate*(L, s, (the first component of z), (the second component of z))) is *almost everywhere measurable* with respect to P for every member s of *unit sphere*(d).
- (z ↦ *estimate*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) is *almost everywhere measurable* with respect to *uniform sphere law*(d) ⊗ P.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L71) · `OAI.NoiselessRegression.Learner.Admissible`

## *success probability*

*Setting A.* Let ε ∈ ℝ. Let s be a member of *unit sphere*(d).

By definition, *success probability*(L, ρ, ε, s) = (ρ ⊗ *Gaussian sample law*(d, T))((the set of pairs z in Ω × *sample sequence*(d, T) such that *angular error*(s, *estimate*(L, s, (the first component of z), (the second component of z))) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L86) · `OAI.NoiselessRegression.Learner.success`

## *uniform-prior success probability*

*Setting A.* Let ε ∈ ℝ.

By definition, *uniform-prior success probability*(L, ρ, ε) = (*uniform sphere law*(d) ⊗ (ρ ⊗ *Gaussian sample law*(d, T)))((the set of pairs z in ↥*unit sphere*(d) × (Ω × *sample sequence*(d, T)) such that *angular error*((the first component of z), *estimate*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L91) · `OAI.NoiselessRegression.Learner.uniformSuccess`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L19) · `OAI.NoiselessRegression.UnitSphere`

## *angular error*

Let d ∈ ℕ. Let s and ŝ be members of *unit sphere*(d).

By definition, *angular error*(s, ŝ) = *arccos*(*inner product*(ℝ, (ŝ : *vector*(d)), (s : *vector*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L83) · `OAI.NoiselessRegression.Learner.angularError`

## *estimate*

*Setting B.* Let a = *terminal status*(L, s, ω, x).

Then *estimate*(L, s, ω, x) = *output map*(L, (the first component of a), ω, (the second component of a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L66) · `OAI.NoiselessRegression.Learner.estimate`

## *initial choice*

*initial choice* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L34) · `OAI.NoiselessRegression.Learner.initialChoice` · field of `OAI.NoiselessRegression.Learner`

## *mk*

*mk* is the constructor of *learner*: the entry of *learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L33) · `OAI.NoiselessRegression.Learner.mk` · constructor of `OAI.NoiselessRegression.Learner`

## *output map*

*output map* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L36) · `OAI.NoiselessRegression.Learner.output` · field of `OAI.NoiselessRegression.Learner`

## *transition map*

*transition map* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L35) · `OAI.NoiselessRegression.Learner.transition` · field of `OAI.NoiselessRegression.Learner`

## *sample sequence*

Let d and T be natural numbers.

By definition, elements of *sample sequence*(d, T) are functions from {0, …, T − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L21) · `OAI.NoiselessRegression.Samples`

## *memory state*

Let M ∈ ℕ.

By definition, elements of *memory state*(M) are elements of {0, …, (2<sup>M</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L20) · `OAI.NoiselessRegression.State`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L18) · `OAI.NoiselessRegression.Vector`

## *observation reference measure*

Let d ∈ ℕ.

By definition, *observation reference measure*(d) = *standard Gaussian measure*(*vector*(d)) ⊗ *Lebesgue measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L30) · `OAI.NoiselessRegression.observationReference`

## *Gaussian sample law*

Let d and T be natural numbers.

By definition, *Gaussian sample law*(d, T) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, T − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L27) · `OAI.NoiselessRegression.sampleLaw`

## *uniform sphere law*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *uniform sphere law*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L23) · `OAI.NoiselessRegression.uniformSphere`

## *terminal status*

*Setting B.*

Then *terminal status*(L, s, ω, x) = ((T, state) if *run*(L, s, ω, x, T) = *left injection*(state), and done if *run*(L, s, ω, x, T) = *right injection*(done)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L60) · `OAI.NoiselessRegression.Learner.terminal`

## *run*

*Setting B.*

All of the following hold:
- *run*(L, s, ω, x, 0) = *starting status*(L, ω).
- *run*(L, s, ω, x, n + 1) = (*right injection*(done) if *run*(L, s, ω, x, n) = *right injection*(done), and ((*right injection*((n + 1, (the second component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s)))))) if (the first component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s)))) = *true*, and *left injection*((the second component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s))))) otherwise) if n < T, and *left injection*(state) otherwise) if *run*(L, s, ω, x, n) = *left injection*(state)) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L47) · `OAI.NoiselessRegression.Learner.run`

## *starting status*

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let ω be an element of Ω. Let a = *initial choice*(L, ω).

Then *starting status*(L, ω) = (*right injection*((0, (the second component of a))) if (the first component of a) = *true*, and *left injection*((the second component of a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/NoiselessRegression.lean#L42) · `OAI.NoiselessRegression.Learner.start`

## Labels

| Label | Lean constant |
|---|---|
| *Gaussian sample law* | `OAI.NoiselessRegression.sampleLaw` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *admissible* | `OAI.NoiselessRegression.Learner.Admissible` |
| *almost everywhere measurable* | `AEMeasurable` |
| *angular error* | `OAI.NoiselessRegression.Learner.angularError` |
| *arccos* | `Real.arccos` |
| *estimate* | `OAI.NoiselessRegression.Learner.estimate` |
| *fixed-quadratic memory bound* | `OAI.NoiselessRegression.FixedQuadraticMemory` |
| *initial choice* | `OAI.NoiselessRegression.Learner.initialChoice` |
| *inner product* | `Inner.inner` |
| *learner* | `OAI.NoiselessRegression.Learner` |
| *left injection* | `Sum.inl` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *memory state* | `OAI.NoiselessRegression.State` |
| *mk* | `OAI.NoiselessRegression.Learner.mk` |
| *natural logarithm* | `Real.log` |
| *observation reference measure* | `OAI.NoiselessRegression.observationReference` |
| *output map* | `OAI.NoiselessRegression.Learner.output` |
| *right injection* | `Sum.inr` |
| *run* | `OAI.NoiselessRegression.Learner.run` |
| *sample sequence* | `OAI.NoiselessRegression.Samples` |
| *sphere* | `Metric.sphere` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *starting status* | `OAI.NoiselessRegression.Learner.start` |
| *subquadratic memory bound* | `OAI.NoiselessRegression.SubquadraticMemory` |
| *success probability* | `OAI.NoiselessRegression.Learner.success` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *terminal status* | `OAI.NoiselessRegression.Learner.terminal` |
| *transition map* | `OAI.NoiselessRegression.Learner.transition` |
| *true* | `Bool.true` |
| *uniform sphere law* | `OAI.NoiselessRegression.uniformSphere` |
| *uniform-prior success probability* | `OAI.NoiselessRegression.Learner.uniformSuccess` |
| *unit sphere* | `OAI.NoiselessRegression.UnitSphere` |
| *vector* | `OAI.NoiselessRegression.Vector` |
