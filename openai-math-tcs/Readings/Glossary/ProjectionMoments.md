# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the ProjectionMoments readings](../ProjectionMoments.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d, M and T be natural numbers. Let K be an element of *finite kernel learner*(d, M, T).

### Setting B

Let d, M and T be natural numbers. Let Ξ be a type that is a *measurable space*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Let ρ be an element of *measure*(Ξ). Let ε ∈ ℝ.

### Setting C

Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space* and a *Borel space*.

### Setting D

Let E be a real inner product space. Assume that E is a *measurable space*. Let ν be an element of *measure*(E).

## *all-radii block estimate*

By definition, *all-radii block estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d ≥ 16. Let U = *ambient uniform sphere law*(*Euclidean space*(ℝ, {0, …, d − 1})). Let k = ⌊d / 4⌋. Let β = (d : ℝ) − 1 − (k : ℝ). Let N ∈ ℕ. Let f be a function from {0, …, N − 1} and ℝ<sup>d</sup> to [0, ∞]. Suppose that f(j) is *measurable* for every j ∈ {0, …, N − 1}. Suppose that for every j ∈ {0, …, N − 1}, f(j, s) ≤ 1 for every s ∈ ℝ<sup>d</sup>. Let K ∈ ℝ with 0 ≤ K. Suppose that *measure with density*(U, f(j)) satisfies the *ball mass bound* with constant K and exponent β for every j ∈ {0, …, N − 1}. Let Q be a function from {0, …, N − 1} and ({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k) to [0, ∞]. Suppose that Q(j) is *measurable* for every j ∈ {0, …, N − 1}. Suppose that (the sum of Q(j, z) over all j ∈ {0, …, N − 1}) ≤ 1 for every pair z in ({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k). Then *measure with density*(U, *fractional block weight*(Q, f)) satisfies the *ball mass bound* with constant C<sup>d</sup> · (N : ℝ)<sup>1 / (k : ℝ)</sup> · K and exponent β.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L610) · `OAI.ProjectionMoments.AllRadiiBlockBound`

## *all-radii sphere moment estimate*

By definition, *all-radii sphere moment estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d ≥ 16. Let k = ⌊d / 4⌋. Let β = (d : ℝ) − 1 − (k : ℝ). Let f be a function from ℝ<sup>d</sup> to [0, ∞]. Suppose that f is *measurable*. Suppose that f(s) ≤ 1 for every s ∈ ℝ<sup>d</sup>. Let K ∈ ℝ with 0 ≤ K. Suppose that *measure with density*(*ambient uniform sphere law*(*Euclidean space*(ℝ, {0, …, d − 1})), f) satisfies the *ball mass bound* with constant K and exponent β. Let z ∈ ℝ<sup>d</sup>. Let R ∈ ℝ. Suppose that 0 < R. Let u be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Suppose that u is *orthonormal* over (the type ℝ). Let μ = *weighted sphere restriction*(f, *closed ball*(z, R)). Let U = *coordinate density*(μ, k). All of the following hold:
  - U is *measurable*.
  - Let A be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Suppose that A is *orthonormal* over (the type ℝ). Then *measure with density*(*Lebesgue measure*, (y ↦ U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ)))))) = *pushforward*(*coordinate projection map*(A), μ).
  - Let A be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Suppose that A is *orthonormal* over (the type ℝ). Let y be a function from {0, …, k − 1} to ℝ. Suppose that R < ‖*Lp vector*(2, y − *coordinate projection map*(A)(z))‖. Then U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ)))) = 0.
  - (∫⁻ function A from {0, …, k − 1} to ℝ<sup>d</sup>, (∫⁻ function y from {0, …, k − 1} to ℝ, U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ))))<sup>k</sup> ∂*Lebesgue measure*) ∂*random frame law*(u))<sup>1 / (k : ℝ)</sup> ≤ *extended positive part*(C<sup>d</sup> · (C · √(d : ℝ))<sup>(k : ℝ) · (1 − 1 / (k : ℝ))</sup> · K · R<sup>β − (k : ℝ) · (1 − 1 / (k : ℝ))</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L554) · `OAI.ProjectionMoments.AllRadiiSphereMoment`

## *asymptotic cap bound at a fixed stopping time*

By definition, *asymptotic cap bound at a fixed stopping time* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on C and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M(d), T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Let t ∈ ℕ with t ≤ T. Let k = ⌊d / 16⌋. Let α = ((d : ℝ) − 1) / 2. Then *seed-averaged probability of stopping with success at step*(K, ρ, ε, t) ≤ *extended positive part*(*exp*(C · (d : ℝ) · (1 + (⌊(t + k − 1)₊ / k⌋ : ℝ))) · (ε / 2)<sup>α</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L665) · `OAI.ProjectionMoments.CapFixedStoppingAsymptotic`

## *asymptotic cap bound summed over stopping times*

By definition, *asymptotic cap bound summed over stopping times* holds if and only if the following holds.

There are C₁, C₂ ∈ ℝ with the following properties:
- 0 < C₁.
- 0 < C₂.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on C₁, C₂ and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M(d), T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Then *seed-averaged success probability*(K, ρ, ε) ≤ *extended positive part*(((T : ℝ) + 1) · *exp*(C₁ · (d : ℝ) + C₂ · (T : ℝ) − (d : ℝ) · *natural logarithm*(1 / ε) / 3)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L678) · `OAI.ProjectionMoments.CapTotalStoppingAsymptotic`

## *cap bound at a fixed stopping time*

By definition, *cap bound at a fixed stopping time* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d, M and T be natural numbers. Let U = *exp*(C · (d : ℝ)). Suppose that 32 ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Let t ∈ ℕ with t ≤ T. Let k = ⌊d / 16⌋. Let α = ((d : ℝ) − 1) / 2. Then *seed-averaged probability of stopping with success at step*(K, ρ, ε, t) ≤ *extended positive part*(U · (ε / 2)<sup>α</sup> · (U · 2<sup>(M : ℝ) / (k : ℝ)</sup>)<sup>⌊(t + k − 1)₊ / k⌋</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L643) · `OAI.ProjectionMoments.CapFixedStoppingCost`

## *cap bound summed over stopping times*

By definition, *cap bound summed over stopping times* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d, M and T be natural numbers. Let U = *exp*(C · (d : ℝ)). Suppose that 32 ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Let k = ⌊d / 16⌋. Let α = ((d : ℝ) − 1) / 2. Then *seed-averaged success probability*(K, ρ, ε) ≤ *extended positive part*(((T : ℝ) + 1) · U · (ε / 2)<sup>α</sup> · (U · 2<sup>(M : ℝ) / (k : ℝ)</sup>)<sup>⌊(T + k − 1)₊ / k⌋</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L654) · `OAI.ProjectionMoments.CapTotalStoppingCost`

## *fixed-offset Riesz density estimate*

By definition, *fixed-offset Riesz density estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d ≥ 16. Let k = ⌊d / 8⌋. Let α = (d : ℝ) / 2. Let h_1 be a function from ℝ<sup>d</sup> to [0, ∞]. Let V = *supremum of the Riesz potential*(α, h_1). Suppose that h_1 is *measurable*. Suppose that h_1(s) ≤ 1 for every s ∈ ℝ<sup>d</sup>. Let z ∈ ℝ<sup>d</sup>. Let ρ ∈ ℝ. Suppose that 0 < ρ. Let H be a set of vectors in ℝ<sup>d</sup>. Let S = *weighted sphere restriction*(h_1, H). Let U = *lower density*(S, k). Suppose that H *is a measurable set*. Suppose that H ≤ *closed ball*(z, ρ). All of the following hold:
  - V < ⊤.
  - U is *measurable*.
  - Let A be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Suppose that A is *linearly independent* over (the type ℝ). Then *measure with density*(*Lebesgue measure*, (y ↦ U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k)))))) = *pushforward*(*row inner-product map*(A), S).
  - (∫⁻ function A from {0, …, k − 1} to ℝ<sup>d</sup>, U(((A, *row inner-product map*(A)(z) + b) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k))))<sup>k</sup> ∂(the product of copies of *standard Gaussian measure*(*Euclidean space*(ℝ, {0, …, d − 1})) indexed by {0, …, k − 1}))<sup>1 / (k : ℝ)</sup> ≤ *extended positive part*(C<sup>d</sup>) · V · *extended positive part*(ρ<sup>α − (k : ℝ)</sup>) for every element b of *label vector*(k).
  - Let A be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Let y be an element of *label vector*(k). Suppose that ‖*row inner-product map*(A)‖ · ρ < ‖y − *row inner-product map*(A)(z)‖. Then U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k)))) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L592) · `OAI.ProjectionMoments.DeterministicOffsetDensity`

