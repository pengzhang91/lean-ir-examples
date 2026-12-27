# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the GaussianReplacement readings](../GaussianReplacement.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting B

Let d, m and r be natural numbers. Let W be a type that is a *measurable space*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(m, d))).

### Setting C

Let d ∈ ℕ. Let U be a type that is a *measurable space*. Assume that U is a *standard Borel space*. Let P be an element of *measure*(the type (↥*unit sphere*(d) × U)). Assume that P *is a finite measure*.

### Setting D

Let k and d be natural numbers. Let ρ be an element of *measure*(the type ↥*unit sphere*(d)). Let g be an element of *rows*(k, d). Let y be a function from {0, …, k − 1} to ℝ.

### Setting E

Let d and m be natural numbers. Let U and V be types in universes u_1 and u_2, respectively. Assume that U and V are both *measurable spaces*. Let P be an element of *measure*(the type (↥*unit sphere*(d) × U)). Let κ be an element of *kernel*(the type (U × *rows*(m, d) × ({0, …, m − 1} → ℝ)), V).

## *admissible dimensions*

Let d, m, r and q be natural numbers.

By definition, d, m, r and q are *admissible dimensions* if and only if the following holds.

m, r, q ≥ 1 and m + r < (d − 1)₊ and ((m + r − m)₊ − (q − 1)₊)₊ ≥ 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L43) · `OAI.CurrentProjection.AdmissibleDimensions`

## *conditional row information*

Let d and m be natural numbers. Let W be a type that is a *measurable space*. Assume that W is a *standard Borel space*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(m, d))). Assume that P *is a finite measure*.

By definition, *conditional row information*(P) = *conditional mutual information*(*pushforward*((((p₁, p₂), p₃) ↦ (p₁, p₃, p₂)), P)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L181) · `OAI.CurrentProjection.actualConditionalRowInformation`

## *critical comparison bound*

By definition, *critical comparison bound* holds if and only if the following holds.

There are K ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < K.
- Let d ≥ d₀. Let W be a type that is a *measurable space*. Assume that W is *countable* and a *space with measurable singletons*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(⌊d / 10⌋, d))). Let M = *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), W, *rows*(⌊d / 10⌋, d)), P). Assume that P is *a probability measure*. Suppose that the *first marginal* of M = *uniform sphere prior*(d) ⊗ *Gaussian rows law*(⌊d / 10⌋, d). Suppose that the *Shannon entropy* of (the *second marginal* of M) ≤ *extended positive part*(d<sup>2</sup>). Then *exposed information*((the *first marginal* of P) ⊗ *Gaussian rows law*(⌊d / 10⌋ + (⌊d / 2⌋ − ⌊d / 10⌋)₊, d)) ≤ *exposed information*(*aligned experiment*((⌊d / 2⌋ − ⌊d / 10⌋)₊, P)) + *extended positive part*(K · d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L237) · `OAI.CurrentProjection.CriticalComparisonMain`

## *extended family*

Let W be a type in universe u_1. Assume that W is a *measurable space*. Let T be a type in universe u_2. Let π be an element of *measure*(W). Let f be a function from *message of positive mass*(π) to T. Let t₀ be an element of T. Let w be an element of W.

By definition, *extended family*(π, f, t₀, w) = (f(⟨w⟩) if 0 < π({w}), and t₀ otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L144) · `OAI.CurrentProjection.completeFamily`

## *fiber block growth bound*

By definition, *fiber block growth bound* holds if and only if the following holds.

There are K ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < K.
- Let d ≥ d₀. Let U and V be finite types. Assume that U and V are both *measurable spaces*. Assume that U and V are both *spaces with measurable singletons*. Let P be an element of *measure*(the type (↥*unit sphere*(d) × U)). Assume that P is *a probability measure*. Suppose that the *first marginal* of P = *uniform sphere prior*(d). Let κ be an element of *kernel*(the type (U × *rows*(⌊d / 10⌋, d) × ({0, …, ⌊d / 10⌋ − 1} → ℝ)), V). Assume that κ *is a Markov kernel*. Let N ≥ 1 with (the number of elements of V) ≤ N. Suppose that *natural logarithm*(N) ≤ d<sup>2</sup>. Then *fresh information*(*post-block signal-message law*(P, κ), ⌊d / 3⌋) ≤ *fresh information*(P, ⌊d / 3⌋) + *extended positive part*(K · d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L335) · `OAI.CurrentProjection.FiberBlockMain`

