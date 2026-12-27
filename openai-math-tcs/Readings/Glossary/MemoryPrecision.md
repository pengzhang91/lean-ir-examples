# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the MemoryPrecision readings](../MemoryPrecision.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let K be a function from Ω to *finite-state policy*(d, M, T). Let ρ be an element of *measure*(Ω).

### Setting B

Let d ∈ ℕ. Let μ be an element of *measure*(*ambient space*(d)).

### Setting C

Let d, M and T be natural numbers. Let K be an element of *finite-state policy*(d, M, T).

### Setting D

Let d, M and T be natural numbers. Let X be a type. Let K be an element of *finite-state policy*(d, M, T). Let w be a sequence of functions from *memory state*(M) and X to [0, ∞].

## *admissible*

*Setting A.* Let π be an element of *measure*(the type ↥*unit sphere*(d)).

By definition, K is *admissible* for the seed law ρ and the prior π if and only if the following holds.

All of the following hold:
- For almost every element ω of Ω under ρ, K(ω) *has almost everywhere measurable transitions*.
- Let f be a function from ↥*unit sphere*(d) × ↥*unit sphere*(d) to [0, ∞]. Suppose that f is *measurable*. Suppose that f(x) ≤ 1 for every pair x in ↥*unit sphere*(d) × ↥*unit sphere*(d). Then *experiment value*(K, f) is *almost everywhere measurable* with respect to π ⊗ (ρ ⊗ *Gaussian row law*(d, T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L115) · `OAI.MemoryPrecision.Kernel.Policy.Admissible`

## *admissible for each prior*

*Setting A.*

By definition, K with the seed law ρ is *admissible for each prior* if and only if the following holds.

Let π be an element of *measure*(the type ↥*unit sphere*(d)).

Suppose that π is *a probability measure*.

Then K is *admissible* for the seed law ρ and the prior π.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L719) · `OAI.MemoryPrecision.Kernel.Policy.ModelAdmissible`

## *angle test*

Let d ∈ ℕ. Let ε ∈ ℝ. Let point be a pair in ↥*unit sphere*(d) × ↥*unit sphere*(d).

By definition, *angle test*(ε, point) = (1 if *arccos*(*inner product*(ℝ, (↑(the second component of point) : *vector*(d)), (↑(the first component of point) : *vector*(d)))) ≤ ε, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L97) · `OAI.MemoryPrecision.Kernel.Policy.angleTest`

## *cube block estimate*

By definition, *cube block estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d, k and N be natural numbers. Suppose that 16 ≤ d. Suppose that 1 ≤ k. Suppose that k ≤ ⌊⌊d / 2⌋ / 4⌋. Suppose that 1 ≤ N. Let L ∈ ℝ with 0 ≤ L. Let f be a function from {0, …, N − 1} and ↥*half-dimensional cube*(d) to [0, ∞]. Suppose that f(v) is *measurable* for every v ∈ {0, …, N − 1}. Suppose that for every v ∈ {0, …, N − 1}, f(v, u) ≤ 1 for every member u of *half-dimensional cube*(d). Suppose that f(v) satisfies the *cube ball mass bound* with constant L for every v ∈ {0, …, N − 1}. Let g be a function from {0, …, N − 1} and ({0, …, k − 1} → *ambient space*(d)) × ({0, …, k − 1} → ℝ) to [0, ∞]. Suppose that g(v) is *measurable* for every v ∈ {0, …, N − 1}. Suppose that (the sum of g(v, x) over all v ∈ {0, …, N − 1}) ≤ 1 for every pair x in ({0, …, k − 1} → *ambient space*(d)) × ({0, …, k − 1} → ℝ). Then *weighted block*(*cube embedding*(d), f, g) satisfies the *cube ball mass bound* with constant C<sup>⌊d / 2⌋</sup> · (N : ℝ)<sup>1 / (⌊⌊d / 2⌋ / 4⌋ : ℝ)</sup> · L.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L705) · `OAI.MemoryPrecision.CubeBlockStatement`

## *exact projection density estimate*

By definition, *exact projection density estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let exponent = *numeral*(2). Let d, m and p be natural numbers. Let Q = *row-label reference measure*(d, m).

Suppose that 1 ≤ d. Suppose that 1 ≤ m. Suppose that 2 ≤ p.

Let β, H and R be real numbers.

Suppose that m + p − two < β. Suppose that 0 < H. Suppose that 0 < R.

Let z be an element of *ambient space*(d). Let μ be an element of *measure*(*ambient space*(d)).

Suppose that μ *is a finite measure*. Suppose that *support*(μ) ≤ *closed ball*(z, R). Suppose that μ satisfies the *ball mass bound* with constant H and exponent β.

Then there is a function F from ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to ℝ with the following properties:
- F is *measurable*.
- 0 ≤ F(x) for every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ).
- *measure with density*(Q, (x ↦ *extended positive part*(F(x)))) = *exact projection law*(μ, m).
- For almost every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) under Q, if x ∉ *projected ellipsoid*(m, z, R), then F(x) = 0.
- *Lp norm*(F, p, Q) ≤ *extended positive part*(*projection density norm bound*(m, p, H, β, R)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L533) · `OAI.MemoryPrecision.FiniteDensityStatement`

## *experiment value*

Let d, M and T be natural numbers. Let Ω be a type. Let K be a function from Ω to *finite-state policy*(d, M, T). Let f be a function from ↥*unit sphere*(d) × ↥*unit sphere*(d) to [0, ∞]. Let z be a pair in ↥*unit sphere*(d) × (Ω × *row family*(d, T)).

By definition, *experiment value*(K, f, z) = *expected policy value*(K((the first component of (the second component of z))), *output test value*(K((the first component of (the second component of z))), f), (the first component of z), *observation records*((the first component of z), (the second component of (the second component of z)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L111) · `OAI.MemoryPrecision.Kernel.Policy.experiment`

## *finite-state policy*

Let d, M and T be natural numbers. Let initial be a function from *learner action*(M) to [0, ∞].

Suppose that (the sum of initial(a) over all elements a of *learner action*(M)) = 1.

Let transition be a sequence of functions from *memory state*(M), *vector*(d) × ℝ and *learner action*(M) to [0, ∞].

Suppose that for every t ∈ ℕ, for every element j of *memory state*(M), (the sum of transition(t, j, obs, a) over all elements a of *learner action*(M)) = 1 for every pair obs in *vector*(d) × ℝ.

Let output be a sequence of functions from *memory state*(M) to *measure*(the type ↥*unit sphere*(d)).

Suppose that for every t ∈ ℕ, output(t, j) is *a probability measure* for every element j of *memory state*(M).

Together, these make the element of *finite-state policy*(d, M, T) whose *initial law* is initial, whose *transition law* is transition and whose *output law* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L60) · `OAI.MemoryPrecision.Kernel.Policy`

## *Gaussian row law*

Let d and k be natural numbers. Let euclideanMeasurable = *Lp sigma-algebra*(*numeral*(2), the type ({0, …, d − 1} → ℝ)).

Then *Gaussian row law*(d, k) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L39) · `OAI.MemoryPrecision.Kernel.RowLaw`