## *fixed-quadratic memory bound for kernel learners*

By definition, *fixed-quadratic memory bound for kernel learners* holds if and only if the following holds.

Let A₀ ∈ ℝ.

Suppose that 0 < A₀.

Then there is c ∈ ℝ with the following properties:
- 0 < c.
- There is d₀ ∈ ℕ, depending only on A₀ and c, with the following property. Let d ≥ d₀. Let M and T be natural numbers. Suppose that M ≤ A₀ · d<sup>2</sup>. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Suppose that 2 / 3 ≤ *seed-averaged success probability*(K, ρ, ε). Then c · d · *natural logarithm*(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L270) · `OAI.NoiselessRegression.FiniteKernelLearner.FixedQuadraticMemory`

## *Haar streaming bound*

By definition, *Haar streaming bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d, M and T be natural numbers. Suppose that 16 ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Let k = ⌊d / 4⌋. Let N' = ((k : ℝ) + 2) · 2<sup>M</sup>. Then *seed-averaged success probability*(K, ρ, ε) ≤ *extended positive part*(C<sup>d</sup> · ε<sup>k</sup> · (C<sup>d</sup> · N'<sup>1 / (k : ℝ)</sup>)<sup>⌊(T + k − 1)₊ / k⌋</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L623) · `OAI.ProjectionMoments.HaarStreamingCost`

## *integrated frame moment estimate*

By definition, *integrated frame moment estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d, k and q be natural numbers. Let β, K and R be real numbers. Let ν be an element of *measure*(*Euclidean space*(ℝ, {0, …, d − 1})). Let U = *coordinate density*(ν, k). Assume that ν *is a finite measure*. Let z ∈ ℝ<sup>d</sup>. Let u be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Let F = *random frame law*(u). Suppose that 1 ≤ k. Suppose that 2 ≤ q. Suppose that k + q ≤ d. Suppose that 0 < β. Suppose that in ℝ, β ≤ d. Suppose that in ℝ, 1 ≤ β − k − (q − 2). Suppose that 0 ≤ K. Suppose that 0 < R. Suppose that *support*(ν) ≤ *closed ball*(z, R). Suppose that ν satisfies the *ball mass bound* with constant K and exponent β. Suppose that u is *orthonormal* over (the type ℝ). Suppose that for almost every function A from {0, …, k − 1} to ℝ<sup>d</sup> under F, *pushforward*(*coordinate projection map*(A), ν) is *absolutely continuous* with respect to *Lebesgue measure*. All of the following hold:
  - U is *measurable*.
  - For almost every function A from {0, …, k − 1} to ℝ<sup>d</sup> under F, *measure with density*(*Lebesgue measure*, (y ↦ U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ)))))) = *pushforward*(*coordinate projection map*(A), ν).
  - Let A be a function from {0, …, k − 1} to ℝ<sup>d</sup>. Suppose that A is *orthonormal* over (the type ℝ). Let y be a function from {0, …, k − 1} to ℝ. Suppose that R < ‖*Lp vector*(2, y − *coordinate projection map*(A)(z))‖. Then U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ)))) = 0.
  - (∫⁻ function A from {0, …, k − 1} to ℝ<sup>d</sup>, (∫⁻ function y from {0, …, k − 1} to ℝ, U(((A, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × ({0, …, k − 1} → ℝ))))<sup>q</sup> ∂*Lebesgue measure*) ∂F)<sup>1 / (q : ℝ)</sup> ≤ *extended positive part*(C<sup>d</sup> · (C · √(d : ℝ))<sup>(k : ℝ) · (1 − 1 / (q : ℝ))</sup> · K · R<sup>β − (k : ℝ) · (1 − 1 / (q : ℝ))</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L514) · `OAI.ProjectionMoments.IntegratedFrameMoment`

## *normalized unit-ball moment estimate*

By definition, *normalized unit-ball moment estimate* holds if and only if the following holds.

Let D ∈ ℝ.

Suppose that 0 < D.