## *Gaussian rows law*

Let k and d be natural numbers.

By definition, *Gaussian rows law*(k, d) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L22) · `OAI.CurrentProjection.gaussianRows`

## *hybrid block growth bound*

By definition, *hybrid block growth bound* holds if and only if the following holds.

There are C, C' ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < C.
- 0 < C'.
- Let d ≥ d₀. Let m ≥ 1 with m ≤ ⌊d / 8⌋. Let U and V be finite types. Assume that U and V are both *measurable spaces*. Assume that U and V are both *spaces with measurable singletons*. Let P be an element of *measure*(the type (↥*unit sphere*(d) × U)). Assume that P is *a probability measure*. Let Q = *averaged fresh information*(P). Suppose that the *first marginal* of P = *uniform sphere prior*(d). Let κ be an element of *kernel*(the type (U × *rows*(m, d) × ({0, …, m − 1} → ℝ)), V). Let R = *post-block signal-message law*(P, κ). Assume that κ *is a Markov kernel*. Let M = *averaged fresh information*(R). Let B ∈ ℝ. Suppose that 0 ≤ B. Suppose that the *Shannon entropy* of (the *second marginal* of R) ≤ *extended positive part*(B). All of the following hold:
  - M − Q ≤ C · m + (m / *number of hybrid levels*(d)) · (C + B / ⌊d / 8⌋) + B / ⌊d / 32⌋.
  - Suppose that B ≤ d<sup>2</sup>. Then M − Q ≤ C' · d.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L319) · `OAI.CurrentProjection.HybridBlockMain`

## *last-two swap*

Let A, B and C be types in universes u_1, u_2 and u_3, respectively. Assume that A, B and C are all *measurable spaces*.

By definition, *last-two swap*(A, B, C) = *measurable bijection*(*bijection*((((p₁, p₂), p₃) ↦ ((p₁, p₃), p₂)), (p ↦ (((the first component of (the first component of p)), (the second component of p)), (the second component of (the first component of p)))), *swap last proof 1*, *swap last proof 2*), *proof 3*(A, B, C), *proof 4*(A, B, C)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L80) · `OAI.CurrentProjection.swapLast`

## *local growth*

Let d ∈ ℕ. Let ρ be an element of *measure*(the type ↥*unit sphere*(d)). Let a ∈ ℕ. Let B ∈ ℝ.

By definition, ρ has *local growth* of exponent a with constant B if and only if the following holds.

Let z be an element of *vector*(d). Let t ∈ ℝ.

Suppose that 0 < t.

Then ρ((the set of members u of *unit sphere*(d) such that *distance*((u : *vector*(d)), z) ≤ t)) ≤ *extended positive part*(B · t<sup>a</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L28) · `OAI.CurrentProjection.LocalGrowth`

## *message of positive mass*

Let W be a type that is a *measurable space*. Let π be an element of *measure*(W).

By definition, elements of *message of positive mass*(π) are members of (the set of elements w of W such that 0 < π({w})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L142) · `OAI.CurrentProjection.PositiveMessage`

## *mixed moment statement*