## *inverse Gram moment estimate*

By definition, *inverse Gram moment estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let three = *numeral*(3). Let four = *numeral*(4). Let exponent = *numeral*(2).

All of the following hold:
- Let d, m and p be natural numbers. Suppose that 1 ≤ d. Suppose that 1 ≤ m. Suppose that 2 ≤ p. Let β, R and H be real numbers. Suppose that in ℝ, m + p − two < β. Suppose that 0 < R. Suppose that 0 < H. Let μ be an element of *measure*(*ambient space*(d)). Suppose that μ *is a finite measure*. Let z be an element of *ambient space*(d) with *support*(μ) ≤ *closed ball*(z, R). Suppose that μ satisfies the *ball mass bound* with constant H and exponent β. All of the following hold:
  - Let j ∈ ℕ with j ≤ (p − 2)₊. Let L be an element of *affine subspace*(ℝ, *ambient space*(d)). Suppose that (the type ↥L) is *nonempty*. Suppose that *dimension*(ℝ, the type ↥*direction*(L)) = j. All of the following hold:
    - Let t ∈ ℝ. Suppose that 0 < t. Suppose that t ≤ R. Then μ((the set of elements s of *ambient space*(d) such that *distance to a set*(s, *underlying set*(L)) ≤ t)) ≤ *extended positive part*(three<sup>j</sup> · two<sup>β</sup> · H · R<sup>j</sup> · t<sup>β − (j : ℝ)</sup>).
    - (∫⁻ element s of *ambient space*(d), *extended positive part*(*distance to a set*(s, *underlying set*(L)))<sup>−(m : ℝ)</sup> ∂μ) ≤ *extended positive part*(*affine moment constant*(β, m, j) · H · R<sup>β − (m : ℝ)</sup>).
  - For almost every pair v in *ambient space*(d) × ({0, …, (p − 1)₊ − 1} → *ambient space*(d)) under μ ⊗ (the product of copies of μ indexed by {0, …, (p − 1)₊ − 1}), (i ∈ {0, …, (p − 1)₊ − 1} ↦ *second projection*(v, i) − (the first component of v)) is *linearly independent* over (the type ℝ).
  - *integral of a nonnegative function*(μ ⊗ (the product of copies of μ indexed by {0, …, (p − 1)₊ − 1}), (v ∈ (*ambient space*(d) × ({0, …, (p − 1)₊ − 1} → *ambient space*(d))) ↦ *inverse Gram volume power*(m, v))) ≤ *extended positive part*(H<sup>p</sup> · R<sup>β · (p : ℝ) − (m : ℝ) · ((p − 1)₊ : ℝ)</sup> · (the product of *affine moment constant*(β, m, (j : ℕ)) over all j ∈ {0, …, (p − 1)₊ − 1})).
- There is C ∈ ℝ with the following properties:
  - 1 ≤ C.
  - Let d, m and p be natural numbers. Suppose that 16 ≤ d. Suppose that p = ⌊d / 8⌋. Suppose that 1 ≤ m. Suppose that m ≤ p. Let β ∈ ℝ. Suppose that in ℝ, (d − 1) / two ≤ β. Suppose that in ℝ, β ≤ d / two. All of the following hold:
    - Let j ∈ ℕ with j ≤ (p − 2)₊. Then (in ℝ, (d − 1) / two − two · p + two ≤ β − j − m), (in ℝ, d / four + three / two ≤ (d − 1) / two − two · p + two) and *affine moment constant*(β, m, j) ≤ C<sup>d</sup>.
    - Let H and R be real numbers. Suppose that 0 < H. Suppose that 0 < R. Then H<sup>p</sup> · R<sup>β · (p : ℝ) − (m : ℝ) · ((p − 1)₊ : ℝ)</sup> · (the product of *affine moment constant*(β, m, (j : ℕ)) over all j ∈ {0, …, (p − 1)₊ − 1}) ≤ C<sup>d · (p − 1)₊</sup> · H<sup>p</sup> · R<sup>β · (p : ℝ) − (m : ℝ) · ((p − 1)₊ : ℝ)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L488) · `OAI.MemoryPrecision.AmbientGramStatement`

## *number of observation blocks*

Let T and p be natural numbers.

By definition, *number of observation blocks*(T, p) = *natural ceiling*((T : ℝ) / (p : ℝ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L730) · `OAI.MemoryPrecision.Kernel.BlockCount`

## *pointwise density estimate*

By definition, *pointwise density estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let exponent = *numeral*(2). Let d, m and p be natural numbers.

Suppose that 2 ≤ d. Suppose that 1 ≤ m. Suppose that m < d. Suppose that 2 ≤ p.

Let β, H and R be real numbers.

Suppose that m + p − two < β. Suppose that 0 < H. Suppose that 0 < R.

Let z be an element of *ambient space*(d). Let μ be an element of *measure*(*ambient space*(d)).

Suppose that μ *is a finite measure*. Suppose that *support*(μ) ≤ *closed ball*(z, R). Suppose that μ satisfies the *ball mass bound* with constant H and exponent β. Suppose that μ is *absolutely continuous* with respect to *ambient uniform sphere law*(d).

Then *pointwise density properties*(μ, m, p, H, β, R).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L673) · `OAI.MemoryPrecision.PointwiseDensityStatement`

## *projection law test estimate*

By definition, *projection law test estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let exponent = *numeral*(2). Let d, m and p be natural numbers.

Suppose that 1 ≤ d. Suppose that 1 ≤ m. Suppose that 2 ≤ p.

Let β, H and R be real numbers.

Suppose that in ℝ, m + p − two < β. Suppose that 0 < H. Suppose that 0 < R.

Let z be an element of *ambient space*(d). Let μ be an element of *measure*(*ambient space*(d)).

Suppose that μ *is a finite measure*. Suppose that *support*(μ) ≤ *closed ball*(z, R). Suppose that μ satisfies the *ball mass bound* with constant H and exponent β.