Then there is C_D ∈ ℝ with the following properties:
- 0 < C_D.
- Let d ≥ 32. Let U = *Euclidean space*(ℝ, {0, …, d − 1}). Let k = ⌊d / 16⌋. Let λ = ((d : ℝ) − 1) / 2. Let ν be an element of *measure*(U). Assume that ν *is a finite measure*. Let u be a function from {0, …, k − 1} to U. Let V = *normalized density*(ν, k, u). Suppose that ν(the universal set) ≤ 1. Suppose that *support*(ν) ≤ *closed ball*(0, 1). Suppose that ν satisfies the *ball mass bound* with constant D<sup>d</sup> and exponent λ. Suppose that u is *orthonormal* over (the type ℝ). Suppose that for almost every function X from {0, …, k − 1} to U under (the product of copies of *standard Gaussian measure*(U) indexed by {0, …, k − 1}), *pushforward*(*row inner-product map*(*polar frame*(u, X)), ν) is *absolutely continuous* with respect to *Lebesgue measure*. All of the following hold:
  - V is *measurable*.
  - For almost every function X from {0, …, k − 1} to U under (the product of copies of *standard Gaussian measure*(U) indexed by {0, …, k − 1}), *measure with density*((*unit ball volume*(k)⁻¹) • *Lebesgue measure*, (y ↦ V(((X, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k)))))) = *pushforward*(*row inner-product map*(*polar frame*(u, X)), ν).
  - Let X be a function from {0, …, k − 1} to U. Let y be an element of *label vector*(k). Suppose that 1 < ‖y‖. Then V(((X, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k)))) = 0.
  - (∫⁻ function X from {0, …, k − 1} to U, (∫⁻ element y of *label vector*(k), V(((X, y) : (({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k))))<sup>k</sup> ∂*uniform unit-ball law*(k)) ∂(the product of copies of *standard Gaussian measure*(U) indexed by {0, …, k − 1})) ≤ *extended positive part*(*exp*(C_D · (d : ℝ) · (k : ℝ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L534) · `OAI.ProjectionMoments.NormalizedUnitBallMoment`

## *positive cap domination*

By definition, *positive cap domination* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d ≥ 32. Let k = ⌊d / 16⌋. Let α = ((d : ℝ) − 1) / 2. Let c ∈ ℝ<sup>d</sup>. Suppose that ‖c‖ = 1. Let r ∈ ℝ. Suppose that 0 < r. Suppose that r ≤ 2. Let N ∈ ℕ. Let K be a function from {0, …, N − 1} and ({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k) to [0, ∞]. Suppose that K(j) is *measurable* for every j ∈ {0, …, N − 1}. Suppose that (the sum of K(j, z) over all j ∈ {0, …, N − 1}) ≤ 1 for every pair z in ({0, …, k − 1} → ℝ<sup>d</sup>) × *label vector*(k). All of the following hold:
  - (the sum of *cap reference mass*(K(j), c, r) over all j ∈ {0, …, N − 1}) ≤ 1.
  - Let j ∈ {0, …, N − 1}. There are an element D of *cap dictionary*(c, r, α) and a function a from *cap index set*(D) to ℝ with the following property. Let U = *unconditional summation*(*cap index set*(D)). All of the following hold:
    - 0 ≤ a(i) for every element i of *cap index set*(D).
    - (i ↦ a(i) · (r / *cap radius*(D, i))<sup>α</sup>) is *summable* along U.
    - *infinite sum*((i ↦ a(i) · (r / *cap radius*(D, i))<sup>α</sup>), U) ≤ *exp*(C · (d : ℝ)) · (the *real number value* of *cap reference mass*(K(j), c, r))<sup>1 − 1 / (k : ℝ)</sup>.
    - *measure with density*(*normalized cap measure*(c, r), *Gaussian-averaged kernel value*(K(j))) ≤ *sum of measures*((i ↦ *extended positive part*(a(i)) • *normalized cap measure*(*cap center*(D, i), *cap radius*(D, i)))).
    - *sum of measures*((i ↦ *extended positive part*(a(i)) • *normalized cap measure*(*cap center*(D, i), *cap radius*(D, i))))(the universal set) < ⊤.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L576) · `OAI.ProjectionMoments.PositiveCapDomination`

## *random-tape realization of kernel learners*

By definition, *random-tape realization of kernel learners* holds if and only if the following holds.

Let d, M and T be natural numbers.

Suppose that 3 ≤ d.

Let K be an element of *finite kernel learner*(d, M, T).

Suppose that K *has almost everywhere measurable transitions*.

Then there are an element ρ of *measure*(*random tape*(M, T)) and an element L of *learner*(d, M, T, *random tape*(M, T)) with the following properties:
- ρ is *a probability measure*.
- L *has measurable rules*.
- L is *admissible* for the seed law ρ.
- *uniform-prior success probability*(L, ρ, ε) = *kernel-learner uniform-prior success probability*(K, ε) for every ε ∈ ℝ.
- Let ε ∈ ℝ. Let t ∈ ℕ. Then *uniform-prior probability of stopping with success at step*(L, ρ, ε, t) = *kernel-learner probability of stopping with success at step*(K, ε, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L688) · `OAI.ProjectionMoments.KernelModelBridge`

## *Riesz streaming bound*

By definition, *Riesz streaming bound* holds if and only if the following holds.

There is C₀ ∈ ℝ with the following properties:
- 1 ≤ C₀.
- Let d, M and T be natural numbers. Suppose that 16 ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M, T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Let q = ⌊d / 8⌋. Let W = ((T : ℝ) + 2) · 2<sup>M</sup>. Then *seed-averaged success probability*(K, ρ, ε) ≤ *extended positive part*(C₀<sup>d</sup> · ε<sup>(d : ℝ) / 2 − 1</sup> · (1 + C₀<sup>d</sup> · (1 + *natural logarithm*(1 / ε)) · W<sup>1 / (q : ℝ)</sup>)<sup>⌊(T + q − 1)₊ / q⌋</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L633) · `OAI.ProjectionMoments.RieszStreamingCost`

## *subquadratic memory bound for kernel learners*

By definition, *subquadratic memory bound for kernel learners* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on c and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ξ be a type that is a *measurable space*. Let ρ be an element of *measure*(Ξ). Suppose that ρ is *a probability measure*. Let K be a function from Ξ to *finite kernel learner*(d, M(d), T). Suppose that for almost every element ξ of Ξ under ρ, K(ξ) *has almost everywhere measurable transitions*. Suppose that 2 / 3 ≤ *seed-averaged success probability*(K, ρ, ε) or (the success of K under the seed law ρ at angle ε is *jointly almost everywhere measurable* and (2 / 3 ≤ *seed-averaged success probability for a signal*(K, ρ, ε, s) for every member s of *unit sphere*(d))). Then in ℝ, c · d · *natural logarithm*(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L300) · `OAI.NoiselessRegression.FiniteKernelLearner.SubquadraticMemoryWithPointwise`

## *finite kernel learner*

Let d, M and T be natural numbers. Let initial be an element of *measure*(the type (Bool × *memory state*(M))).

Suppose that initial is *a probability measure*.

Let transition be a sequence of functions from *memory state*(M) and *vector*(d) × ℝ to *measure*(the type (Bool × *memory state*(M))).

Suppose that for every t ∈ ℕ, for every element j of *memory state*(M), transition(t, j, obs) is *a probability measure* for every pair obs in *vector*(d) × ℝ.

Let output be a sequence of functions from *memory state*(M) to *measure*(the type ↥*unit sphere*(d)).

Suppose that for every t ∈ ℕ, output(t, j) is *a probability measure* for every element j of *memory state*(M).

Together, these make the element of *finite kernel learner*(d, M, T) whose *initial law* is initial, whose *transition law* is transition and whose *output law* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L153) · `OAI.NoiselessRegression.FiniteKernelLearner`

## *has almost everywhere measurable transitions*

*Setting A.*

By definition, K *has almost everywhere measurable transitions* if and only if the following holds.

Let t ∈ ℕ. Let j be an element of *memory state*(M). Let a be a pair in Bool × *memory state*(M).

Then (obs ↦ *transition law*(K, t, j, obs)({a})) is *almost everywhere measurable* with respect to *observation reference measure*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L165) · `OAI.NoiselessRegression.FiniteKernelLearner.CompletedRules`

## *jointly almost everywhere measurable*

*Setting B.*

By definition, the success of K under the seed law ρ at angle ε is *jointly almost everywhere measurable* if and only if (z ↦ *conditional success probability*(K((the first component of (the second component of z))), ε, (the first component of z), (the second component of (the second component of z)))) is *almost everywhere measurable* with respect to *uniform sphere law*(d) ⊗ (ρ ⊗ *Gaussian sample law*(d, T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L295) · `OAI.NoiselessRegression.FiniteKernelLearner.JointSuccessMeasurable`

## *random tape*

Let M and T be natural numbers.

By definition, elements of *random tape*(M, T) are tuples in (Bool × *memory state*(M)) × ({0, …, T − 1} → *unit interval*) × *unit interval*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L191) · `OAI.NoiselessRegression.FiniteKernelLearner.Tape`

## *seed-averaged probability of stopping with success at step*

*Setting B.* Let t ∈ ℕ.

By definition, *seed-averaged probability of stopping with success at step*(K, ρ, ε, t) = (∫⁻ element ξ of Ξ, *kernel-learner probability of stopping with success at step*(K(ξ), ε, t) ∂ρ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L266) · `OAI.NoiselessRegression.FiniteKernelLearner.seededFixedSuccess`

## *seed-averaged success probability for a signal*

*Setting B.* Let s be a member of *unit sphere*(d).

By definition, *seed-averaged success probability for a signal*(K, ρ, ε, s) = *integral of a nonnegative function*(ρ ⊗ *Gaussian sample law*(d, T), ((z₁, z₂) ↦ *conditional success probability*(K(z₁), ε, s, z₂))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L291) · `OAI.NoiselessRegression.FiniteKernelLearner.seededPointwiseSuccess`

## *seed-averaged success probability*

*Setting B.*

By definition, *seed-averaged success probability*(K, ρ, ε) = (∫⁻ element ξ of Ξ, *kernel-learner uniform-prior success probability*(K(ξ), ε) ∂ρ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L262) · `OAI.NoiselessRegression.FiniteKernelLearner.seededSuccess`

## *kernel-learner probability of stopping with success at step*

*Setting A.* Let ε ∈ ℝ. Let t ∈ ℕ.

By definition, *kernel-learner probability of stopping with success at step*(K, ε, t) = *integral of a nonnegative function*(*uniform sphere law*(d) ⊗ *Gaussian sample law*(d, T), (z ↦ *joint run law*(K, (i ↦ (*second projection*(z, i), *inner product*(ℝ, ↑(the first component of z), *second projection*(z, i)))))((the set of elements r of *run result*(d, M) such that (the first component of (the first component of r)) = t and *angular error*((the first component of z), (the second component of r)) ≤ ε)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L233) · `OAI.NoiselessRegression.FiniteKernelLearner.uniformFixedSuccess`

## *kernel-learner uniform-prior success probability*

*Setting A.* Let ε ∈ ℝ.

By definition, *kernel-learner uniform-prior success probability*(K, ε) = *integral of a nonnegative function*(*uniform sphere law*(d) ⊗ *Gaussian sample law*(d, T), (z ↦ *joint run law*(K, (i ↦ (*second projection*(z, i), *inner product*(ℝ, ↑(the first component of z), *second projection*(z, i)))))((the set of elements r of *run result*(d, M) such that *angular error*((the first component of z), (the second component of r)) ≤ ε)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L228) · `OAI.NoiselessRegression.FiniteKernelLearner.uniformSuccess`

## *learner*

Let d, M and T be natural numbers. Let Ω be a type. Let initialChoice be a function from Ω to Bool × *memory state*(M). Let transition be a sequence of functions from Ω, *memory state*(M) and *vector*(d) × ℝ to Bool × *memory state*(M). Let output be a sequence of functions from Ω and *memory state*(M) to ↥*unit sphere*(d).

Together, these make the element of *learner*(d, M, T, Ω) whose *initial choice* is initialChoice, whose *transition map* is transition and whose *output map* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L35) · `OAI.NoiselessRegression.Learner`

## *admissible*

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *learner*(d, M, T, Ω). Let ρ be an element of *measure*(Ω). Let U = ρ ⊗ *Gaussian sample law*(d, T).

By definition, L is *admissible* for the seed law ρ if and only if the following holds.

All of the following hold:
- *initial choice*(L) is *almost everywhere measurable* with respect to ρ.
- Let t ∈ ℕ. Let a be an element of *memory state*(M). Then ((z₁, z₂) ↦ *transition map*(L, t, z₁, a, z₂)) is *almost everywhere measurable* with respect to ρ ⊗ *observation reference measure*(d).
- Let t ∈ ℕ. Let a be an element of *memory state*(M). Then (ω ↦ *output map*(L, t, ω, a)) is *almost everywhere measurable* with respect to ρ.
- (z ↦ *estimate*(L, s, (the first component of z), (the second component of z))) is *almost everywhere measurable* with respect to U for every member s of *unit sphere*(d).
- (z ↦ *estimate*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) is *almost everywhere measurable* with respect to *uniform sphere law*(d) ⊗ U.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L73) · `OAI.NoiselessRegression.Learner.Admissible`

## *has measurable rules*

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *learner*(d, M, T, Ω).

By definition, L *has measurable rules* if and only if the following holds.

All of the following hold:
- *initial choice*(L) is *measurable*.
- Let t ∈ ℕ. Let j be an element of *memory state*(M). Then ((z₁, z₂) ↦ *transition map*(L, t, z₁, j, z₂)) is *measurable*.
- Let t ∈ ℕ. Let j be an element of *memory state*(M). Then (ω ↦ *output map*(L, t, ω, j)) is *measurable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L142) · `OAI.NoiselessRegression.Learner.MeasurableRules`

## *uniform-prior probability of stopping with success at step*

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *learner*(d, M, T, Ω). Let ρ be an element of *measure*(Ω). Let ε ∈ ℝ. Let t ∈ ℕ.

By definition, *uniform-prior probability of stopping with success at step*(L, ρ, ε, t) = (*uniform sphere law*(d) ⊗ (ρ ⊗ *Gaussian sample law*(d, T)))((the set of pairs z in ↥*unit sphere*(d) × (Ω × *sample sequence*(d, T)) such that (the first component of *terminal status*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) = t and *angular error*((the first component of z), *estimate*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L251) · `OAI.NoiselessRegression.Learner.uniformFixedSuccess`

## *uniform-prior success probability*

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *learner*(d, M, T, Ω). Let ρ be an element of *measure*(Ω). Let ε ∈ ℝ.

By definition, *uniform-prior success probability*(L, ρ, ε) = (*uniform sphere law*(d) ⊗ (ρ ⊗ *Gaussian sample law*(d, T)))((the set of pairs z in ↥*unit sphere*(d) × (Ω × *sample sequence*(d, T)) such that *angular error*((the first component of z), *estimate*(L, (the first component of z), (the first component of (the second component of z)), (the second component of (the second component of z)))) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L88) · `OAI.NoiselessRegression.Learner.uniformSuccess`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L19) · `OAI.NoiselessRegression.UnitSphere`

## *ambient uniform sphere law*

*Setting C.*

By definition, *ambient uniform sphere law*(E) = *pushforward*(*underlying element*, *normalized surface measure*(E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L117) · `OAI.NoiselessRegression.ambientSphereLaw`

## *ball mass bound*

Let E be a type that is a *normed additive commutative group*. Assume that E is a *measurable space*. Let ν be an element of *measure*(E). Let K and a be real numbers.

By definition, ν satisfies the *ball mass bound* with constant K and exponent a if and only if the following holds.

Let b be an element of E. Let t ∈ ℝ.

Suppose that 0 < t.

Then ν(*closed ball*(b, t)) ≤ *extended positive part*(K · t<sup>a</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L345) · `OAI.ProjectionMoments.AllBallMass`

## *cap dictionary*

Let E be a type that is a *normed additive commutative group*. Let c be an element of E. Let r and α be real numbers. Let I be a type.

Suppose that I is *countable*.

Let center be a function from I to E. Let radius be a function from I to ℝ.

Suppose that ‖center(i)‖ = 1 for every element i of I. Suppose that 0 < radius(i) for every element i of I. Suppose that radius(i) ≤ r for every element i of I.

Let parent be an element of I.

Suppose that center(parent) = c. Suppose that radius(parent) = r. Suppose that (the set of elements i of I such that (r / radius(i))<sup>α</sup> ≤ R) is *finite* for every R ∈ ℝ. Suppose that for every element s of E, if ‖s‖ = 1, then for every t ∈ ℝ with 0 < t and t ≤ 1 / 4, there is an element i of I such that 4 · r · t ≤ radius(i) < 8 · r · t and *distance*(s, center(i)) ≤ radius(i) / 2.

Together, these make the element of *cap dictionary*(c, r, α) whose *cap index set* is I, whose *cap center* is center, whose *cap radius* is radius and whose *parent cap* is parent.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L465) · `OAI.ProjectionMoments.CapDictionary`

## *cap index set*

*cap index set* is a field of *cap dictionary*: the entry of *cap dictionary* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L466) · `OAI.ProjectionMoments.CapDictionary.I` · field of `OAI.ProjectionMoments.CapDictionary`

## *cap center*

*cap center* is a field of *cap dictionary*: the entry of *cap dictionary* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L468) · `OAI.ProjectionMoments.CapDictionary.center` · field of `OAI.ProjectionMoments.CapDictionary`

## *cap radius*

*cap radius* is a field of *cap dictionary*: the entry of *cap dictionary* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L469) · `OAI.ProjectionMoments.CapDictionary.radius` · field of `OAI.ProjectionMoments.CapDictionary`

## *label vector*

Let m ∈ ℕ.

By definition, elements of *label vector*(m) are vectors in ℝ<sup>m</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L328) · `OAI.ProjectionMoments.Label`