By definition, *mixed moment statement* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d, m, r and q be natural numbers. Let M = *Gaussian rows law*(m + r, d). Let R = *Gaussian rows law*(m, d). Let Y = *Gaussian rows law*(r, d). Suppose that d, m, r and q are *admissible dimensions*. Let ρ be an element of *measure*(the type ↥*unit sphere*(d)). Suppose that ρ *is a finite measure*. Let B and D be real numbers. Let Q = *moment constant*(C, d, B, D). Suppose that 0 < B. Suppose that 0 < D. Suppose that ρ has *local growth* of exponent m + r with constant B. Suppose that ρ has *local growth* of exponent (d − 1)₊ with constant D. All of the following hold:
  - Let s be a member of *unit sphere*(d). Let δ ∈ ℝ. Suppose that 0 < δ. Then (∫⁻ element X of *rows*(m, d), (∫⁻ element Z of *rows*(r, d), *cube average*(ρ, *tuple concatenation*(X, Z), *noiseless label*(*tuple concatenation*(X, Z), s), δ) ∂Y)<sup>q</sup> ∂R) ≤ Q<sup>q</sup>.
  - Suppose that ρ is *absolutely continuous* with respect to *uniform sphere prior*(d). Then there is a set E of members of *unit sphere*(d) with the following properties:
    - E *is a measurable set*.
    - ρ(E) = 0.
    - Let s be a member of *unit sphere*(d). Suppose that s ∉ E. All of the following hold:
      - For almost every element G of *rows*(m + r, d) under M, (δ ↦ *cube average*(ρ, G, *noiseless label*(G, s), δ)) *tends to* the *neighbourhood filter* of *exact density*(ρ, G, *noiseless label*(G, s)) along *neighbourhood filter within*(0, *open ray above*(0)).
      - (∫⁻ element X of *rows*(m, d), (∫⁻ element Z of *rows*(r, d), *exact density*(ρ, *tuple concatenation*(X, Z), *noiseless label*(*tuple concatenation*(X, Z), s)) ∂Y)<sup>q</sup> ∂R) ≤ Q<sup>q</sup>.
      - Suppose that ρ ≠ 0. Then for almost every element G of *rows*(m + r, d) under M, 0 < *exact density*(ρ, G, *noiseless label*(G, s)) < ⊤.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L49) · `OAI.CurrentProjection.MixedMomentMain`

## *moment bound*

Let C ∈ ℝ. Let d ∈ ℕ. Let B and D be real numbers.

By definition, *moment bound*(C, d, B, D) = *exp*(C · d) · B · (1 + max(*natural logarithm*(D / B), 0)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L130) · `OAI.CurrentProjection.momentBound`

## *one-level comparison bound*

By definition, *one-level comparison bound* holds if and only if the following holds.

There are C ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < C.
- Let d ≥ d₀. Let U be a type that is a *measurable space*. Assume that U is *finite* and a *space with measurable singletons*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × U) × *rows*(⌊d / 32⌋, d))). Let M be the *real number value* of (the *Shannon entropy* of (the *second marginal* of (the *first marginal* of P))). Assume that P is *a probability measure*. Suppose that the *first marginal* of *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), U, *rows*(⌊d / 32⌋, d)), P) = *uniform sphere prior*(d) ⊗ *Gaussian rows law*(⌊d / 32⌋, d). Then *exposed information*((the *first marginal* of P) ⊗ *Gaussian rows law*(⌊d / 32⌋ + (⌊d / 4⌋ − ⌊d / 32⌋)₊, d)) ≤ *exposed information*(*aligned experiment*((⌊d / 4⌋ − ⌊d / 32⌋)₊, P)) + *extended positive part*(C · (d + *natural logarithm*(1 + d + M) + M / d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L246) · `OAI.CurrentProjection.OneLevelComparisonMain`

## *row information*

Let S, W and X be types in universes u_1, u_2 and u_3, respectively. Assume that S, W and X are all *measurable spaces*. Let P be an element of *measure*(the type ((S × W) × X)). Let γ be an element of *measure*(X).

By definition, *row information*(P, γ) = *relative entropy*(P, (the *first marginal* of P) ⊗ γ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L89) · `OAI.CurrentProjection.rowInformation`

## *rows*

Let k and d be natural numbers.

By definition, elements of *rows*(k, d) are functions from {0, …, k − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L16) · `OAI.CurrentProjection.Rows`

## *Shannon entropy*

Let W be a type that is a *measurable space*. Let π be an element of *measure*(W).

By definition, the *Shannon entropy* of π = (∫⁻ element w of W, *extended positive part*(−*natural logarithm*(the *real number value* of π({w}))) ∂π).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L93) · `OAI.CurrentProjection.shannonEntropy`

## *two-label comparison bound*

By definition, *two-label comparison bound* holds if and only if the following holds.