Let ν = *row-label reference measure*(d, m). Let Q = *completion*(ν). Let η = *exact projection law*(μ, m). Let B = *extended positive part*(*projection density norm bound*(m, p, H, β, R)). Let α = 1 − 1 / (p : ℝ).

All of the following hold:
- Let E be a set of pairs in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Suppose that E *is a measurable set*. Suppose that ν(E) ≠ ⊤. Then η(E) ≤ B · ν(E)<sup>α</sup>.
- η is *absolutely continuous* with respect to ν.
- There is an element ηc of *measure*(*space with null measurable sets*(the type (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)), ν)) with the following properties:
  - Let E be a set of pairs in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Suppose that E is *null measurable* for ν. Then ηc(E) = η(E).
  - Let E be a set of pairs in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Suppose that E is *null measurable* for ν. Suppose that Q(E) ≠ ⊤. Then ηc(E) ≤ B · Q(E)<sup>α</sup>.
  - Let φ be a function from *space with null measurable sets*(the type (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)), ν) to [0, ∞]. Suppose that φ is *measurable*. Suppose that φ(x) ≤ 1 for every element x of *space with null measurable sets*(the type (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)), ν). Then (∫⁻ element x of *space with null measurable sets*(the type (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)), ν), φ(x) ∂ηc) ≤ B · (∫⁻ element x of *space with null measurable sets*(the type (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)), ν), φ(x) ∂*restriction*(Q, *projected ellipsoid*(m, z, R)))<sup>α</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L558) · `OAI.MemoryPrecision.MeasurableTestStatement`

## *regularization L1 convergence estimate*

By definition, *regularization L1 convergence estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let exponent = *numeral*(2). Let d, m and p be natural numbers. Let Q = *row-label reference measure*(d, m).

Suppose that 2 ≤ d. Suppose that 1 ≤ m. Suppose that m < d. Suppose that 2 ≤ p.

Let β, H and R be real numbers.

Suppose that m + p − two < β. Suppose that 0 < H. Suppose that 0 < R.

Let z be an element of *ambient space*(d). Let μ be an element of *measure*(*ambient space*(d)).

Suppose that μ *is a finite measure*. Suppose that *support*(μ) ≤ *closed ball*(z, R). Suppose that μ satisfies the *ball mass bound* with constant H and exponent β. Suppose that μ is *absolutely continuous* with respect to *ambient uniform sphere law*(d).

Let F be a function from ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to ℝ.

Suppose that F is *measurable*. Suppose that 0 ≤ F(x) for every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Suppose that *measure with density*(Q, (x ↦ *extended positive part*(F(x)))) = *exact projection law*(μ, m).

Then (δ ↦ *Lp norm*((Ay ↦ *Gaussian-smoothed label density*(μ, m, δ, Ay) − F(Ay)), 1, Q)) *tends to* the *neighbourhood filter* of 0 along *neighbourhood filter within*(0, *open ray above*(0)) and *Lp norm*(F, p, Q) ≤ *extended positive part*(*projection density norm bound*(m, p, H, β, R)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L589) · `OAI.MemoryPrecision.JointL1Statement`

## *row family*

Let d and k be natural numbers.

By definition, elements of *row family*(d, k) are functions from {0, …, k − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L23) · `OAI.MemoryPrecision.Kernel.Rows`

## *sphere block step estimate*

By definition, *sphere block step estimate* holds if and only if the following holds.

Let two = *numeral*(2).

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- Let d, m and N be natural numbers. Suppose that 16 ≤ d. Suppose that 1 ≤ m. Suppose that m ≤ ⌊d / 8⌋. Suppose that 1 ≤ N. Let α and H be real numbers. Suppose that in ℝ, (d − 1) / two ≤ α. Suppose that in ℝ, α ≤ d / two. Suppose that 0 < H. Let h_7 be a function from {0, …, N − 1} and ↥*ambient unit sphere*(d) to [0, ∞]. Suppose that h_7(w) is *measurable* for every w ∈ {0, …, N − 1}. Suppose that for every w ∈ {0, …, N − 1}, h_7(w, s) ≤ 1 for every member s of *ambient unit sphere*(d). Suppose that h_7(w) satisfies the *spherical ball mass bound* with constant H and exponent α for every w ∈ {0, …, N − 1}. Let g be a function from {0, …, N − 1} and ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to [0, ∞]. Suppose that g(w) is *measurable* for every w ∈ {0, …, N − 1}. Suppose that (the sum of g(w, x) over all w ∈ {0, …, N − 1}) ≤ 1 for every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Then *sphere block weight*(h_7, g) satisfies the *spherical ball mass bound* with constant C<sup>d</sup> · (N : ℝ)<sup>1 / (⌊d / 8⌋ : ℝ)</sup> · H and exponent α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L692) · `OAI.MemoryPrecision.CoefficientStepStatement`

## *sphere prior success estimate*

By definition, *sphere prior success estimate* holds if and only if the following holds.

Let two = *numeral*(2). Let four = *numeral*(4). Let ten = *numeral*(10).

There are C, C₀ ∈ ℝ with the following properties:
- 1 ≤ C.
- 1 ≤ C₀.
- Let d, M and T be natural numbers. Let Q = *number of observation blocks*(T, ⌊d / 8⌋). Let U = *uniform sphere law*(d). Suppose that 16 ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / ten. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let K be a function from Ω to *finite-state policy*(d, M, T). Suppose that K is *admissible* for the seed law ρ and the prior U. Then *success probability*(K, ρ, U, ε) ≤ min(1, *extended positive part*(four<sup>d</sup> · ε<sup>((↑d : ℝ) − 1) / two</sup> · (C<sup>d</sup> · (↑((⌊d / 8⌋ + 2) · 2<sup>M</sup>) : ℝ)<sup>1 / (↑⌊d / 8⌋ : ℝ)</sup>)<sup>Q</sup>)), *chord success probability*(K, ρ, U, ε) ≤ min(1, *extended positive part*(C₀<sup>d</sup> · ε<sup>(↑d : ℝ) / two − 1</sup> · (C<sup>d</sup> · (↑((2 · ⌊d / 8⌋ + 4) · 2<sup>M</sup>) : ℝ)<sup>1 / (↑⌊d / 8⌋ : ℝ)</sup>)<sup>Q</sup>)) and (the set of pairs x in ↥*unit sphere*(d) × ↥*unit sphere*(d) such that *arccos*(*inner product*(ℝ, (↑(the second component of x) : *vector*(d)), (↑(the first component of x) : *vector*(d)))) ≤ ε) ≤ (the set of pairs x in ↥*unit sphere*(d) × ↥*unit sphere*(d) such that *distance*((↑(the second component of x) : *vector*(d)), (↑(the first component of x) : *vector*(d))) ≤ ε).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L732) · `OAI.MemoryPrecision.Kernel.SourceEllipsoidStatement`