## *Gaussian-averaged kernel value*

Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space*. Let k ∈ ℕ. Let K be a function from ({0, …, k − 1} → E) × *label vector*(k) to [0, ∞]. Let s be an element of E.

By definition, *Gaussian-averaged kernel value*(K, s) = (∫⁻ function X from {0, …, k − 1} to E, K((X, *row inner-product map*(X)(s))) ∂(the product of copies of *standard Gaussian measure*(E) indexed by {0, …, k − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L494) · `OAI.ProjectionMoments.capKernelValue`

## *normalized cap measure*

*Setting C.* Let U = *ambient uniform sphere law*(E). Let c be an element of E. Let r ∈ ℝ.

By definition, *normalized cap measure*(c, r) = (U(*closed ball*(c, r))⁻¹) • *restriction*(U, *closed ball*(c, r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L461) · `OAI.ProjectionMoments.capMeasure`

## *cap reference mass*

Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space*. Let k ∈ ℕ. Let K be a function from ({0, …, k − 1} → E) × *label vector*(k) to [0, ∞]. Let c be an element of E. Let r ∈ ℝ.

By definition, *cap reference mass*(K, c, r) = (∫⁻ function X from {0, …, k − 1} to E, (∫⁻ element z of *label vector*(k), K((X, *cap reference label*(c, r, X, z))) ∂*uniform unit-ball law*(k)) ∂(the product of copies of *standard Gaussian measure*(E) indexed by {0, …, k − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L500) · `OAI.ProjectionMoments.capReference`

## *coordinate density*

*Setting D.* Let m ∈ ℕ. Let z be a pair in ({0, …, m − 1} → E) × ({0, …, m − 1} → ℝ).

By definition, *coordinate density*(ν, m, z) = *lower density*(ν, m, ((the first component of z), *Lp vector*(2, (the second component of z)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L398) · `OAI.ProjectionMoments.coordinateDensity`

## *coordinate projection map*

Let E be a real inner product space. Let m ∈ ℕ. Let A be a function from {0, …, m − 1} to E.

By definition, *coordinate projection map*(A) = *linear composition*(*linear map of the equivalence*(*linear coordinate equivalence*(2, ℝ, the type ({0, …, m − 1} → ℝ))), *underlying linear map*(*row inner-product map*(A))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L395) · `OAI.ProjectionMoments.coordinateMap`

## *fractional block weight*

Let E be a type in universe u_1. Assume that E is a *normed additive commutative group*. Assume that *inner product space*(ℝ, E). Assume that *finite-dimensional*(ℝ, E). Assume that E is a *measurable space*. Let J be a type in universe u_2. Assume that J is *finitely enumerated*. Let k ∈ ℕ. Let Q be a function from J and ({0, …, k − 1} → E) × *label vector*(k) to [0, ∞]. Let f be a function from J and E to [0, ∞]. Let s be an element of E.

By definition, *fractional block weight*(Q, f, s) = (∫⁻ function X from {0, …, k − 1} to E, (the sum of (Q(j, (X, *row inner-product map*(X)(s))) · f(j, s)) over all elements j of J) ∂(the product of copies of *standard Gaussian measure*(E) indexed by {0, …, k − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L508) · `OAI.ProjectionMoments.fractionalBlock`

## *random frame law*

Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space*. Let m ∈ ℕ. Let u be a function from {0, …, m − 1} to E.

By definition, *random frame law*(u) = *pushforward*((O ↦ *rotated rows*(O, u)), *Haar law on the orthogonal group*(E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L401) · `OAI.ProjectionMoments.frameLaw`

## *lower density*

*Setting D.* Let m ∈ ℕ. Let z be a pair in ({0, …, m − 1} → E) × *label vector*(m).

By definition, *lower density*(ν, m, z) = *limit inferior*((n ∈ ℕ ↦ *ball average*(ν, m, (n + 1)⁻¹, z)), *filter at infinity*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L342) · `OAI.ProjectionMoments.lowerDensity`

## *normalized density*

*Setting D.* Let k ∈ ℕ. Let u be a function from {0, …, k − 1} to E. Let z be a pair in ({0, …, k − 1} → E) × *label vector*(k).

By definition, *normalized density*(ν, k, u, z) = *unit ball volume*(k) · *lower density*(ν, k, (*polar frame*(u, (the first component of z)), (the second component of z))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L439) · `OAI.ProjectionMoments.normalizedDensity`

## *polar frame*

Let E be a real inner product space. Let k ∈ ℕ. Let u and X be functions from {0, …, k − 1} to E.

By definition, *polar frame*(u, X) = (*polar orthonormalization*(X) if X is *linearly independent* over (the type ℝ), and u otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L426) · `OAI.ProjectionMoments.polarRows`

## *supremum of the Riesz potential*

*Setting C.* Let α ∈ ℝ. Let h_2 be a function from E to [0, ∞].

By definition, *supremum of the Riesz potential*(α, h_2) = (the supremum of (∫⁻ element s of E, h_2(s) · *Riesz kernel*(α, z, s) ∂*ambient uniform sphere law*(E)) over all element z of E).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L410) · `OAI.ProjectionMoments.rieszPotential`

## *row inner-product map*

Let E be a real inner product space. Let m ∈ ℕ. Let A be a function from {0, …, m − 1} to E.

By definition, *row inner-product map*(A) = *continuous composition*(*underlying continuous linear map*(*inverse equivalence*(*continuous coordinate equivalence*(2, ℝ, (the constant function (the type ℝ))))), *componentwise continuous linear map*((j ↦ *inner product map*(ℝ)(A(j))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L334) · `OAI.ProjectionMoments.rowMap`

## *weighted sphere restriction*

*Setting C.* Let h_2 be a function from E to [0, ∞]. Let H ⊆ E.

By definition, *weighted sphere restriction*(h_2, H) = *restriction*(*measure with density*(*ambient uniform sphere law*(E), h_2), H).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L447) · `OAI.ProjectionMoments.sphereWeightedRestriction`

## *uniform unit-ball law*

Let k ∈ ℕ.

By definition, *uniform unit-ball law*(k) = (*unit ball volume*(k)⁻¹) • *restriction*(*Lebesgue measure*, *closed ball*(0, 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L436) · `OAI.ProjectionMoments.unitBallLaw`

## *unit ball volume*

Let k ∈ ℕ.

By definition, *unit ball volume*(k) = *Lebesgue measure*(*label vector*(k))(*closed ball*(0, 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L434) · `OAI.ProjectionMoments.unitBallVolume`

## *run result*

Let d and M be natural numbers.

By definition, elements of *run result*(d, M) are pairs in (ℕ × *memory state*(M)) × ↥*unit sphere*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L216) · `OAI.NoiselessRegression.FiniteKernelLearner.Result`

## *conditional success probability*

*Setting A.* Let ε ∈ ℝ. Let s be a member of *unit sphere*(d). Let x be an element of *sample sequence*(d, T).

By definition, *conditional success probability*(K, ε, s, x) = *joint run law*(K, (i ↦ ((x(i), *inner product*(ℝ, (s : *vector*(d)), x(i))) : (*vector*(d) × ℝ))))((the set of elements r of *run result*(d, M) such that *angular error*(s, (the second component of r)) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L287) · `OAI.NoiselessRegression.FiniteKernelLearner.conditionalSuccess`

## *initial law*

*initial law* is a field of *finite kernel learner*: the entry of *finite kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L154) · `OAI.NoiselessRegression.FiniteKernelLearner.initial` · field of `OAI.NoiselessRegression.FiniteKernelLearner`

## *joint run law*

*Setting A.* Let obs be a function from {0, …, T − 1} to *vector*(d) × ℝ.

By definition, *joint run law*(K, obs) = *mixture of measures*(*initial law*(K), (a ↦ *mixture of measures*(*kernel run law*(*tagged transition kernel*(K), T, *tagged start*(T, a), obs), *terminal joint output law*(K)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L225) · `OAI.NoiselessRegression.FiniteKernelLearner.jointExperimentLaw`

## *finite kernel learner mk*

*finite kernel learner mk* is the constructor of *finite kernel learner*: the entry of *finite kernel learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L153) · `OAI.NoiselessRegression.FiniteKernelLearner.mk` · constructor of `OAI.NoiselessRegression.FiniteKernelLearner`

## *output law*

*output law* is a field of *finite kernel learner*: the entry of *finite kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L158) · `OAI.NoiselessRegression.FiniteKernelLearner.output` · field of `OAI.NoiselessRegression.FiniteKernelLearner`

## *transition law*

*transition law* is a field of *finite kernel learner*: the entry of *finite kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L156) · `OAI.NoiselessRegression.FiniteKernelLearner.transition` · field of `OAI.NoiselessRegression.FiniteKernelLearner`

## *angular error*

Let d ∈ ℕ. Let s and ŝ be members of *unit sphere*(d).

By definition, *angular error*(s, ŝ) = *arccos*(*inner product*(ℝ, (ŝ : *vector*(d)), (s : *vector*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L85) · `OAI.NoiselessRegression.Learner.angularError`

## *estimate*

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let s be a member of *unit sphere*(d). Let ω be an element of Ω. Let x be an element of *sample sequence*(d, T). Let a = *terminal status*(L, s, ω, x).

Then *estimate*(L, s, ω, x) = *output map*(L, (the first component of a), ω, (the second component of a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L68) · `OAI.NoiselessRegression.Learner.estimate`

## *initial choice*

*initial choice* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L36) · `OAI.NoiselessRegression.Learner.initialChoice` · field of `OAI.NoiselessRegression.Learner`

## *learner mk*

*learner mk* is the constructor of *learner*: the entry of *learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L35) · `OAI.NoiselessRegression.Learner.mk` · constructor of `OAI.NoiselessRegression.Learner`

## *output map*

*output map* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L38) · `OAI.NoiselessRegression.Learner.output` · field of `OAI.NoiselessRegression.Learner`

## *terminal status*

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let s be a member of *unit sphere*(d). Let ω be an element of Ω. Let x be an element of *sample sequence*(d, T).

Then *terminal status*(L, s, ω, x) = ((T, state) if *run*(L, s, ω, x, T) = *left injection*(state), and done if *run*(L, s, ω, x, T) = *right injection*(done)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L62) · `OAI.NoiselessRegression.Learner.terminal`

## *transition map*

*transition map* is a field of *learner*: the entry of *learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L37) · `OAI.NoiselessRegression.Learner.transition` · field of `OAI.NoiselessRegression.Learner`

## *sample sequence*

Let d and T be natural numbers.

By definition, elements of *sample sequence*(d, T) are functions from {0, …, T − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L23) · `OAI.NoiselessRegression.Samples`

## *memory state*

Let M ∈ ℕ.

By definition, elements of *memory state*(M) are elements of {0, …, (2<sup>M</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L21) · `OAI.NoiselessRegression.State`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L17) · `OAI.NoiselessRegression.Vector`

## *observation reference measure*

Let d ∈ ℕ.

By definition, *observation reference measure*(d) = *standard Gaussian measure*(*vector*(d)) ⊗ *Lebesgue measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L32) · `OAI.NoiselessRegression.observationReference`

## *Gaussian sample law*

Let d and T be natural numbers.

By definition, *Gaussian sample law*(d, T) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, T − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L29) · `OAI.NoiselessRegression.sampleLaw`

## *normalized surface measure*

*Setting C.* Let σ = *surface measure*(*Lebesgue measure*).

Then *normalized surface measure*(E) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L106) · `OAI.NoiselessRegression.sphereLaw`

## *uniform sphere law*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *uniform sphere law*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L25) · `OAI.NoiselessRegression.uniformSphere`

## *cap dictionary mk*

*cap dictionary mk* is the constructor of *cap dictionary*: the entry of *cap dictionary* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L465) · `OAI.ProjectionMoments.CapDictionary.mk` · constructor of `OAI.ProjectionMoments.CapDictionary`

## *parent cap*

*parent cap* is a field of *cap dictionary*: the entry of *cap dictionary* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L473) · `OAI.ProjectionMoments.CapDictionary.parent` · field of `OAI.ProjectionMoments.CapDictionary`

## *ball average*

*Setting D.* Let m ∈ ℕ. Let η ∈ ℝ. Let z be a pair in ({0, …, m − 1} → E) × *label vector*(m).

By definition, *ball average*(ν, m, η, z) = *residual smoothing*(ν, m, *normalized ball indicator*(m, η), ((the first component of z), *coordinates of*((the second component of z)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L338) · `OAI.ProjectionMoments.ballAverage`

## *cap reference label*

Let E be a real inner product space. Let k ∈ ℕ. Let c be an element of E. Let r ∈ ℝ. Let X be a function from {0, …, k − 1} to E. Let z be an element of *label vector*(k).

By definition, *cap reference label*(c, r, X, z) = *row inner-product map*(X)(c) + (r • *radial label*(X, z)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L497) · `OAI.ProjectionMoments.capReferenceLabel`

## *Riesz kernel*

Let E be a type that is a *normed additive commutative group*. Let α ∈ ℝ. Let z and s be elements of E.

By definition, *Riesz kernel*(α, z, s) = *extended positive part*(‖s − z‖)<sup>−α</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L408) · `OAI.ProjectionMoments.rieszKernel`

## *rotated rows*

Let E be a type in universe u_1. Assume that E is a *normed additive commutative group*. Assume that *inner product space*(ℝ, E). Assume that *finite-dimensional*(ℝ, E). Let ι be a type in universe u_2. Let O be a member of *orthogonal group*(E). Let v be a function from ι to E. Let i be an element of ι.

By definition, *rotated rows*(O, v, i) = ((O : *continuous linear map*(*identity ring homomorphism*(ℝ), E, E)))(v(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L384) · `OAI.ProjectionMoments.rotateRows`

## *Haar law on the orthogonal group*

Let E be a type in universe u_1. Assume that E is a *normed additive commutative group*. Assume that *inner product space*(ℝ, E). Assume that *finite-dimensional*(ℝ, E).

By definition, *Haar law on the orthogonal group*(E) = (*Haar measure*(the type ↥*orthogonal group*(E))(the universal set)⁻¹) • *Haar measure*(the type ↥*orthogonal group*(E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L377) · `OAI.ProjectionMoments.rotationLaw`

## *tagged transition kernel*

*Setting A.* Let t ∈ ℕ. Let p be a pair in *vector*(d) × ℝ.

All of the following hold:
- *tagged transition kernel*(K, t, *right injection*(a), p) = *Dirac measure*(*right injection*(a)) for every pair a in {0, …, T} × *memory state*(M).
- *tagged transition kernel*(K, t, *left injection*(j), p) = (*pushforward*(*tagged destination*(T, t), *transition law*(K, t, j, p)) if t ≤ T, and *Dirac measure*(*left injection*(j)) otherwise) for every element j of *memory state*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L196) · `OAI.NoiselessRegression.FiniteKernelLearner.taggedKernel`

## *terminal joint output law*

*Setting A.* Let j be an element of *tagged state*(M, T).

By definition, *terminal joint output law*(K, j) = *pushforward*((y ↦ (*stopping record*(j), y)), *terminal output law*(K, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L222) · `OAI.NoiselessRegression.FiniteKernelLearner.terminalJointOutput`

## *run*

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let s be a member of *unit sphere*(d). Let ω be an element of Ω. Let x be an element of *sample sequence*(d, T).

All of the following hold:
- *run*(L, s, ω, x, 0) = *starting status*(L, ω).
- *run*(L, s, ω, x, n + 1) = (*right injection*(done) if *run*(L, s, ω, x, n) = *right injection*(done), and ((*right injection*((n + 1, (the second component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s)))))) if (the first component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s)))) = *true*, and *left injection*((the second component of *transition map*(L, n + 1, ω, state, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s))))) otherwise) if n < T, and *left injection*(state) otherwise) if *run*(L, s, ω, x, n) = *left injection*(state)) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L49) · `OAI.NoiselessRegression.Learner.run`