There are C ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < C.
- Let d ≥ d₀. Let V be a type that is a *measurable space*. Assume that V is *finite* and a *space with measurable singletons*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × V) × *rows*(⌊d / 8⌋, d))). Assume that P is *a probability measure*. Suppose that the *first marginal* of *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), V, *rows*(⌊d / 8⌋, d)), P) = *uniform sphere prior*(d) ⊗ *Gaussian rows law*(⌊d / 8⌋, d). Suppose that the *Shannon entropy* of (the *second marginal* of (the *first marginal* of P)) ≤ *extended positive part*(d<sup>2</sup>). Then *exposed information*((the *first marginal* of P) ⊗ *Gaussian rows law*(⌊d / 8⌋ + (⌊d / 2⌋ − ⌊d / 8⌋)₊, d)) ≤ *exposed information*(*aligned experiment*((⌊d / 2⌋ − ⌊d / 8⌋)₊, P)) + *extended positive part*(C · d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L256) · `OAI.CurrentProjection.TwoLabelComparisonMain`

## *two-point fiber identity*

By definition, *two-point fiber identity* holds if and only if the following holds.

Let d and k be natural numbers. Let F = *two-point right measure*(d, k).

Suppose that 1 ≤ k, and call this assumption h. Suppose that k < (d − 1)₊.

Then (*two-point left measure*(d, k), using *fiber two point main proof 2*(d, k, h)) *is a finite measure*, F *is a finite measure* and (*two-point left measure*(d, k), using *fiber two point main proof 2*(d, k, h)) = F.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L425) · `OAI.CurrentProjection.FiberTwoPointMain`

## *uniform sphere prior*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *uniform sphere prior*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L18) · `OAI.CurrentProjection.uniformSphere`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L14) · `OAI.CurrentProjection.Sphere`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L12) · `OAI.CurrentProjection.Vector`

## *experiment with fresh rows*

*Setting B.*

By definition, *experiment with fresh rows*(r, P) = P ⊗ *Gaussian rows law*(r, d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L105) · `OAI.CurrentProjection.actualExperiment`

## *observed data*

Let d, m and r be natural numbers. Let W be a type. Let p be a pair in ((↥*unit sphere*(d) × W) × *rows*(m, d)) × *rows*(r, d). Let M = *tuple concatenation*((the second component of (the first component of p)), (the second component of p)).