## *spherical cube prior*

Let d ∈ ℕ.

Suppose that 2 ≤ d.

By definition, *spherical cube prior*(d) = *pushforward*(*cube embedding into the sphere*(d), *uniform cube law*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L727) · `OAI.MemoryPrecision.Kernel.CubePrior`

## *success probability*

*Setting A.* Let π be an element of *measure*(the type ↥*unit sphere*(d)). Let ε ∈ ℝ.

By definition, *success probability*(K, ρ, π, ε) = *integral of a nonnegative function*(π ⊗ (ρ ⊗ *Gaussian row law*(d, T)), (z ↦ *experiment value*(K, *angle test*(ε), z))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L121) · `OAI.MemoryPrecision.Kernel.Policy.Success`

## *uniform sphere law*

Let d ∈ ℕ. Let euclideanGroup = *Lp norm structure*((2 : [0, ∞]), (f ∈ {0, …, d − 1} ↦ the type ℝ)). Let euclideanInner = *Euclidean inner product structure*(ℝ, (f ∈ {0, …, d − 1} ↦ the type ℝ)). Let σ = *surface measure*(*Lebesgue measure*(*vector*(d))).

Then *uniform sphere law*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L25) · `OAI.MemoryPrecision.Kernel.UniformSphere`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L15) · `OAI.MemoryPrecision.Kernel.Sphere`

## *ball mass bound*

*Setting B.* Let H and β be real numbers.

By definition, μ satisfies the *ball mass bound* with constant H and exponent β if and only if the following holds.

Let x be an element of *ambient space*(d). Let r ∈ ℝ.

Suppose that 0 < r.

Then μ(*closed ball*(x, r)) ≤ *extended positive part*(H · r<sup>β</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L149) · `OAI.MemoryPrecision.AmbientBallBound`

## *half-dimensional cube*

Let d ∈ ℕ.

By definition, *half-dimensional cube*(d) = *centered unit cube*(⌊d / 2⌋).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L368) · `OAI.MemoryPrecision.Cube`

## *cube ball mass bound*

Let d ∈ ℕ. Let f be a function from ↥*half-dimensional cube*(d) to [0, ∞]. Let L ∈ ℝ.

By definition, f satisfies the *cube ball mass bound* with constant L if and only if the following holds.

Let exponent = (2 : [0, ∞]). Let cubeMeasurable = *subspace sigma-algebra*(*centered unit cube*(⌊d / 2⌋)). Let z be an element of *ambient space*(⌊d / 2⌋). Let r ∈ ℝ.

Suppose that 0 < r.

Then *integral of a nonnegative function*(*restriction*(*uniform cube law*(d), *scaled cube ball*(d, z, r)), f) ≤ *extended positive part*(L · r<sup>(3 : ℝ) · ⌊d / 2⌋ / (4 : ℝ)</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L396) · `OAI.MemoryPrecision.CubeLocal`

## *cube embedding into the sphere*

Let d ∈ ℕ.

Suppose that 2 ≤ d, and call this assumption hd.

Let u be a member of *half-dimensional cube*(d).

By definition, *cube embedding into the sphere*(hd, u) = *subtype element*(*cube embedding*(d, u), *proof that the cube embedding has norm one*(hd, u)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L485) · `OAI.MemoryPrecision.CubeSphere`

## *Gaussian-smoothed label density*

*Setting B.* Let m ∈ ℕ. Let δ ∈ ℝ. Let Ay be a pair in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Let exponent = *numeral*(2).

Then *Gaussian-smoothed label density*(μ, m, δ, Ay) = (∫ element signal of *ambient space*(d), (the product of *Gaussian density*(0, *subtype element*(δ<sup>2</sup>, *proof that the variance is nonnegative*(δ)), *second projection*(Ay, index) − *inner product*(ℝ, signal, *first projection*(Ay, index))) over all index ∈ {0, …, m − 1}) ∂μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L255) · `OAI.MemoryPrecision.GaussianRegularization`

## *inverse Gram volume power*

Let d, p and m be natural numbers. Let v be a pair in *ambient space*(d) × ({0, …, (p − 1)₊ − 1} → *ambient space*(d)). Let exponent = *numeral*(2).

Then *inverse Gram volume power*(m, v) = *extended positive part*((√*determinant*(*Gram matrix*(ℝ, (i ↦ *second projection*(v, i) − (the first component of v))))⁻¹)<sup>m</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L153) · `OAI.MemoryPrecision.InverseGram`

## *affine moment constant*

Let β ∈ ℝ. Let m and j be natural numbers. Let two = *numeral*(2). Let three = *numeral*(3).

Then *affine moment constant*(β, m, j) = 1 + three<sup>j</sup> · two<sup>β</sup> · m / (β − j − m).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L142) · `OAI.MemoryPrecision.J`

## *learner action*

Let M ∈ ℕ.

By definition, elements of *learner action*(M) are pairs in Bool × *memory state*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L19) · `OAI.MemoryPrecision.Kernel.Action`

## *chord success probability*

*Setting A.* Let π be an element of *measure*(the type ↥*unit sphere*(d)). Let ε ∈ ℝ.

By definition, *chord success probability*(K, ρ, π, ε) = *integral of a nonnegative function*(π ⊗ (ρ ⊗ *Gaussian row law*(d, T)), (z ↦ *experiment value*(K, *chord test*(ε), z))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L125) · `OAI.MemoryPrecision.Kernel.Policy.ChordSuccess`

## *has almost everywhere measurable transitions*

*Setting C.*

By definition, K *has almost everywhere measurable transitions* if and only if the following holds.

Let t ∈ ℕ. Let j be an element of *memory state*(M). Let a be an element of *learner action*(M).

Then (obs ↦ *transition law*(K, t, j, obs, a)) is *almost everywhere measurable* with respect to *observation reference measure*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L70) · `OAI.MemoryPrecision.Kernel.Policy.Completed`

## *initial law*

*initial law* is a field of *finite-state policy*: the entry of *finite-state policy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L61) · `OAI.MemoryPrecision.Kernel.Policy.initial` · field of `OAI.MemoryPrecision.Kernel.Policy`

## *mk*

*mk* is the constructor of *finite-state policy*: the entry of *finite-state policy* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L60) · `OAI.MemoryPrecision.Kernel.Policy.mk` · constructor of `OAI.MemoryPrecision.Kernel.Policy`

## *output law*