## *tagged start*

Let M and T be natural numbers. Let a be a pair in Bool × *memory state*(M).

By definition, *tagged start*(T, a) = (*right injection*((⟨0⟩, (the second component of a))) if (the first component of a) = *true*, and *left injection*((the second component of a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L131) · `OAI.NoiselessRegression.Learner.taggedStart`

## *kernel run law*

Let J and O be types in universes u_1 and u_2, respectively. Assume that J is a *measurable space*. Let P be a sequence of functions from J and O to *measure*(J). Let j be an element of J.

All of the following hold:
- *kernel run law*(P, 0, j, x_3) = *Dirac measure*(j) for every function x_3 from {0, …, 0 − 1} to O.
- Let n ∈ ℕ. Let obs be a function from {0, …, n} to O. Then *kernel run law*(P, n + 1, j, obs) = *mixture of measures*(*kernel run law*(P, n, j, *tuple without its last entry*(obs)), (a ↦ P(n + 1, a, obs(*last index*(n))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L177) · `OAI.NoiselessRegression.kernelRun`

## *orthogonal group*

Let E be a finite-dimensional real inner product space.

By definition, *orthogonal group*(E) = *unitary group*(*continuous linear map*(*identity ring homomorphism*(ℝ), E, E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L359) · `OAI.ProjectionMoments.Rotation`

## *normalized ball indicator*

Let m ∈ ℕ. Let η ∈ ℝ. Let y be a function from {0, …, m − 1} to ℝ.

By definition, *normalized ball indicator*(m, η, y) = *indicator*(*closed ball*(0, η), (the constant function (*Lebesgue measure*(*label vector*(m))(*closed ball*(0, η))⁻¹)), *Lp vector*(2, y)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L330) · `OAI.ProjectionMoments.ballKernel`

## *mixed rows*

Let E be a real inner product space. Let k ∈ ℕ. Let M be an element of *matrix*({0, …, k − 1}, {0, …, k − 1}, ℝ). Let X be a function from {0, …, k − 1} to E. Let i ∈ {0, …, k − 1}.

By definition, *mixed rows*(M, X, i) = (the sum of (M(i, j) • X(j)) over all j ∈ {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L417) · `OAI.ProjectionMoments.mixRows`

## *radial label*

Let E be a real inner product space. Let k ∈ ℕ. Let X be a function from {0, …, k − 1} to E. Let y be an element of *label vector*(k).

By definition, *radial label*(X, y) = *Lp vector*(2, *matrix-vector product*(*polar radial matrix*(X), *coordinates of*(y))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L491) · `OAI.ProjectionMoments.radialLabel`

## *residual smoothing*

*Setting D.* Let m ∈ ℕ. Let φ be a function from ({0, …, m − 1} → ℝ) to [0, ∞]. Let z be a pair in ({0, …, m − 1} → E) × ({0, …, m − 1} → ℝ).

By definition, *residual smoothing*(ν, m, φ, z) = (∫⁻ element t of E, φ((j ↦ *second projection*(z, j) − *inner product*(ℝ, t, *first projection*(z, j)))) ∂ν).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L324) · `OAI.ProjectionMoments.vectorSmoothing`

## *tagged destination*

Let M, T and t be natural numbers.

Suppose that t ≤ T.

Let a be a pair in Bool × *memory state*(M).

By definition, *tagged destination*(T, t, a) = (*right injection*((⟨t⟩, (the second component of a))) if (the first component of a) = *true*, and *left injection*((the second component of a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L193) · `OAI.NoiselessRegression.FiniteKernelLearner.destination`

## *terminal output law*

*Setting A.*

All of the following hold:
- *terminal output law*(K, *left injection*(j)) = *output law*(K, T, j) for every element j of *memory state*(M).
- Let t ∈ {0, …, T}. Let j be an element of *memory state*(M). Then *terminal output law*(K, *right injection*((t, j))) = *output law*(K, t, j).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L202) · `OAI.NoiselessRegression.FiniteKernelLearner.terminalOutput`

## *stopping record*

Let M and T be natural numbers.

All of the following hold:
- *stopping record*(*left injection*(the type ({0, …, T} × *memory state*(M)), j)) = ((T, j) : (ℕ × *memory state*(M))) for every element j of *memory state*(M).
- Let t ∈ {0, …, T}. Let j be an element of *memory state*(M). Then *stopping record*(*right injection*(*memory state*(M), ((t, j) : ({0, …, T} × *memory state*(M))))) = (((t : ℕ), j) : (ℕ × *memory state*(M))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L218) · `OAI.NoiselessRegression.FiniteKernelLearner.terminalTag`

## *tagged state*

Let M and T be natural numbers.

By definition, elements of *tagged state*(M, T) are elements of *memory state*(M) ⊕ ({0, …, T} × *memory state*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L127) · `OAI.NoiselessRegression.Learner.TaggedState`

## *starting status*

Let d, M and T be natural numbers. Let Ω be a type. Let L be an element of *learner*(d, M, T, Ω). Let ω be an element of Ω. Let a = *initial choice*(L, ω).

Then *starting status*(L, ω) = (*right injection*((0, (the second component of a))) if (the first component of a) = *true*, and *left injection*((the second component of a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L44) · `OAI.NoiselessRegression.Learner.start`

## Labels without a checked definition

- *polar orthonormalization* `OAI.ProjectionMoments.rawPolarRows`: no reading yet (ValueError: ⁻¹ on Matrix is not known to be exact arithmetic, which a reading does not write yet)
- *polar radial matrix* `OAI.ProjectionMoments.polarRadial`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)

## Labels

| Label | Lean constant |
|---|---|
| *Borel space* | `BorelSpace` |
| *Dirac measure* | `MeasureTheory.Measure.dirac` |
| *Euclidean space* | `EuclideanSpace` |
| *Gaussian sample law* | `OAI.NoiselessRegression.sampleLaw` |
| *Gaussian-averaged kernel value* | `OAI.ProjectionMoments.capKernelValue` |
| *Haar law on the orthogonal group* | `OAI.ProjectionMoments.rotationLaw` |
| *Haar measure* | `MeasureTheory.Measure.haar` |
| *Haar streaming bound* | `OAI.ProjectionMoments.HaarStreamingCost` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *Lp vector* | `WithLp.toLp` |
| *Riesz kernel* | `OAI.ProjectionMoments.rieszKernel` |
| *Riesz streaming bound* | `OAI.ProjectionMoments.RieszStreamingCost` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *absolutely continuous* | `MeasureTheory.Measure.AbsolutelyContinuous` |
| *admissible* | `OAI.NoiselessRegression.Learner.Admissible` |
| *all-radii block estimate* | `OAI.ProjectionMoments.AllRadiiBlockBound` |
| *all-radii sphere moment estimate* | `OAI.ProjectionMoments.AllRadiiSphereMoment` |
| *almost everywhere measurable* | `AEMeasurable` |
| *ambient uniform sphere law* | `OAI.NoiselessRegression.ambientSphereLaw` |
| *angular error* | `OAI.NoiselessRegression.Learner.angularError` |
| *arccos* | `Real.arccos` |
| *asymptotic cap bound at a fixed stopping time* | `OAI.ProjectionMoments.CapFixedStoppingAsymptotic` |
| *asymptotic cap bound summed over stopping times* | `OAI.ProjectionMoments.CapTotalStoppingAsymptotic` |
| *ball average* | `OAI.ProjectionMoments.ballAverage` |
| *ball mass bound* | `OAI.ProjectionMoments.AllBallMass` |
| *cap bound at a fixed stopping time* | `OAI.ProjectionMoments.CapFixedStoppingCost` |
| *cap bound summed over stopping times* | `OAI.ProjectionMoments.CapTotalStoppingCost` |
| *cap center* | `OAI.ProjectionMoments.CapDictionary.center` |
| *cap dictionary* | `OAI.ProjectionMoments.CapDictionary` |
| *cap dictionary mk* | `OAI.ProjectionMoments.CapDictionary.mk` |
| *cap index set* | `OAI.ProjectionMoments.CapDictionary.I` |
| *cap radius* | `OAI.ProjectionMoments.CapDictionary.radius` |
| *cap reference label* | `OAI.ProjectionMoments.capReferenceLabel` |
| *cap reference mass* | `OAI.ProjectionMoments.capReference` |
| *closed ball* | `Metric.closedBall` |
| *componentwise continuous linear map* | `ContinuousLinearMap.pi` |
| *conditional success probability* | `OAI.NoiselessRegression.FiniteKernelLearner.conditionalSuccess` |
| *continuous composition* | `ContinuousLinearMap.comp` |
| *continuous coordinate equivalence* | `PiLp.continuousLinearEquiv` |
| *continuous linear map* | `ContinuousLinearMap` |
| *coordinate density* | `OAI.ProjectionMoments.coordinateDensity` |
| *coordinate projection map* | `OAI.ProjectionMoments.coordinateMap` |
| *coordinates of* | `WithLp.ofLp` |
| *countable* | `Countable` |
| *distance* | `Dist.dist` |
| *estimate* | `OAI.NoiselessRegression.Learner.estimate` |
| *exp* | `Real.exp` |
| *extended positive part* | `ENNReal.ofReal` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Set.Finite` |
| *finite kernel learner* | `OAI.NoiselessRegression.FiniteKernelLearner` |
| *finite kernel learner mk* | `OAI.NoiselessRegression.FiniteKernelLearner.mk` |
| *finite-dimensional* | `FiniteDimensional` |
| *finitely enumerated* | `Fintype` |
| *first projection* | `Prod.fst` |
| *fixed-offset Riesz density estimate* | `OAI.ProjectionMoments.DeterministicOffsetDensity` |
| *fixed-quadratic memory bound for kernel learners* | `OAI.NoiselessRegression.FiniteKernelLearner.FixedQuadraticMemory` |
| *fractional block weight* | `OAI.ProjectionMoments.fractionalBlock` |
| *has almost everywhere measurable transitions* | `OAI.NoiselessRegression.FiniteKernelLearner.CompletedRules` |
| *has measurable rules* | `OAI.NoiselessRegression.Learner.MeasurableRules` |
| *identity ring homomorphism* | `RingHom.id` |
| *indicator* | `Set.indicator` |
| *infinite sum* | `tsum` |
| *initial choice* | `OAI.NoiselessRegression.Learner.initialChoice` |
| *initial law* | `OAI.NoiselessRegression.FiniteKernelLearner.initial` |
| *inner product* | `Inner.inner` |
| *inner product map* | `innerSL` |
| *inner product space* | `InnerProductSpace` |
| *integral of a nonnegative function* | `MeasureTheory.lintegral` |
| *integrated frame moment estimate* | `OAI.ProjectionMoments.IntegratedFrameMoment` |
| *inverse equivalence* | `ContinuousLinearEquiv.symm` |
| *is a finite measure* | `MeasureTheory.IsFiniteMeasure` |
| *is a measurable set* | `MeasurableSet` |
| *joint run law* | `OAI.NoiselessRegression.FiniteKernelLearner.jointExperimentLaw` |
| *jointly almost everywhere measurable* | `OAI.NoiselessRegression.FiniteKernelLearner.JointSuccessMeasurable` |
| *kernel run law* | `OAI.NoiselessRegression.kernelRun` |
| *kernel-learner probability of stopping with success at step* | `OAI.NoiselessRegression.FiniteKernelLearner.uniformFixedSuccess` |
| *kernel-learner uniform-prior success probability* | `OAI.NoiselessRegression.FiniteKernelLearner.uniformSuccess` |
| *label vector* | `OAI.ProjectionMoments.Label` |
| *last index* | `Fin.last` |
| *learner* | `OAI.NoiselessRegression.Learner` |
| *learner mk* | `OAI.NoiselessRegression.Learner.mk` |
| *left injection* | `Sum.inl` |
| *limit inferior* | `Filter.liminf` |
| *linear composition* | `LinearMap.comp` |
| *linear coordinate equivalence* | `WithLp.linearEquiv` |
| *linear map of the equivalence* | `LinearEquiv.toLinearMap` |
| *linearly independent* | `LinearIndependent` |
| *lower density* | `OAI.ProjectionMoments.lowerDensity` |
| *matrix* | `Matrix` |
| *matrix-vector product* | `Matrix.mulVec` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *memory state* | `OAI.NoiselessRegression.State` |
| *mixed rows* | `OAI.ProjectionMoments.mixRows` |
| *mixture of measures* | `MeasureTheory.Measure.bind` |
| *natural logarithm* | `Real.log` |
| *normalized ball indicator* | `OAI.ProjectionMoments.ballKernel` |
| *normalized cap measure* | `OAI.ProjectionMoments.capMeasure` |
| *normalized density* | `OAI.ProjectionMoments.normalizedDensity` |
| *normalized surface measure* | `OAI.NoiselessRegression.sphereLaw` |
| *normalized unit-ball moment estimate* | `OAI.ProjectionMoments.NormalizedUnitBallMoment` |
| *normed additive commutative group* | `NormedAddCommGroup` |
| *observation reference measure* | `OAI.NoiselessRegression.observationReference` |
| *orthogonal group* | `OAI.ProjectionMoments.Rotation` |
| *orthonormal* | `Orthonormal` |
| *output law* | `OAI.NoiselessRegression.FiniteKernelLearner.output` |
| *output map* | `OAI.NoiselessRegression.Learner.output` |
| *parent cap* | `OAI.ProjectionMoments.CapDictionary.parent` |
| *polar frame* | `OAI.ProjectionMoments.polarRows` |
| *polar orthonormalization* | `OAI.ProjectionMoments.rawPolarRows` |
| *polar radial matrix* | `OAI.ProjectionMoments.polarRadial` |
| *positive cap domination* | `OAI.ProjectionMoments.PositiveCapDomination` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *radial label* | `OAI.ProjectionMoments.radialLabel` |
| *random frame law* | `OAI.ProjectionMoments.frameLaw` |
| *random tape* | `OAI.NoiselessRegression.FiniteKernelLearner.Tape` |
| *random-tape realization of kernel learners* | `OAI.ProjectionMoments.KernelModelBridge` |
| *real number value* | `ENNReal.toReal` |
| *residual smoothing* | `OAI.ProjectionMoments.vectorSmoothing` |
| *restriction* | `MeasureTheory.Measure.restrict` |
| *right injection* | `Sum.inr` |
| *rotated rows* | `OAI.ProjectionMoments.rotateRows` |
| *row inner-product map* | `OAI.ProjectionMoments.rowMap` |
| *run* | `OAI.NoiselessRegression.Learner.run` |
| *run result* | `OAI.NoiselessRegression.FiniteKernelLearner.Result` |
| *sample sequence* | `OAI.NoiselessRegression.Samples` |
| *second projection* | `Prod.snd` |
| *seed-averaged probability of stopping with success at step* | `OAI.NoiselessRegression.FiniteKernelLearner.seededFixedSuccess` |
| *seed-averaged success probability* | `OAI.NoiselessRegression.FiniteKernelLearner.seededSuccess` |
| *seed-averaged success probability for a signal* | `OAI.NoiselessRegression.FiniteKernelLearner.seededPointwiseSuccess` |
| *sphere* | `Metric.sphere` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *starting status* | `OAI.NoiselessRegression.Learner.start` |
| *stopping record* | `OAI.NoiselessRegression.FiniteKernelLearner.terminalTag` |
| *subquadratic memory bound for kernel learners* | `OAI.NoiselessRegression.FiniteKernelLearner.SubquadraticMemoryWithPointwise` |
| *sum of measures* | `MeasureTheory.Measure.sum` |
| *summable* | `Summable` |
| *support* | `MeasureTheory.Measure.support` |
| *supremum of the Riesz potential* | `OAI.ProjectionMoments.rieszPotential` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *tagged destination* | `OAI.NoiselessRegression.FiniteKernelLearner.destination` |
| *tagged start* | `OAI.NoiselessRegression.Learner.taggedStart` |
| *tagged state* | `OAI.NoiselessRegression.Learner.TaggedState` |
| *tagged transition kernel* | `OAI.NoiselessRegression.FiniteKernelLearner.taggedKernel` |
| *terminal joint output law* | `OAI.NoiselessRegression.FiniteKernelLearner.terminalJointOutput` |
| *terminal output law* | `OAI.NoiselessRegression.FiniteKernelLearner.terminalOutput` |
| *terminal status* | `OAI.NoiselessRegression.Learner.terminal` |
| *transition law* | `OAI.NoiselessRegression.FiniteKernelLearner.transition` |
| *transition map* | `OAI.NoiselessRegression.Learner.transition` |
| *true* | `Bool.true` |
| *tuple without its last entry* | `Fin.init` |
| *unconditional summation* | `SummationFilter.unconditional` |
| *underlying continuous linear map* | `ContinuousLinearEquiv.toContinuousLinearMap` |
| *underlying element* | `Subtype.val` |
| *underlying linear map* | `ContinuousLinearMap.toLinearMap` |
| *uniform sphere law* | `OAI.NoiselessRegression.uniformSphere` |
| *uniform unit-ball law* | `OAI.ProjectionMoments.unitBallLaw` |
| *uniform-prior probability of stopping with success at step* | `OAI.NoiselessRegression.Learner.uniformFixedSuccess` |
| *uniform-prior success probability* | `OAI.NoiselessRegression.Learner.uniformSuccess` |
| *unit ball volume* | `OAI.ProjectionMoments.unitBallVolume` |
| *unit interval* | `unitInterval` |
| *unit sphere* | `OAI.NoiselessRegression.UnitSphere` |
| *unitary group* | `unitary` |
| *vector* | `OAI.NoiselessRegression.Vector` |
| *weighted sphere restriction* | `OAI.ProjectionMoments.sphereWeightedRestriction` |
