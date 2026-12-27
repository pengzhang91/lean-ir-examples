# Glossary · Subpolynomial dimension reduction in Lₚ (result 094)

Definitions of the labels in [the SubpolynomialLp readings](../SubpolynomialLp.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *least dimension*

Let p ∈ ℝ. Let n ∈ ℕ. Let D ∈ ℝ.

By definition, *least dimension*(p, n, D) = the *infimum* of {d ∈ ℕ : d is a *sufficient dimension* for n points with exponent p and distortion D}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubpolynomialLp.lean#L24) · `OAI.SubpolynomialLp.dimension`

## *sufficient dimension*

Let p ∈ ℝ. Let n ∈ ℕ. Let D ∈ ℝ. Let d ∈ ℕ.

By definition, d is a *sufficient dimension* for n points with exponent p and distortion D if and only if the following holds.

Let Ω be a type. Let mΩ be an element of *measurable space*(Ω). Let μ be an element of *measure*(Ω). Let x be a function from {0, …, n − 1} to ↥*Lebesgue space*(ℝ, *extended positive part*(p), μ).

Suppose that x is injective.

Then there are a function y from {0, …, n − 1} and {0, …, d − 1} to ℝ and s ∈ ℝ with the following properties:
- 0 < s.
- Let i and j be elements of {0, …, n − 1}. Let C = *ℓp distance*(p, y(i), y(j)). Then s · ‖x(i) − x(j)‖ ≤ C and C ≤ D · s · ‖x(i) − x(j)‖.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubpolynomialLp.lean#L15) · `OAI.SubpolynomialLp.GoodDimension`

## *γ*

Let p ∈ ℝ.

By definition, *γ*(p) = (2 − p if p < 2, and 1 − 2 / p otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubpolynomialLp.lean#L29) · `OAI.SubpolynomialLp.gamma`

## *ℓp distance*

Let p ∈ ℝ. Let d ∈ ℕ. Let x and y be functions from {0, …, d − 1} to ℝ.

By definition, *ℓp distance*(p, x, y) = (the sum of (|x(a) − y(a)|<sup>p</sup>) over all a ∈ {0, …, d − 1})<sup>1 / p</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubpolynomialLp.lean#L12) · `OAI.SubpolynomialLp.coordinateDistance`

## Labels

| Label | Lean constant |
|---|---|
| *Lebesgue space* | `MeasureTheory.Lp` |
| *extended positive part* | `ENNReal.ofReal` |
| *infimum* | `InfSet.sInf` |
| *least dimension* | `OAI.SubpolynomialLp.dimension` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *sufficient dimension* | `OAI.SubpolynomialLp.GoodDimension` |
| *γ* | `OAI.SubpolynomialLp.gamma` |
| *ℓp distance* | `OAI.SubpolynomialLp.coordinateDistance` |