*output law* is a field of *finite-state policy*: the entry of *finite-state policy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L65) · `OAI.MemoryPrecision.Kernel.Policy.output` · field of `OAI.MemoryPrecision.Kernel.Policy`

## *output test value*

*Setting C.* Let f be a function from ↥*unit sphere*(d) × ↥*unit sphere*(d) to [0, ∞]. Let t ∈ ℕ. Let j be an element of *memory state*(M). Let s be a member of *unit sphere*(d).

By definition, *output test value*(K, f, t, j, s) = (∫⁻ member v of *unit sphere*(d), f((s, v)) ∂*output law*(K, t, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L93) · `OAI.MemoryPrecision.Kernel.Policy.outputTest`

## *expected policy value*

*Setting D.* Let s be an element of X. Let obs be an element of *observation sequence*(d, T).

By definition, *expected policy value*(K, w, s, obs) = (the sum of (*initial law*(K, a) · (w(0, (the second component of a), s) if (the first component of a) = *true*, and *expected stopped value*(K, w, 0, T, (the second component of a), s, obs) otherwise)) over all elements a of *learner action*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L80) · `OAI.MemoryPrecision.Kernel.Policy.pathValue`

## *observation records*

Let d and T be natural numbers. Let s be a member of *unit sphere*(d). Let A be an element of *row family*(d, T). Let index ∈ {0, …, T − 1}.

By definition, *observation records*(s, A, index) = ((A(index), *inner product*(ℝ, (s : *vector*(d)), A(index))) : (*vector*(d) × ℝ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L84) · `OAI.MemoryPrecision.Kernel.Policy.records`

## *transition law*

*transition law* is a field of *finite-state policy*: the entry of *finite-state policy* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L63) · `OAI.MemoryPrecision.Kernel.Policy.transition` · field of `OAI.MemoryPrecision.Kernel.Policy`

## *memory state*

Let M ∈ ℕ.

By definition, elements of *memory state*(M) are elements of {0, …, (2<sup>M</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L17) · `OAI.MemoryPrecision.Kernel.State`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L13) · `OAI.MemoryPrecision.Kernel.Vector`

## *row-label reference measure*

Let d and m be natural numbers. Let exponent = (2 : [0, ∞]). Let euclideanMeasurable = *Lp sigma-algebra*(exponent, the type ({0, …, d − 1} → ℝ)). Let rowMeasurable = *product sigma-algebra*((f ∈ {0, …, m − 1} ↦ *ambient space*(d))). Let rowLaw be the product of copies of *standard Gaussian measure*(*ambient space*(d)) indexed by {0, …, m − 1}.

Then *row-label reference measure*(d, m) = rowLaw ⊗ *Lebesgue measure*(the type ({0, …, m − 1} → ℝ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L163) · `OAI.MemoryPrecision.MatrixLabelReference`

## *pointwise density properties*

*Setting B.* Let m and p be natural numbers. Let P = *pointwise limit density*(μ, m). Let Q = *exact projection law*(μ, m). Let H, β and R be real numbers.

By definition, *pointwise density properties*(μ, m, p, H, β, R) if and only if the following holds.

Let reference = *row-label reference measure*(d, m).

All of the following hold:
- m *has the Gaussian ball mixture representation*.
- 0 ≤ P(x) for every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ).
- P is *measurable*.
- μ satisfies the *full-rank density formula* for m rows.
- *measure with density*(reference, (x ↦ *extended positive part*(P(x)))) = Q.
- Let F be a function from ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to ℝ. Suppose that F is *measurable*. Suppose that 0 ≤ F(x) for every pair x in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ). Suppose that *measure with density*(reference, (x ↦ *extended positive part*(F(x)))) = Q. Then P and F are *eventually equal* along *almost-everywhere filter*(reference).
- *integral of a nonnegative function*(reference, (x ↦ *extended positive part*(P(x))<sup>p</sup>)) ≤ *extended positive part*(*projection density norm bound*(m, p, H, β, R))<sup>p</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L648) · `OAI.MemoryPrecision.PointwiseDensityProperties`

## *projected ellipsoid*

Let d and m be natural numbers. Let z be an element of *ambient space*(d). Let R ∈ ℝ. Let exponent = (2 : [0, ∞]). Let euclideanInner = *underlying inner product*(ℝ, *ambient space*(d)).

Then *projected ellipsoid*(m, z, R) = (the set of pairs pair in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) such that there is displacement ∈ *closed ball*(*Lp vector*(exponent, (the constant function 0)), R) such that (the second component of pair) = (index ↦ *inner product*(ℝ, z, *first projection*(pair, index)) + *inner product*(ℝ, displacement, *first projection*(pair, index)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L221) · `OAI.MemoryPrecision.ProjectedEllipsoid`

## *exact projection law*

*Setting B.* Let m ∈ ℕ. Let exponent = (2 : [0, ∞]). Let euclideanMeasurable = *Lp sigma-algebra*(exponent, the type ({0, …, d − 1} → ℝ)). Let rowMeasurable = *product sigma-algebra*((f ∈ {0, …, m − 1} ↦ *ambient space*(d))). Let rowLaw be the product of copies of *standard Gaussian measure*(*ambient space*(d)) indexed by {0, …, m − 1}.

Then *exact projection law*(μ, m) = *pushforward*((pair ∈ (({0, …, m − 1} → *ambient space*(d)) × *ambient space*(d)) ↦ (((the first component of pair), (index ∈ {0, …, m − 1} ↦ *inner product*(ℝ, (the second component of pair), *first projection*(pair, index)))) : (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)))), rowLaw ⊗ μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L185) · `OAI.MemoryPrecision.ProjectionLaw`

## *projection density norm bound*

Let m and p be natural numbers. Let H, β and R be real numbers. Let two = *numeral*(2).

Then *projection density norm bound*(m, p, H, β, R) = (two · *π*)<sup>−(m : ℝ) · ((p : ℝ) − 1) / (two · (p : ℝ))</sup> · H · R<sup>β − (m : ℝ) · (1 − 1 / (p : ℝ))</sup> · (the product of *affine moment constant*(β, m, j) over all j ∈ {0, 1, …, (p − 1)₊ − 1})<sup>1 / (p : ℝ)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L235) · `OAI.MemoryPrecision.ProjectionNormScale`

## *ambient space*

Let d ∈ ℕ.

By definition, elements of *ambient space*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L140) · `OAI.MemoryPrecision.Space`

## *ambient unit sphere*

Let d ∈ ℕ.

By definition, *ambient unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L314) · `OAI.MemoryPrecision.Sphere`

## *spherical ball mass bound*

Let d ∈ ℕ. Let h be a function from ↥*ambient unit sphere*(d) to [0, ∞]. Let H and α be real numbers.