By definition, *observed data*(p) = ((M, (the second component of (the first component of (the first component of p)))), *noiseless label*(M, ↑(the first component of (the first component of (the first component of p))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L114) · `OAI.CurrentProjection.actualObservation`

## *aligned experiment*

*Setting B.*

By definition, *aligned experiment*(r, P) = *pushforward*((((p₁, p₂), p₃) ↦ (p₁, *tuple concatenation*(p₂, p₃))), *experiment with fresh rows*(r, P)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L220) · `OAI.CurrentProjection.alignedExperiment`

## *averaged fresh information*

*Setting C.*

By definition, *averaged fresh information*(P) = (the sum of (the *real number value* of *fresh information*(P, k)) over all k ∈ ℕ with *first hybrid level*(d) ≤ k ≤ *last hybrid level*(d)) / *number of hybrid levels*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L313) · `OAI.CurrentProjection.averagedFreshInformation`

## *conditional mutual information*

Let Z, A and B be types in universes u_1, u_2 and u_3, respectively. Assume that Z, A and B are all *measurable spaces*. Assume that A and B are both *standard Borel spaces*. Let P be an element of *measure*(the type (Z × A × B)). Assume that P *is a finite measure*.

By definition, *conditional mutual information*(P) = (*relative entropy*(P, *composition product*(the *first marginal* of P, *product kernel*(*first marginal kernel*(*conditional kernel*(P)), *second marginal kernel*(*conditional kernel*(P))))) if (the type (A × B)) is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L96) · `OAI.CurrentProjection.conditionalMutualInformation`

## *cube average*

*Setting D.* Let δ ∈ ℝ.

By definition, *cube average*(ρ, g, y, δ) = *extended positive part*(((2 · δ)⁻¹)<sup>k</sup>) · ρ((the set of members u of *unit sphere*(d) such that |*noiseless label*(g, u, i) − y(i)| ≤ δ for every i ∈ {0, …, k − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L32) · `OAI.CurrentProjection.cubeAverage`

## *post-block signal-message law*

*Setting E.*

By definition, *post-block signal-message law*(P, κ) = *pushforward*(((((z₁, z₂), z₃), z₄) ↦ (z₁, z₄)), *block law*(P, κ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L289) · `OAI.CurrentProjection.endingSignalLaw`

## *exact density*

*Setting D.* Let f = (j ∈ ℕ ↦ the *real number value* of *cube average*(ρ, g, y, 1 / j)).

Then *exact density*(ρ, g, y) = (*extended positive part*(*chosen witness of existence*((the property L ↦ f *tends to* the *neighbourhood filter* of L along *filter at infinity*))) if (there is L ∈ ℝ such that f *tends to* the *neighbourhood filter* of L along *filter at infinity*), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L37) · `OAI.CurrentProjection.exactDensity`

## *exposed information*

Let d and k be natural numbers. Let W be a type that is a *measurable space*. Assume that W is a *standard Borel space*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(k, d))). Assume that P *is a finite measure*.

By definition, *exposed information*(P) = *conditional mutual information*(*pushforward*(*exposed joint map*, P)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L233) · `OAI.CurrentProjection.exposedInformation`

## *two-point left measure*

Let d and k be natural numbers. Assume that (the type ↥*unit sphere*(d)) is *nonempty*.

By definition, *two-point left measure*(d, k) = *pushforward*((((z₁, z₂), z₃) ↦ (z₁, z₂, z₃)), *composition product*(*measure with density*(*Gaussian rows law*(k, d) ⊗ *uniform sphere prior*(d), (z ↦ *exact density*(*uniform sphere prior*(d), (the first component of z), *noiseless label*((the first component of z), ↑(the second component of z))))), *kernel precomposition*(*spherical fiber kernel*(d, k), (z ↦ ((the first component of z), *noiseless label*((the first component of z), ↑(the second component of z)))), *fiber two point left proof 1*(d, k)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L378) · `OAI.CurrentProjection.fiberTwoPointLeft`

## *two-point right measure*

Let d and k be natural numbers.

By definition, *two-point right measure*(d, k) = *two-point constant*(k) • *pushforward*(*swap*, *composition product*(*measure with density*(*uniform sphere prior*(d) ⊗ *uniform sphere prior*(d), *fiber distance weight*(k)), *orthogonal rows kernel*(d, k))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L404) · `OAI.CurrentProjection.fiberTwoPointRight`

## *fresh information*

*Setting C.* Let k ∈ ℕ.

By definition, *fresh information*(P, k) = *exposed information*(P ⊗ *Gaussian rows law*(k, d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L303) · `OAI.CurrentProjection.freshInformation`

## *number of hybrid levels*

Let d ∈ ℕ.

By definition, *number of hybrid levels*(d) = (*last hybrid level*(d) − *first hybrid level*(d))₊ + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L311) · `OAI.CurrentProjection.hybridCount`

## *noiseless label*

Let k and d be natural numbers. Let g be an element of *rows*(k, d). Let s be an element of *vector*(d). Let i ∈ {0, …, k − 1}.

By definition, *noiseless label*(g, s, i) = *inner product*(ℝ, s, g(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L25) · `OAI.CurrentProjection.label`

## *positive part of log*

Let x ∈ [0, ∞].

By definition, *positive part of log*(x) = max(*natural logarithm*(the *real number value* of x), 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L133) · `OAI.CurrentProjection.logPositive`

## *moment constant*

Let C ∈ ℝ. Let d ∈ ℕ. Let B and D be real numbers.

By definition, *moment constant*(C, d, B, D) = *extended positive part*(*exp*(C · d) · B · (1 + max(*natural logarithm*(D / B), 0))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L46) · `OAI.CurrentProjection.momentConstant`

## *selected cube average*

Let k and d be natural numbers. Let W be a type. Let ρ be a function from W to *measure*(the type ↥*unit sphere*(d)). Let δ ∈ ℝ. Let z be a pair in (*rows*(k, d) × W) × ({0, …, k − 1} → ℝ).

By definition, *selected cube average*(ρ, δ, z) = *cube average*(ρ((the second component of (the first component of z))), (the first component of (the first component of z)), (the second component of z), δ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L124) · `OAI.CurrentProjection.selectedCube`

## *selected exact density*

Let k and d be natural numbers. Let W be a type. Let ρ be a function from W to *measure*(the type ↥*unit sphere*(d)). Let z be a pair in (*rows*(k, d) × W) × ({0, …, k − 1} → ℝ).

By definition, *selected exact density*(ρ, z) = *exact density*(ρ((the second component of (the first component of z))), (the first component of (the first component of z)), (the second component of z)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L127) · `OAI.CurrentProjection.selectedExact`

## *block law*

*Setting E.*

By definition, *block law*(P, κ) = *composition product*(P ⊗ *Gaussian rows law*(m, d), *kernel precomposition*(κ, *block input*, *measurable block input*(d, m, U))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L275) · `OAI.CurrentProjection.blockLaw`

## *exposed joint map*

Let d and k be natural numbers. Let W be a type. Let p be a pair in (↥*unit sphere*(d) × W) × *rows*(k, d).

By definition, *exposed joint map*(p) = (((the second component of p), *noiseless label*((the second component of p), ↑(the first component of (the first component of p)))), (the first component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L230) · `OAI.CurrentProjection.exposedJointMap`

## *fiber distance weight*

Let d and k be natural numbers. Let z be a pair in ↥*unit sphere*(d) × ↥*unit sphere*(d).

By definition, *fiber distance weight*(k, z) = (*extended positive part*(‖(↑(the first component of z) : *vector*(d)) − (↑(the second component of z) : *vector*(d))‖)⁻¹)<sup>k</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L401) · `OAI.CurrentProjection.fiberDistanceWeight`

## *two-point constant*

Let k ∈ ℕ.

By definition, *two-point constant*(k) = *extended positive part*((√(2 · *π*)⁻¹)<sup>k</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L394) · `OAI.CurrentProjection.fiberTwoPointConstant`

## *first hybrid level*

Let d ∈ ℕ.

By definition, *first hybrid level*(d) = ⌊(d + 3) / 4⌋.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L307) · `OAI.CurrentProjection.hybridFirst`

## *last hybrid level*

Let d ∈ ℕ.

By definition, *last hybrid level*(d) = ⌊d / 2⌋.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L309) · `OAI.CurrentProjection.hybridLast`

## *negative part of log*

Let x ∈ [0, ∞].

By definition, *negative part of log*(x) = (⊤ if x = 0, and *extended positive part*(−*natural logarithm*(the *real number value* of x)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L135) · `OAI.CurrentProjection.logNegative`

## *orthogonal rows kernel*

Let d and k be natural numbers.

By definition, *orthogonal rows kernel*(d, k) = *dependent map kernel*(*constant kernel*(the type (↥*unit sphere*(d) × ↥*unit sphere*(d)), *Gaussian rows law*(k, d)), (z ↦ (i ↦ *orthogonal component*(↑(the first component of (the first component of z)) − ↑(the second component of (the first component of z)), *second projection*(z, i))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L390) · `OAI.CurrentProjection.perpendicularRowsKernel`

## *spherical fiber kernel*

Let d and k be natural numbers. Assume that (the type ↥*unit sphere*(d)) is *nonempty*.

By definition, *spherical fiber kernel*(d, k) = *conditional kernel*(*fiber observation law*(d, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L367) · `OAI.CurrentProjection.sphericalFiberKernel`

## *block input*

Let d and m be natural numbers. Let U be a type. Let z be a pair in (↥*unit sphere*(d) × U) × *rows*(m, d).

By definition, *block input*(z) = ((the second component of (the first component of z)), (the second component of z), *noiseless label*((the second component of z), ↑(the first component of (the first component of z)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L265) · `OAI.CurrentProjection.blockInput`

## *dependent map kernel*

Let A, B and D be types in universes u_1, u_2 and u_3, respectively. Assume that A, B and D are all *measurable spaces*. Let κ be an element of *kernel*(A, B). Let f be a function from A × B to D.

By definition, *dependent map kernel*(κ, f) = *kernel push-forward*(*product kernel*(*identity kernel*, κ), f).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L346) · `OAI.CurrentProjection.dependentMapKernel`

## *fiber observation law*

Let d and k be natural numbers.

By definition, *fiber observation law*(d, k) = *pushforward*((z ∈ (*rows*(k, d) × ↥*unit sphere*(d)) ↦ (((((the first component of z), *noiseless label*((the first component of z), (↑(the second component of z) : *vector*(d)))) : (*rows*(k, d) × ({0, …, k − 1} → ℝ))), (the second component of z)) : ((*rows*(k, d) × ({0, …, k − 1} → ℝ)) × ↥*unit sphere*(d)))), *Gaussian rows law*(k, d) ⊗ *uniform sphere prior*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L350) · `OAI.CurrentProjection.fiberObservationLaw`

## *measurable block input*

Let d and m be natural numbers. Let U be a type that is a *measurable space*.

Then (z ∈ ((↥*unit sphere*(d) × U) × *rows*(m, d)) ↦ *block input*(z)) is *measurable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L269) · `OAI.CurrentProjection.measurable_blockInput`

## *orthogonal component*

Let d ∈ ℕ. Let v and g be elements of *vector*(d).

By definition, *orthogonal component*(v, g) = g − ((*inner product*(ℝ, v, g) / ‖v‖<sup>2</sup>) • v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L385) · `OAI.CurrentProjection.perpendicularRow`

## Labels without a checked definition

- *actual row conclusion* `OAI.CurrentProjection.ActualRowConclusion`: no reading yet (ValueError: + on EReal is not known to be exact arithmetic, which a reading does not write yet)
- *actual row source conclusion* `OAI.CurrentProjection.ActualRowSourceConclusion`: no reading yet (ValueError: + on EReal is not known to be exact arithmetic, which a reading does not write yet)
- *extended log expectation* `OAI.CurrentProjection.extendedLogExpectation`: no reading yet (ValueError: − on EReal is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Gaussian rows law* | `OAI.CurrentProjection.gaussianRows` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *Shannon entropy* | `OAI.CurrentProjection.shannonEntropy` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *absolutely continuous* | `MeasureTheory.Measure.AbsolutelyContinuous` |
| *admissible dimensions* | `OAI.CurrentProjection.AdmissibleDimensions` |
| *aligned experiment* | `OAI.CurrentProjection.alignedExperiment` |
| *averaged fresh information* | `OAI.CurrentProjection.averagedFreshInformation` |
| *bijection* | `Equiv.mk` |
| *block input* | `OAI.CurrentProjection.blockInput` |
| *block law* | `OAI.CurrentProjection.blockLaw` |
| *chosen witness of existence* | `Exists.choose` |
| *composition product* | `MeasureTheory.Measure.compProd` |
| *conditional kernel* | `MeasureTheory.Measure.condKernel` |
| *conditional mutual information* | `OAI.CurrentProjection.conditionalMutualInformation` |
| *conditional row information* | `OAI.CurrentProjection.actualConditionalRowInformation` |
| *constant kernel* | `ProbabilityTheory.Kernel.const` |
| *countable* | `Countable` |
| *critical comparison bound* | `OAI.CurrentProjection.CriticalComparisonMain` |
| *cube average* | `OAI.CurrentProjection.cubeAverage` |
| *dependent map kernel* | `OAI.CurrentProjection.dependentMapKernel` |
| *distance* | `Dist.dist` |
| *exact density* | `OAI.CurrentProjection.exactDensity` |
| *exp* | `Real.exp` |
| *experiment with fresh rows* | `OAI.CurrentProjection.actualExperiment` |
| *exposed information* | `OAI.CurrentProjection.exposedInformation` |
| *exposed joint map* | `OAI.CurrentProjection.exposedJointMap` |
| *extended family* | `OAI.CurrentProjection.completeFamily` |
| *extended positive part* | `ENNReal.ofReal` |
| *fiber block growth bound* | `OAI.CurrentProjection.FiberBlockMain` |
| *fiber distance weight* | `OAI.CurrentProjection.fiberDistanceWeight` |
| *fiber observation law* | `OAI.CurrentProjection.fiberObservationLaw` |
| *fiber two point left proof 1* | `OAI.CurrentProjection.fiberTwoPointLeft._proof_1` |
| *fiber two point main proof 2* | `OAI.CurrentProjection.FiberTwoPointMain._proof_2` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Finite` |
| *first hybrid level* | `OAI.CurrentProjection.hybridFirst` |
| *first marginal* | `MeasureTheory.Measure.fst` |
| *first marginal kernel* | `ProbabilityTheory.Kernel.fst` |
| *fresh information* | `OAI.CurrentProjection.freshInformation` |
| *hybrid block growth bound* | `OAI.CurrentProjection.HybridBlockMain` |
| *identity kernel* | `ProbabilityTheory.Kernel.id` |
| *inner product* | `Inner.inner` |
| *is a Markov kernel* | `ProbabilityTheory.IsMarkovKernel` |
| *is a finite measure* | `MeasureTheory.IsFiniteMeasure` |
| *is a measurable set* | `MeasurableSet` |
| *kernel* | `ProbabilityTheory.Kernel` |
| *kernel precomposition* | `ProbabilityTheory.Kernel.comap` |
| *kernel push-forward* | `ProbabilityTheory.Kernel.map` |
| *last hybrid level* | `OAI.CurrentProjection.hybridLast` |
| *last-two swap* | `OAI.CurrentProjection.swapLast` |
| *local growth* | `OAI.CurrentProjection.LocalGrowth` |
| *measurable* | `Measurable` |
| *measurable bijection* | `MeasurableEquiv.mk` |
| *measurable block input* | `OAI.CurrentProjection.measurable_blockInput` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *message of positive mass* | `OAI.CurrentProjection.PositiveMessage` |
| *mixed moment statement* | `OAI.CurrentProjection.MixedMomentMain` |
| *moment bound* | `OAI.CurrentProjection.momentBound` |
| *moment constant* | `OAI.CurrentProjection.momentConstant` |
| *natural logarithm* | `Real.log` |
| *negative part of log* | `OAI.CurrentProjection.logNegative` |
| *neighbourhood filter* | `nhds` |
| *neighbourhood filter within* | `nhdsWithin` |
| *noiseless label* | `OAI.CurrentProjection.label` |
| *nonempty* | `Nonempty` |
| *number of hybrid levels* | `OAI.CurrentProjection.hybridCount` |
| *observed data* | `OAI.CurrentProjection.actualObservation` |
| *one-level comparison bound* | `OAI.CurrentProjection.OneLevelComparisonMain` |
| *open ray above* | `Set.Ioi` |
| *orthogonal component* | `OAI.CurrentProjection.perpendicularRow` |
| *orthogonal rows kernel* | `OAI.CurrentProjection.perpendicularRowsKernel` |
| *positive part of log* | `OAI.CurrentProjection.logPositive` |
| *post-block signal-message law* | `OAI.CurrentProjection.endingSignalLaw` |
| *product kernel* | `ProbabilityTheory.Kernel.prod` |
| *proof 3* | `OAI.CurrentProjection.swapLast._proof_3` |
| *proof 4* | `OAI.CurrentProjection.swapLast._proof_4` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *real number value* | `ENNReal.toReal` |
| *relative entropy* | `InformationTheory.klDiv` |
| *row information* | `OAI.CurrentProjection.rowInformation` |
| *rows* | `OAI.CurrentProjection.Rows` |
| *second marginal* | `MeasureTheory.Measure.snd` |
| *second marginal kernel* | `ProbabilityTheory.Kernel.snd` |
| *second projection* | `Prod.snd` |
| *selected cube average* | `OAI.CurrentProjection.selectedCube` |
| *selected exact density* | `OAI.CurrentProjection.selectedExact` |
| *space with measurable singletons* | `MeasurableSingletonClass` |
| *sphere* | `Metric.sphere` |
| *spherical fiber kernel* | `OAI.CurrentProjection.sphericalFiberKernel` |
| *standard Borel space* | `StandardBorelSpace` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *swap* | `Prod.swap` |
| *swap last proof 1* | `OAI.CurrentProjection.swapLast._proof_1` |
| *swap last proof 2* | `OAI.CurrentProjection.swapLast._proof_2` |
| *tends to* | `Filter.Tendsto` |
| *tuple concatenation* | `Fin.append` |
| *two-label comparison bound* | `OAI.CurrentProjection.TwoLabelComparisonMain` |
| *two-point constant* | `OAI.CurrentProjection.fiberTwoPointConstant` |
| *two-point fiber identity* | `OAI.CurrentProjection.FiberTwoPointMain` |
| *two-point left measure* | `OAI.CurrentProjection.fiberTwoPointLeft` |
| *two-point right measure* | `OAI.CurrentProjection.fiberTwoPointRight` |
| *uniform sphere prior* | `OAI.CurrentProjection.uniformSphere` |
| *unit sphere* | `OAI.CurrentProjection.Sphere` |
| *vector* | `OAI.CurrentProjection.Vector` |
| *π* | `Real.pi` |