By definition, h satisfies the *spherical ball mass bound* with constant H and exponent α if and only if the following holds.

Let z be an element of *ambient space*(d). Let r ∈ ℝ.

Suppose that 0 < r.

Then (∫⁻ member s of *ambient unit sphere*(d), h(s) ∂*restriction*(*sphere prior*(d), (the set of members s of *ambient unit sphere*(d) such that *distance*((s : *ambient space*(d)), z) ≤ r))) ≤ *extended positive part*(H · r<sup>α</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L319) · `OAI.MemoryPrecision.SphereBallBound`

## *sphere block weight*

Let d, m and N be natural numbers. Let h be a function from {0, …, N − 1} and ↥*ambient unit sphere*(d) to [0, ∞]. Let g be a function from {0, …, N − 1} and ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to [0, ∞]. Let s be a member of *ambient unit sphere*(d).

By definition, *sphere block weight*(h, g, s) = *weighted block*(*underlying element*, h, g, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L349) · `OAI.MemoryPrecision.SphereBlock`

## *ambient uniform sphere law*

Let d ∈ ℕ. Let euclideanMeasurable = *Lp sigma-algebra*(*numeral*(2), the type ({0, …, d − 1} → ℝ)).

Then *ambient uniform sphere law*(d) = *pushforward*(*underlying element*, *uniform sphere law*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L242) · `OAI.MemoryPrecision.UniformSphere`

## *weighted block*

Let X be a type. Let d, m and N be natural numbers. Let ι be a function from X to *ambient space*(d). Let h be a function from {0, …, N − 1} and X to [0, ∞]. Let g be a function from {0, …, N − 1} and ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ) to [0, ∞]. Let x be an element of X. Let exponent = (2 : [0, ∞]). Let euclideanMeasurable = *Lp sigma-algebra*(exponent, the type ({0, …, d − 1} → ℝ)). Let rowMeasurable = *product sigma-algebra*((f ∈ {0, …, m − 1} ↦ *ambient space*(d))).

Then *weighted block*(ι, h, g, x) = (∫⁻ function rows from {0, …, m − 1} to *ambient space*(d), (the sum of (g(state, ((rows, (index ∈ {0, …, m − 1} ↦ *inner product*(ℝ, ι(x), rows(index)))) : (({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ)))) · h(state, x)) over all state ∈ {0, …, N − 1}) ∂(the product of copies of *standard Gaussian measure*(*ambient space*(d)) indexed by {0, …, m − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L327) · `OAI.MemoryPrecision.WeightedBlock`

## *centered unit cube*

Let n ∈ ℕ. Let point ∈ ℝ<sup>n</sup>.

By definition, point lies in the *centered unit cube* of dimension n if and only if the following holds.

Let index ∈ {0, …, n − 1}.

Then |*coordinates of*(point, index)| ≤ *numeral*(1) / *numeral*(2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L354) · `OAI.MemoryPrecision.CubeSet`

## *full-rank density formula*

*Setting B.* Let m ∈ ℕ.

By definition, μ satisfies the *full-rank density formula* for m rows if and only if the following holds.

Let exponent = *numeral*(2). Let A be a function from {0, …, m − 1} to *ambient space*(d).

Suppose that A is *linearly independent* over (the type ℝ).

Then *measure with density*(*Lebesgue measure*, (y ↦ *extended positive part*(*pointwise limit density*(μ, m, (A, y))))) = *pushforward*((signal ↦ (index ↦ *inner product*(ℝ, signal, A(index)))), μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L624) · `OAI.MemoryPrecision.FullRankDensityFormula`

## *observation reference measure*

Let d ∈ ℕ.

By definition, *observation reference measure*(d) = *standard Gaussian measure*(*vector*(d)) ⊗ *Lebesgue measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L57) · `OAI.MemoryPrecision.Kernel.ObservationReference`

## *observation sequence*

Let d and k be natural numbers.

By definition, elements of *observation sequence*(d, k) are functions from {0, …, k − 1} to *vector*(d) × ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L21) · `OAI.MemoryPrecision.Kernel.Observations`

## *chord test*

Let d ∈ ℕ. Let ε ∈ ℝ. Let x be a pair in ↥*unit sphere*(d) × ↥*unit sphere*(d).

By definition, *chord test*(ε, x) = *indicator*((the set of pairs x_1 in ↥*unit sphere*(d) × ↥*unit sphere*(d) such that *distance*((the second component of x_1), (the first component of x_1)) ≤ ε), (the constant function 1), x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L108) · `OAI.MemoryPrecision.Kernel.Policy.chordTest`

## *expected stopped value*

*Setting D.* Let n ∈ ℕ. Let f be an element of *memory state*(M). Let x be an element of X.

All of the following hold:
- *expected stopped value*(K, w, n, 0, f, x, x_4) = w(n, f, x) for every element x_4 of *observation sequence*(d, 0).
- Let k ∈ ℕ. Let obs be an element of *observation sequence*(d, k + 1). Then *expected stopped value*(K, w, n, k + 1, f, x, obs) = (the sum of (*transition law*(K, n + 1, f, obs(0), a) · (w(n + 1, (the second component of a), x) if (the first component of a) = *true*, and *expected stopped value*(K, w, n + 1, k, (the second component of a), x, *tail*(obs)) otherwise)) over all elements a of *learner action*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L73) · `OAI.MemoryPrecision.Kernel.Policy.eval`

## *pointwise limit density*

*Setting B.* Let m ∈ ℕ. Let x be a pair in ({0, …, m − 1} → *ambient space*(d)) × ({0, …, m − 1} → ℝ).

By definition, *pointwise limit density*(μ, m, x) = (*chosen witness* if (there is l ∈ ℝ such that *Gaussian-smoothed label density*(μ, m, 1 / i, x) → l as i → ∞ in ℕ), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L274) · `OAI.MemoryPrecision.PointwiseDensity`

## *has the Gaussian ball mixture representation*

Let m ∈ ℕ.

By definition, m *has the Gaussian ball mixture representation* if and only if the following holds.

Let δ ∈ ℝ. Let Q = *radial mixing density*(m, δ).

Suppose that 0 < δ.

All of the following hold:
- Let r ∈ ℝ. Suppose that 0 < r. Then 0 ≤ Q(r).
- Q is *measurable*.
- (∫ r ∈ ℝ, Q(r) ∂*restriction*(*Lebesgue measure*, *open ray above*(0))) = 1.
- *isotropic Gaussian density*(m, δ, y) = (∫ r ∈ ℝ, Q(r) / (*unit ball volume*(m) · r<sup>m</sup>) ∂*restriction*(*Lebesgue measure*, *open ray above*(‖y‖))) for every element y of *ambient space*(m).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L616) · `OAI.MemoryPrecision.RadialMixtureRepresentation`

## *sphere prior*

Let d ∈ ℕ.

By definition, *sphere prior*(d) = *uniform sphere law*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L316) · `OAI.MemoryPrecision.SpherePrior`

## *raw cube map*

Let d ∈ ℕ. Let u be an element of *ambient space*(⌊d / 2⌋). Let exponent = *numeral*(2).

Then *raw cube map*(d, u) = (√(⌊d / 2⌋ : ℝ)⁻¹) • *Lp vector*(exponent, (index ∈ {0, …, d − 1} ↦ (*coordinates of*(u, ⟨(index : ℕ)⟩) if (index : ℕ) < ⌊d / 2⌋, and otherwise (√(1 − *coordinates of*(u, ⟨((index : ℕ) − ⌊d / 2⌋)₊⟩)<sup>2</sup>) if (index : ℕ) < 2 · ⌊d / 2⌋, and 0 otherwise)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L377) · `OAI.MemoryPrecision.cubeRaw`

## *isotropic Gaussian density*

Let m ∈ ℕ. Let δ ∈ ℝ. Let y be an element of *ambient space*(m). Let exponent = *numeral*(2).

Then *isotropic Gaussian density*(m, δ, y) = (the product of *Gaussian density*(0, *subtype element*(δ<sup>2</sup>, *nonnegativity of the variance*(δ)), *coordinates of*(y, index)) over all index ∈ {0, …, m − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L304) · `OAI.MemoryPrecision.GaussianKernel`

## *radial mixing density*

Let m ∈ ℕ. Let δ and r be real numbers.

By definition, *radial mixing density*(m, δ, r) = *unit ball volume*(m) · r<sup>m</sup> · (r / δ<sup>2</sup>) · *isotropic Gaussian density*(m, δ, r • *first coordinate vector*(m)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L311) · `OAI.MemoryPrecision.RadialMixture`

## *unit ball volume*

Let m ∈ ℕ. Let exponent = (2 : [0, ∞]). Let euclideanGroup = *Lp norm structure*(exponent, (f ∈ {0, …, m − 1} ↦ the type ℝ)). Let euclideanVolume = *Lebesgue measure*(*ambient space*(m)).

Then *unit ball volume*(m) = the *real number value* of euclideanVolume(*open ball*(*Lp vector*(exponent, (f ∈ {0, …, m − 1} ↦ (0 : ℝ))), (1 : ℝ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L283) · `OAI.MemoryPrecision.UnitBallVolume`

## *first coordinate vector*

Let m ∈ ℕ. Let exponent = *numeral*(2).

Then *first coordinate vector*(m) = *Lp vector*(exponent, (j ∈ {0, …, m − 1} ↦ (1 if (j : ℕ) = 0, and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L296) · `OAI.MemoryPrecision.CoordinateUnit`

## *nonnegativity of the variance*

Let δ ∈ ℝ.

Then 0 ≤ δ<sup>2</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L302) · `OAI.MemoryPrecision.gaussianVariance_nonneg`

## Labels without a checked definition

- *cube embedding* `OAI.MemoryPrecision.CubeEmbedding`: no checked reading yet (Lean: elaboration error: refused: the reading writes / on Nat is not known to be exact arithmetic)
- *scaled cube ball* `OAI.MemoryPrecision.CubeBall`: no checked reading yet (Lean: elaboration error: Application type mismatch: The argument)
- *uniform cube law* `OAI.MemoryPrecision.CubeLaw`: no checked reading yet (Lean: elaboration error: refused: the reading writes / on Nat is not known to be exact arithmetic)

## Labels

| Label | Lean constant |
|---|---|
| *Euclidean inner product structure* | `PiLp.innerProductSpace` |
| *Gaussian density* | `ProbabilityTheory.gaussianPDFReal` |
| *Gaussian row law* | `OAI.MemoryPrecision.Kernel.RowLaw` |
| *Gaussian-smoothed label density* | `OAI.MemoryPrecision.GaussianRegularization` |
| *Gram matrix* | `Matrix.gram` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *Lp norm* | `MeasureTheory.eLpNorm` |
| *Lp norm structure* | `PiLp.normedAddCommGroup` |
| *Lp sigma-algebra* | `WithLp.measurableSpace` |
| *Lp vector* | `WithLp.toLp` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *absolutely continuous* | `MeasureTheory.Measure.AbsolutelyContinuous` |
| *admissible* | `OAI.MemoryPrecision.Kernel.Policy.Admissible` |
| *admissible for each prior* | `OAI.MemoryPrecision.Kernel.Policy.ModelAdmissible` |
| *affine moment constant* | `OAI.MemoryPrecision.J` |
| *affine subspace* | `AffineSubspace` |
| *almost everywhere measurable* | `AEMeasurable` |
| *almost-everywhere filter* | `MeasureTheory.ae` |
| *ambient space* | `OAI.MemoryPrecision.Space` |
| *ambient uniform sphere law* | `OAI.MemoryPrecision.UniformSphere` |
| *ambient unit sphere* | `OAI.MemoryPrecision.Sphere` |
| *angle test* | `OAI.MemoryPrecision.Kernel.Policy.angleTest` |
| *arccos* | `Real.arccos` |
| *ball mass bound* | `OAI.MemoryPrecision.AmbientBallBound` |
| *centered unit cube* | `OAI.MemoryPrecision.CubeSet` |
| *chord success probability* | `OAI.MemoryPrecision.Kernel.Policy.ChordSuccess` |
| *chord test* | `OAI.MemoryPrecision.Kernel.Policy.chordTest` |
| *chosen witness* | `Classical.choose` |
| *closed ball* | `Metric.closedBall` |
| *completion* | `MeasureTheory.Measure.completion` |
| *coordinates of* | `WithLp.ofLp` |
| *cube ball mass bound* | `OAI.MemoryPrecision.CubeLocal` |
| *cube block estimate* | `OAI.MemoryPrecision.CubeBlockStatement` |
| *cube embedding* | `OAI.MemoryPrecision.CubeEmbedding` |
| *cube embedding into the sphere* | `OAI.MemoryPrecision.CubeSphere` |
| *determinant* | `Matrix.det` |
| *dimension* | `Module.finrank` |
| *direction* | `AffineSubspace.direction` |
| *distance* | `Dist.dist` |
| *distance to a set* | `Metric.infDist` |
| *eventually equal* | `Filter.EventuallyEq` |
| *exact projection density estimate* | `OAI.MemoryPrecision.FiniteDensityStatement` |
| *exact projection law* | `OAI.MemoryPrecision.ProjectionLaw` |
| *expected policy value* | `OAI.MemoryPrecision.Kernel.Policy.pathValue` |
| *expected stopped value* | `OAI.MemoryPrecision.Kernel.Policy.eval` |
| *experiment value* | `OAI.MemoryPrecision.Kernel.Policy.experiment` |
| *extended positive part* | `ENNReal.ofReal` |
| *finite-state policy* | `OAI.MemoryPrecision.Kernel.Policy` |
| *first coordinate vector* | `OAI.MemoryPrecision.CoordinateUnit` |
| *first projection* | `Prod.fst` |
| *full-rank density formula* | `OAI.MemoryPrecision.FullRankDensityFormula` |
| *half-dimensional cube* | `OAI.MemoryPrecision.Cube` |
| *has almost everywhere measurable transitions* | `OAI.MemoryPrecision.Kernel.Policy.Completed` |
| *has the Gaussian ball mixture representation* | `OAI.MemoryPrecision.RadialMixtureRepresentation` |
| *indicator* | `Set.indicator` |
| *initial law* | `OAI.MemoryPrecision.Kernel.Policy.initial` |
| *inner product* | `Inner.inner` |
| *integral of a nonnegative function* | `MeasureTheory.lintegral` |
| *inverse Gram moment estimate* | `OAI.MemoryPrecision.AmbientGramStatement` |
| *inverse Gram volume power* | `OAI.MemoryPrecision.InverseGram` |
| *is a finite measure* | `MeasureTheory.IsFiniteMeasure` |
| *is a measurable set* | `MeasurableSet` |
| *isotropic Gaussian density* | `OAI.MemoryPrecision.GaussianKernel` |
| *learner action* | `OAI.MemoryPrecision.Kernel.Action` |
| *linearly independent* | `LinearIndependent` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *memory state* | `OAI.MemoryPrecision.Kernel.State` |
| *mk* | `OAI.MemoryPrecision.Kernel.Policy.mk` |
| *natural ceiling* | `Nat.ceil` |
| *neighbourhood filter* | `nhds` |
| *neighbourhood filter within* | `nhdsWithin` |
| *nonempty* | `Nonempty` |
| *nonnegativity of the variance* | `OAI.MemoryPrecision.gaussianVariance_nonneg` |
| *null measurable* | `MeasureTheory.NullMeasurableSet` |
| *number of observation blocks* | `OAI.MemoryPrecision.Kernel.BlockCount` |
| *numeral* | `OfNat.ofNat` |
| *observation records* | `OAI.MemoryPrecision.Kernel.Policy.records` |
| *observation reference measure* | `OAI.MemoryPrecision.Kernel.ObservationReference` |
| *observation sequence* | `OAI.MemoryPrecision.Kernel.Observations` |
| *open ball* | `Metric.ball` |
| *open ray above* | `Set.Ioi` |
| *output law* | `OAI.MemoryPrecision.Kernel.Policy.output` |
| *output test value* | `OAI.MemoryPrecision.Kernel.Policy.outputTest` |
| *pointwise density estimate* | `OAI.MemoryPrecision.PointwiseDensityStatement` |
| *pointwise density properties* | `OAI.MemoryPrecision.PointwiseDensityProperties` |
| *pointwise limit density* | `OAI.MemoryPrecision.PointwiseDensity` |
| *product sigma-algebra* | `MeasurableSpace.pi` |
| *projected ellipsoid* | `OAI.MemoryPrecision.ProjectedEllipsoid` |
| *projection density norm bound* | `OAI.MemoryPrecision.ProjectionNormScale` |
| *projection law test estimate* | `OAI.MemoryPrecision.MeasurableTestStatement` |
| *proof that the cube embedding has norm one* | `OAI.MemoryPrecision.CubeSphere._proof_1` |
| *proof that the variance is nonnegative* | `OAI.MemoryPrecision.GaussianRegularization._proof_1` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *radial mixing density* | `OAI.MemoryPrecision.RadialMixture` |
| *raw cube map* | `OAI.MemoryPrecision.cubeRaw` |
| *real number value* | `ENNReal.toReal` |
| *regularization L1 convergence estimate* | `OAI.MemoryPrecision.JointL1Statement` |
| *restriction* | `MeasureTheory.Measure.restrict` |
| *row family* | `OAI.MemoryPrecision.Kernel.Rows` |
| *row-label reference measure* | `OAI.MemoryPrecision.MatrixLabelReference` |
| *scaled cube ball* | `OAI.MemoryPrecision.CubeBall` |
| *second projection* | `Prod.snd` |
| *space with null measurable sets* | `MeasureTheory.NullMeasurableSpace` |
| *sphere* | `Metric.sphere` |
| *sphere block step estimate* | `OAI.MemoryPrecision.CoefficientStepStatement` |
| *sphere block weight* | `OAI.MemoryPrecision.SphereBlock` |
| *sphere prior* | `OAI.MemoryPrecision.SpherePrior` |
| *sphere prior success estimate* | `OAI.MemoryPrecision.Kernel.SourceEllipsoidStatement` |
| *spherical ball mass bound* | `OAI.MemoryPrecision.SphereBallBound` |
| *spherical cube prior* | `OAI.MemoryPrecision.Kernel.CubePrior` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *subspace sigma-algebra* | `Subtype.instMeasurableSpace` |
| *subtype element* | `Subtype.mk` |
| *success probability* | `OAI.MemoryPrecision.Kernel.Policy.Success` |
| *support* | `MeasureTheory.Measure.support` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *tail* | `Fin.tail` |
| *tends to* | `Filter.Tendsto` |
| *transition law* | `OAI.MemoryPrecision.Kernel.Policy.transition` |
| *true* | `Bool.true` |
| *underlying element* | `Subtype.val` |
| *underlying inner product* | `InnerProductSpace.toInner` |
| *underlying set* | `SetLike.coe` |
| *uniform cube law* | `OAI.MemoryPrecision.CubeLaw` |
| *uniform sphere law* | `OAI.MemoryPrecision.Kernel.UniformSphere` |
| *unit ball volume* | `OAI.MemoryPrecision.UnitBallVolume` |
| *unit sphere* | `OAI.MemoryPrecision.Kernel.Sphere` |
| *vector* | `OAI.MemoryPrecision.Kernel.Vector` |
| *weighted block* | `OAI.MemoryPrecision.WeightedBlock` |
| *π* | `Real.pi` |
