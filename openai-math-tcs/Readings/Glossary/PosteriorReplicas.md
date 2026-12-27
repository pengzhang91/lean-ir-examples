# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the PosteriorReplicas readings](../PosteriorReplicas.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω).

### Setting B

Let d, k and m be natural numbers. Let base be a *base law*. Let f be a function from *real vector*(d) to [0, ∞]. Let H be a function from *row family*(d, k) × *label vector*(k) × *replica tuple*(d, m) to [0, ∞].

### Setting C

Let d and k be natural numbers. Let base be a *base law*. Let f be a function from *real vector*(d) to [0, ∞]. Let A be an element of *row family*(d, k). Let y be an element of *label vector*(k).

### Setting D

Let d, M and T be natural numbers. Let K be an element of *kernel learner on completed observations*(d, M). Let s be a member of *unit sphere*(d). Let x be an element of *sample sequence*(d, T).

## *density form of the equal-label identity*

By definition, *density form of the equal-label identity* holds if and only if the following holds.

Let d, k and m be natural numbers.

Suppose that 1 ≤ k. Suppose that 1 ≤ m. Suppose that k + m ≤ (d − 2)₊.

Let base be a *base law*. Let f be a function from *real vector*(d) to [0, ∞].

Suppose that f is *measurable*. Suppose that there is L ∈ [0, ∞] such that L ≠ ⊤ and (f(x) ≤ L for every element x of *real vector*(d)).

Let ν = *measure with density*(*base measure*(base, d), f).

All of the following hold:
- (z ∈ (*row family*(d, k) × *label vector*(k)) ↦ *projected label density*(base, f, (the first component of z), (the second component of z))) is *measurable*.
- (z ∈ (*row family*(d, k) × *label vector*(k)) ↦ *ball-average density version*(ν, (the first component of z), (the second component of z))) is *measurable*.
- (z ∈ (*row family*(d, k) × *label vector*(k)) ↦ *Gaussian-smoothing density version*(ν, (the first component of z), (the second component of z))) is *measurable*.
- Let A be an element of *row family*(d, k). Suppose that A is *linearly independent* over (the type ℝ). Then *pushforward*(*observed labels*(A), ν) = *measure with density*(*Lebesgue measure*, *projected label density*(base, f, A)), *projected label density*(base, f, A) and *ball-average density version*(ν, A) are *eventually equal* along *almost-everywhere filter*(*Lebesgue measure*) and *projected label density*(base, f, A) and *Gaussian-smoothing density version*(ν, A) are *eventually equal* along *almost-everywhere filter*(*Lebesgue measure*).
- For almost every element u of *replica tuple*(d, m) under (the product of copies of ν indexed by {0, …, m}), *differences from the first replica*(u) is *linearly independent* over (the type ℝ) and for almost every function A from {0, …, k − 1} to *real vector*(d) under *constrained Gaussian row law*(k, u), A is *linearly independent* over (the type ℝ) and (*observed labels*(A, u(i)) = *observed labels*(A, u(0)) for every i ∈ {0, …, m}) and (if base = *spherical*, then ‖*lifted label*(A, *observed labels*(A, u(0)))‖ < 1) and 0 < *projected label density*(base, f, A, *observed labels*(A, u(0))) and *projected label density*(base, f, A, *observed labels*(A, u(0))) ≠ ⊤ and *projected label density*(base, f, A, *observed labels*(A, u(0))) = *ball-average density version*(ν, A, *observed labels*(A, u(0))) and *projected label density*(base, f, A, *observed labels*(A, u(0))) = *Gaussian-smoothing density version*(ν, A, *observed labels*(A, u(0))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L230) · `OAI.PosteriorReplicas.EqualLabelVersions`

## *distance comparison block bound*

By definition, *distance comparison block bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let p be an element of *measure*(*real vector*(d)). Assume that p is *a probability measure*. Let f be a function from *real vector*(d) to ℝ. Let b ∈ ℝ with 0 ≤ b. Suppose that f is *measurable*. Suppose that for every element x of *real vector*(d), 0 ≤ f(x) ≤ *exp*(b). Suppose that p = *measure with density*(*ambient uniform sphere law*(d), (x ↦ *extended positive part*(f(x)))). Let N ∈ ℕ. Assume that N is a *nonzero natural number*. Let κ be an element of *kernel*(*observed data*(d, ⌊d / 16⌋), {0, …, N − 1}). Let S = *signal-message law*(p, κ). Assume that κ *is a Markov kernel*. Then *conditional information*(*side-information law*(⌊d / 2⌋, S)) ≤ *extended positive part*(*message entropy*(S) / ⌊d / 8⌋ + C · (d + b / d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L181) · `OAI.PosteriorReplicas.DistanceReplicaBlock`

## *equal-label identity*

By definition, *equal-label identity* holds if and only if the following holds.

Let d, k and m be natural numbers.

Suppose that 1 ≤ k. Suppose that 1 ≤ m. Suppose that k + m ≤ (d − 2)₊.

Let base be a *base law*. Let f be a function from *real vector*(d) to [0, ∞].

Suppose that f is *measurable*. Suppose that there is L ∈ [0, ∞] such that L ≠ ⊤ and (f(x) ≤ L for every element x of *real vector*(d)).

All of the following hold:
- *left side of the equal-label identity*(base, f, (p ∈ (*row family*(d, k) × *label vector*(k) × *replica tuple*(d, m)) ↦ 1)) < ⊤.
- Let H be a function from *row family*(d, k) × *label vector*(k) × *replica tuple*(d, m) to [0, ∞]. Suppose that H is *measurable*. Then *left side of the equal-label identity*(base, f, H) = *right side of the equal-label identity*(base, f, H).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L173) · `OAI.PosteriorReplicas.EqualLabelMeasureIdentity`

## *Gaussian comparison block bound*

By definition, *Gaussian comparison block bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let k = 2 · ⌊d / 16⌋. Let t = k + 1. Let ℓ = 4 · k. Let p be an element of *measure*(*real vector*(d)). Assume that p is *a probability measure*. Let f be a function from *real vector*(d) to ℝ. Let L ∈ ℝ. Suppose that f is *measurable*. Suppose that for every element x of *real vector*(d), 0 ≤ f(x) ≤ L. Suppose that p = *measure with density*(*ambient uniform sphere law*(d), (x ↦ *extended positive part*(f(x)))). Let N ∈ ℕ. Assume that N is a *nonzero natural number*. Let κ be an element of *kernel*(*observed data*(d, k), {0, …, N − 1}). Let S = *signal-message law*(p, κ). Assume that κ *is a Markov kernel*. Then *conditional information*(*side-information law*(ℓ, S)) ≤ *extended positive part*(*message entropy*(S) / t + C · d + C · *natural logarithm*(2 + *natural logarithm*(L))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L78) · `OAI.PosteriorReplicas.GaussianReplicaBlock`

## *Haar comparison block bound*

By definition, *Haar comparison block bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d ≥ 64. Let V and W be natural numbers. Assume that V and W are both *nonzero natural numbers*. Let q be an element of *measure*(the type (*real vector*(d) × {0, …, V − 1})). Let Q = *Shannon entropy*(the *second marginal* of q). Assume that q is *a probability measure*. Suppose that the *first marginal* of q = *ambient uniform sphere law*(d). Let κ be an element of *kernel*(the type ({0, …, V − 1} × *observed data*(d, ⌊d / 16⌋)), {0, …, W − 1}). Let S = *signal-message law with state*(q, κ). Assume that κ *is a Markov kernel*. Then *conditional mutual information*(*Haar side-information law with state*(⌊d / 4⌋, S)) ≤ *extended positive part*(*conditional entropy of the message given the state*(S) / (⌊d / 16⌋ + 1) + C · d + *natural logarithm*(1 + C · d + Q) + C · (Q + *natural logarithm*(d)) / d<sup>2</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L302) · `OAI.PosteriorReplicas.HaarReplicaBlock`

## *incidence comparison block bound*

By definition, *incidence comparison block bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let p be an element of *measure*(*real vector*(d)). Assume that p is *a probability measure*. Let f be a function from *real vector*(d) to ℝ. Let F ∈ ℝ with 1 ≤ F. Suppose that f is *measurable*. Suppose that for every element x of *real vector*(d), 0 ≤ f(x) ≤ F. Suppose that p = *measure with density*(*ambient uniform sphere law*(d), (x ↦ *extended positive part*(f(x)))). Let N ∈ ℕ. Assume that N is a *nonzero natural number*. Let κ be an element of *kernel*(*observed data*(d, ⌊d / 16⌋), {0, …, N − 1}). Assume that κ *is a Markov kernel*. Then *conditional information*(*side-information law*(⌊d / 4⌋, *signal-message law*(p, κ))) ≤ *extended positive part*(*natural logarithm*(N) / ⌊d / 16⌋ + C · d + C · *natural logarithm*(1 + *natural logarithm*(F))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L204) · `OAI.PosteriorReplicas.IncidenceReplicaBlock`

## *memory-sample lower bound for joint kernel experiments*

By definition, *memory-sample lower bound for joint kernel experiments* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on c and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let E be an element of *joint kernel experiment*(d, M(d), T, Ω, ρ) with 2 / 3 ≤ *uniform-prior success probability*(E, ε). Then in ℝ, c · d · *natural logarithm*(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L425) · `OAI.PosteriorRegression.KernelSubquadraticMemory`

## *synthetic comparison block bound*

By definition, *synthetic comparison block bound* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let d ≥ 16. Let p be an element of *measure*(*real vector*(d)). Assume that p is *a probability measure*. Let f be a function from *real vector*(d) to ℝ. Let L ∈ ℝ with 1 ≤ L. Suppose that f is *measurable*. Suppose that for every element x of *real vector*(d), 0 ≤ f(x) ≤ L. Suppose that p = *measure with density*(*ambient uniform sphere law*(d), (x ↦ *extended positive part*(f(x)))). Let N ∈ ℕ. Assume that N is a *nonzero natural number*. Let z be a function from *observed data*(d, ⌊d / 8⌋) to {0, …, N − 1}. Suppose that z is *measurable*. Then *conditional information*(*side-information law*(⌊d / 2⌋, *signal-message law*(p, *deterministic kernel*(z)))) ≤ *extended positive part*(*natural logarithm*(N) / ⌊d / 8⌋ + C · (d + *natural logarithm*(1 + *natural logarithm*(L)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L192) · `OAI.PosteriorReplicas.SyntheticReplicaBlock`

## *joint kernel experiment*

*Setting A.* Let rules be a function from Ω to *kernel learner on completed observations*(d, M). Let outputKernel be an element of *kernel*(the type (Ω × ↥*unit sphere*(d) × *sample sequence*(d, T)), the type ↥*unit sphere*(d)).

Suppose that outputKernel *is a Markov kernel*. Suppose that for almost every element ω of Ω under ρ, for almost every pair z in ↥*unit sphere*(d) × *sample sequence*(d, T) under *uniform sphere law*(d) ⊗ *Gaussian sample law*(d, T), outputKernel((ω, z)) = *estimate law*(rules(ω), (the first component of z), (the second component of z)).

Together, these make the element of *joint kernel experiment*(d, M, T, Ω, ρ) whose *learner at seed* is rules and whose *output kernel* is outputKernel.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L403) · `OAI.PosteriorRegression.JointKernelExperiment`

## *uniform-prior success probability*

*Setting A.* Let E be an element of *joint kernel experiment*(d, M, T, Ω, ρ). Let ε ∈ ℝ.

By definition, *uniform-prior success probability*(E, ε) = *joint law*(E)((the set of pairs z in (Ω × ↥*unit sphere*(d) × *sample sequence*(d, T)) × ↥*unit sphere*(d) such that *angular error*((the first component of (the second component of (the first component of z))), (the second component of z)) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L419) · `OAI.PosteriorRegression.JointKernelExperiment.uniformSuccess`

## *base law*

All of the following hold:
- x ∈ [*spherical*, *Gaussian*] for every *base law* x.
- *spherical* ≠ *Gaussian*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L92) · `OAI.PosteriorReplicas.BaseLaw`

## *base measure*

Let d ∈ ℕ.

Then *base measure*(*spherical*, d) = *ambient uniform sphere law*(d) and *base measure*(*Gaussian*, d) = *standard Gaussian measure*(*real vector*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L97) · `OAI.PosteriorReplicas.BaseLaw.measure`

## *spherical*

*spherical* is a *base law*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L93) · `OAI.PosteriorReplicas.BaseLaw.spherical` · constructor of `OAI.PosteriorReplicas.BaseLaw`

## *observed data*

Let d and k be natural numbers.

By definition, elements of *observed data*(d, k) are pairs in *row family*(d, k) × *label vector*(k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L17) · `OAI.PosteriorReplicas.Data`

## *label vector*

Let k ∈ ℕ.

By definition, elements of *label vector*(k) are functions from {0, …, k − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L16) · `OAI.PosteriorReplicas.Labels`

## *row family*

Let d and k be natural numbers.

By definition, elements of *row family*(d, k) are functions from {0, …, k − 1} to *real vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L15) · `OAI.PosteriorReplicas.Rows`

## *replica tuple*

Let d and m be natural numbers.

By definition, elements of *replica tuple*(d, m) are functions from {0, …, m} to *real vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L18) · `OAI.PosteriorReplicas.Tuple`

## *real vector*

Let d ∈ ℕ.

By definition, elements of *real vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L14) · `OAI.PosteriorReplicas.Vec`

## *ball-average density version*

Let d and k be natural numbers. Let ν be an element of *measure*(*real vector*(d)). Let A be an element of *row family*(d, k). Let y be an element of *label vector*(k).

By definition, *ball-average density version*(ν, A, y) = *limit inferior*((n ∈ ℕ ↦ ((*Lebesgue measure*)((the set of elements v of *label vector*(k) such that *Euclidean label norm*(v) < ((n : ℝ) + 1)⁻¹))⁻¹) · ν((the set of elements x of *real vector*(d) such that *Euclidean label norm*(*observed labels*(A, x) − y) < ((n : ℝ) + 1)⁻¹))), *filter at infinity*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L217) · `OAI.PosteriorReplicas.ballDensityVersion`

## *conditional mutual information*

Let Z, X and Y be types in universes u_1, u_2 and u_3, respectively. Assume that Z, X and Y are all *measurable spaces*. Assume that X and Y are both *standard Borel spaces*. Assume that X and Y are *nonempty*. Let μ be an element of *measure*(the type (Z × X × Y)). Assume that μ *is a finite measure*.

By definition, *conditional mutual information*(μ) = *relative entropy*(μ, *composition product*(the *first marginal* of μ, *product kernel*(*first marginal kernel*(*conditional kernel*(μ)), *second marginal kernel*(*conditional kernel*(μ))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L258) · `OAI.PosteriorReplicas.cmi`

## *conditional information*

Let d, ℓ and N be natural numbers. Assume that N is a *nonzero natural number*. Let μ be an element of *measure*(the type (*observed data*(d, ℓ) × *real vector*(d) × {0, …, N − 1})). Assume that μ *is a finite measure*.

By definition, *conditional information*(μ) = *relative entropy*(μ, *composition product*(the *first marginal* of μ, *product kernel*(*first marginal kernel*(*conditional kernel*(μ)), *second marginal kernel*(*conditional kernel*(μ))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L74) · `OAI.PosteriorReplicas.conditionalInformation`

## *constrained Gaussian row law*

Let d, m and k be natural numbers. Let u be an element of *replica tuple*(d, m).

By definition, *constrained Gaussian row law*(k, u) = *pushforward*((A ↦ (i ↦ *orthogonal projection*(*orthogonal complement*(*span of differences*(u)))(A(i)))), *Gaussian row law*(d, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L156) · `OAI.PosteriorReplicas.constrainedRows`

## *differences from the first replica*

Let d and m be natural numbers. Let u be an element of *replica tuple*(d, m). Let i ∈ {0, …, m − 1}.

By definition, *differences from the first replica*(u, i) = u(*successor*(i)) − u(0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L147) · `OAI.PosteriorReplicas.differences`

## *left side of the equal-label identity*

*Setting B.*

By definition, *left side of the equal-label identity*(base, f, H) = (∫⁻ element A of *row family*(d, k), (∫⁻ element y of *label vector*(k), *projected label density*(base, f, A, y)<sup>m + 1</sup> · (∫⁻ function u from {0, …, m} to *real vector*(d), H((A, y, u)) ∂(the product of copies of *tilted fiber law*(base, f, A, y) indexed by {0, …, m})) ∂*Lebesgue measure*) ∂*Gaussian row law*(d, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L160) · `OAI.PosteriorReplicas.equalLabelLeft`

## *right side of the equal-label identity*

*Setting B.*

By definition, *right side of the equal-label identity*(base, f, H) = *extended positive part*((2 · *π*)<sup>−((k : ℝ) · (m : ℝ)) / 2</sup>) · (∫⁻ function u from {0, …, m} to *real vector*(d), (*extended positive part*(*difference Gram volume*(u))⁻¹)<sup>k</sup> · (∫⁻ element A of *row family*(d, k), H(((A, *observed labels*(A, u(0)), u) : (*row family*(d, k) × *label vector*(k) × *replica tuple*(d, m)))) ∂*constrained Gaussian row law*(k, u)) ∂(the product of copies of *measure with density*(*base measure*(base, d), f) indexed by {0, …, m})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L166) · `OAI.PosteriorReplicas.equalLabelRight`

## *Shannon entropy*

Let J be a finite type. Assume that J is a *measurable space*. Let μ be an element of *measure*(J).

By definition, *Shannon entropy*(μ) = (the sum of (−*real mass*(μ, {j}) · *natural logarithm*(*real mass*(μ, {j}))) over all elements j of J).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L263) · `OAI.PosteriorReplicas.finiteEntropy`

## *Gaussian-smoothing density version*

Let d and k be natural numbers. Let ν be an element of *measure*(*real vector*(d)). Let A be an element of *row family*(d, k). Let y be an element of *label vector*(k).

By definition, *Gaussian-smoothing density version*(ν, A, y) = *limit inferior*((n ∈ ℕ ↦ ∫⁻ element x of *real vector*(d), *extended positive part*((2 · *π* · (((n : ℝ) + 1)⁻¹)<sup>2</sup>)<sup>−(k : ℝ) / 2</sup> · *exp*(−(*Euclidean label norm*(*observed labels*(A, x) − y)<sup>2</sup>) / (2 · (((n : ℝ) + 1)⁻¹)<sup>2</sup>))) ∂ν), *filter at infinity*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L223) · `OAI.PosteriorReplicas.gaussianDensityVersion`

## *observed labels*

Let d and k be natural numbers. Let A be an element of *row family*(d, k). Let s be an element of *real vector*(d). Let i ∈ {0, …, k − 1}.

By definition, *observed labels*(A, s, i) = *inner product*(ℝ, A(i), s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L31) · `OAI.PosteriorReplicas.labels`

## *message entropy*

Let d and N be natural numbers. Let q be an element of *measure*(the type (*real vector*(d) × {0, …, N − 1})).

By definition, *message entropy*(q) = (the sum of (−*real mass*(the *second marginal* of q, {w}) · *natural logarithm*(*real mass*(the *second marginal* of q, {w}))) over all w ∈ {0, …, N − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L71) · `OAI.PosteriorReplicas.messageEntropy`

## *projected label density*

*Setting C.*

By definition, *projected label density*(base, f, A, y) = *base label density*(base, A, y) · *tilted fiber mass*(base, f, A, y).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L138) · `OAI.PosteriorReplicas.projectedDensity`

## *side-information law*

Let d, N and ℓ be natural numbers. Let q be an element of *measure*(the type (*real vector*(d) × {0, …, N − 1})).

By definition, *side-information law*(ℓ, q) = *pushforward*(((z₁, z₂, z₃) ↦ ((z₁, *observed labels*(z₁, z₂)), z₂, z₃)), *Gaussian row law*(d, ℓ) ⊗ q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L61) · `OAI.PosteriorReplicas.sideLaw`

## *signal-message law*

Let d, k and N be natural numbers. Let p be an element of *measure*(*real vector*(d)). Let κ be an element of *kernel*(*observed data*(d, k), {0, …, N − 1}).

By definition, *signal-message law*(p, κ) = *pushforward*((((z₁, z₂), z₃) ↦ (z₁, z₃)), *composition product*(p ⊗ *Gaussian row law*(d, k), *message kernel*(κ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L50) · `OAI.PosteriorReplicas.signalMessageLaw`

## *ambient uniform sphere law*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *ambient uniform sphere law*(d) = *pushforward*(*underlying element*, (σ(the universal set)⁻¹) • σ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L20) · `OAI.PosteriorReplicas.sphereLaw`

## *Haar side-information law with state*

Let d, V, W and ℓ be natural numbers. Let q be an element of *measure*(the type ((*real vector*(d) × {0, …, V − 1}) × {0, …, W − 1})).

By definition, *Haar side-information law with state*(ℓ, q) = *pushforward*(((z₁, (z₂, z₃), z₄) ↦ ((z₃, z₁, *observed labels*(z₁, z₂)), z₂, z₄)), *Haar row law*(d, ℓ) ⊗ q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L286) · `OAI.PosteriorReplicas.stateHaarSideLaw`

## *signal-message law with state*

Let d, k, V and W be natural numbers. Let q be an element of *measure*(the type (*real vector*(d) × {0, …, V − 1})). Let κ be an element of *kernel*(the type ({0, …, V − 1} × *observed data*(d, k)), {0, …, W − 1}).

By definition, *signal-message law with state*(q, κ) = *pushforward*((((z₁, z₂), z₃) ↦ (z₁, z₃)), *composition product*(q ⊗ *Gaussian row law*(d, k), *state message kernel*(κ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L275) · `OAI.PosteriorReplicas.stateMessageLaw`

## *conditional entropy of the message given the state*

Let d, V and W be natural numbers. Let q be an element of *measure*(the type ((*real vector*(d) × {0, …, V − 1}) × {0, …, W − 1})).

By definition, *conditional entropy of the message given the state*(q) = *Shannon entropy*(*pushforward*((((z₁, z₂), z₃) ↦ (z₂, z₃)), q)) − *Shannon entropy*(*pushforward*((z ↦ the second component of (the first component of z)), q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L298) · `OAI.PosteriorReplicas.terminalConditionalEntropy`

## *kernel learner on completed observations*

Let d and M be natural numbers. Let initial be an element of *measure*(*learner action*(M)).

Suppose that initial is *a probability measure*.

Let transition be a sequence of functions from *memory state*(M) to *kernel*(*completed observation space*(d), *learner action*(M)).

Suppose that for every t ∈ ℕ, transition(t, a) *is a Markov kernel* for every element a of *memory state*(M).

Let output be a sequence of functions from *memory state*(M) to *measure*(the type ↥*unit sphere*(d)).

Suppose that for every t ∈ ℕ, output(t, a) is *a probability measure* for every element a of *memory state*(M).

Together, these make the element of *kernel learner on completed observations*(d, M) whose *initial law* is initial, whose *transition kernel* is transition and whose *output law* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L362) · `OAI.PosteriorRegression.CompletedKernelLearner`

## *estimate law*

*Setting D.*

By definition, *estimate law*(K, s, x) = *mixture of measures*(*terminal status law*(K, s, x), ((a₁, a₂) ↦ *output law*(K, a₁, a₂))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L397) · `OAI.PosteriorRegression.CompletedKernelLearner.estimateLaw`

## *joint law*

*Setting A.* Let E be an element of *joint kernel experiment*(d, M, T, Ω, ρ).

By definition, *joint law*(E) = *composition product*(ρ ⊗ (*uniform sphere law*(d) ⊗ *Gaussian sample law*(d, T)), *output kernel*(E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L415) · `OAI.PosteriorRegression.JointKernelExperiment.law`

## *joint kernel experiment mk*

*joint kernel experiment mk* is the constructor of *joint kernel experiment*: the entry of *joint kernel experiment* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L403) · `OAI.PosteriorRegression.JointKernelExperiment.mk` · constructor of `OAI.PosteriorRegression.JointKernelExperiment`

## *output kernel*

*output kernel* is a field of *joint kernel experiment*: the entry of *joint kernel experiment* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L406) · `OAI.PosteriorRegression.JointKernelExperiment.outputKernel` · field of `OAI.PosteriorRegression.JointKernelExperiment`

## *learner at seed*

*learner at seed* is a field of *joint kernel experiment*: the entry of *joint kernel experiment* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L405) · `OAI.PosteriorRegression.JointKernelExperiment.rules` · field of `OAI.PosteriorRegression.JointKernelExperiment`

## *angular error*

Let d ∈ ℕ. Let s and ŝ be members of *unit sphere*(d).

By definition, *angular error*(s, ŝ) = *arccos*(*inner product*(ℝ, (ŝ : *vector*(d)), (s : *vector*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L346) · `OAI.PosteriorRegression.Learner.angularError`

## *sample sequence*

Let d and T be natural numbers.

By definition, elements of *sample sequence*(d, T) are functions from {0, …, T − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L330) · `OAI.PosteriorRegression.Samples`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L328) · `OAI.PosteriorRegression.UnitSphere`

## *Gaussian sample law*

Let d and T be natural numbers.

By definition, *Gaussian sample law*(d, T) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, T − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L336) · `OAI.PosteriorRegression.sampleLaw`

## *uniform sphere law*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *uniform sphere law*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L332) · `OAI.PosteriorRegression.uniformSphere`

## *Gaussian*

*Gaussian* is a *base law*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L94) · `OAI.PosteriorReplicas.BaseLaw.gaussian` · constructor of `OAI.PosteriorReplicas.BaseLaw`

## *difference Gram volume*

Let d and m be natural numbers. Let u be an element of *replica tuple*(d, m).

By definition, *difference Gram volume*(u) = √*determinant*(*Gram matrix*(ℝ, *differences from the first replica*(u))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L153) · `OAI.PosteriorReplicas.affineVolume`

## *base label density*

Let d and k be natural numbers. Let A be an element of *row family*(d, k). Let Q = *linearly independent*(ℝ, A). Let D = *determinant*(*row Gram matrix*(A)). Let y be an element of *label vector*(k). Let R = *lifted label*(A, y).

Then *base label density*(*Gaussian*, A, y) = (*extended positive part*((2 · *π*)<sup>−(k : ℝ) / 2</sup> · *exp*(−(‖R‖<sup>2</sup>) / 2) / √D) if Q holds, and 0 otherwise) and *base label density*(*spherical*, A, y) = ((*extended positive part*((*Gamma function*((d : ℝ) / 2) / (*π*<sup>(k : ℝ) / 2</sup> · *Gamma function*(((d : ℝ) − (k : ℝ)) / 2))) · (1 − ‖R‖<sup>2</sup>)<sup>((d : ℝ) − (k : ℝ) − 2) / 2</sup> / √D) if ‖R‖ < 1, and 0 otherwise) if Q holds, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L121) · `OAI.PosteriorReplicas.baseDensity`

## *span of differences*

Let d and m be natural numbers. Let u be an element of *replica tuple*(d, m).

By definition, *span of differences*(u) = *span*(ℝ, *range*(*differences from the first replica*(u))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L150) · `OAI.PosteriorReplicas.differenceSpan`

## *Gaussian row law*

Let d and k be natural numbers.

By definition, *Gaussian row law*(d, k) = (the product of copies of *standard Gaussian measure*(*real vector*(d)) indexed by {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L24) · `OAI.PosteriorReplicas.gaussianRows`

## *Haar row law*

Let d and ℓ be natural numbers.

By definition, *Haar row law*(d, ℓ) = *pushforward*(*Gram-Schmidt orthonormalization*(ℝ), *Gaussian row law*(d, ℓ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L255) · `OAI.PosteriorReplicas.haarRows`

## *Euclidean label norm*

Let k ∈ ℕ. Let y be an element of *label vector*(k).

By definition, *Euclidean label norm*(y) = ‖*Lp vector*(2, y)‖.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L215) · `OAI.PosteriorReplicas.labelNorm`

## *message kernel*

Let d, k and N be natural numbers. Let κ be an element of *kernel*(*observed data*(d, k), {0, …, N − 1}).

By definition, *message kernel*(κ) = *kernel precomposition*(κ, ((z₁, z₂) ↦ (z₂, *observed labels*(z₂, z₁))), *measurability proof of the message map*(d, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L39) · `OAI.PosteriorReplicas.messageKernel`

## *row Gram matrix*

Let d and k be natural numbers. Let A be an element of *row family*(d, k). Let i and j be elements of {0, …, k − 1}.

By definition, *row Gram matrix*(A, i, j) = *inner product*(ℝ, A(i), A(j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L102) · `OAI.PosteriorReplicas.rowGram`

## *state message kernel*

Let d, k, V and W be natural numbers. Let κ be an element of *kernel*(the type ({0, …, V − 1} × *observed data*(d, k)), {0, …, W − 1}).

By definition, *state message kernel*(κ) = *kernel precomposition*(κ, (((z₁, z₂), z₃) ↦ (z₂, z₃, *observed labels*(z₃, z₁))), *measurability proof of the state message map*(d, k, V)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L266) · `OAI.PosteriorReplicas.stateMessageKernel`

## *tilted fiber mass*

*Setting C.*

By definition, *tilted fiber mass*(base, f, A, y) = (∫⁻ element x of *real vector*(d), f(x) ∂*base fiber law*(base, A, y)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L134) · `OAI.PosteriorReplicas.tiltMass`

## *tilted fiber law*

*Setting C.* Let Q = *tilted fiber mass*(base, f, A, y).

By definition, *tilted fiber law*(base, f, A, y) = (*Dirac measure*(0) if Q = 0, and (Q⁻¹) • *measure with density*(*base fiber law*(base, A, y), f) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L142) · `OAI.PosteriorReplicas.tiltedFiber`

## *initial law*

*initial law* is a field of *kernel learner on completed observations*: the entry of *kernel learner on completed observations* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L363) · `OAI.PosteriorRegression.CompletedKernelLearner.initial` · field of `OAI.PosteriorRegression.CompletedKernelLearner`

## *completed kernel learner mk*

*completed kernel learner mk* is the constructor of *kernel learner on completed observations*: the entry of *kernel learner on completed observations* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L362) · `OAI.PosteriorRegression.CompletedKernelLearner.mk` · constructor of `OAI.PosteriorRegression.CompletedKernelLearner`

## *output law*

*output law* is a field of *kernel learner on completed observations*: the entry of *kernel learner on completed observations* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L367) · `OAI.PosteriorRegression.CompletedKernelLearner.output` · field of `OAI.PosteriorRegression.CompletedKernelLearner`

## *terminal status law*

*Setting D.*

By definition, *terminal status law*(K, s, x) = *pushforward*(*stopping step and state*(T), *run law*(K, s, x, T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L393) · `OAI.PosteriorRegression.CompletedKernelLearner.terminalLaw`

## *transition kernel*

*transition kernel* is a field of *kernel learner on completed observations*: the entry of *kernel learner on completed observations* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L365) · `OAI.PosteriorRegression.CompletedKernelLearner.transition` · field of `OAI.PosteriorRegression.CompletedKernelLearner`

## *completed observation space*

Let d ∈ ℕ.

By definition, elements of *completed observation space*(d) are elements of *space with null measurable sets*(the type (*vector*(d) × ℝ), *observation reference measure*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L359) · `OAI.PosteriorRegression.CompletedObservation`

## *learner action*

Let M ∈ ℕ.

By definition, elements of *learner action*(M) are pairs in Bool × *memory state*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L360) · `OAI.PosteriorRegression.Destination`

## *memory state*

Let M ∈ ℕ.

By definition, elements of *memory state*(M) are elements of {0, …, (2<sup>M</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L329) · `OAI.PosteriorRegression.State`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L327) · `OAI.PosteriorRegression.Vector`

## *base fiber law*

Let d and k be natural numbers. Let S = *standard Gaussian measure*(*real vector*(d)). Let A be an element of *row family*(d, k). Let y be an element of *label vector*(k). Let Q = *lifted label*(A, y).

Then *base fiber law*(*Gaussian*, A, y) = *pushforward*((x ↦ Q + *null-space component*(A, x)), S) and *base fiber law*(*spherical*, A, y) = *pushforward*((x ↦ Q + ((√(1 − ‖Q‖<sup>2</sup>) / ‖*null-space component*(A, x)‖) • *null-space component*(A, x))), S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L111) · `OAI.PosteriorReplicas.baseFiber`

## *stopping step and state*

Let M and T be natural numbers.

All of the following hold:
- *stopping step and state*(T, *left injection*(a)) = (T, a) for every element a of *memory state*(M).
- *stopping step and state*(T, *right injection*(done)) = done for every pair done in ℕ × *memory state*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L378) · `OAI.PosteriorRegression.CompletedKernelLearner.finishState`

## *run law*

*Setting D.*

All of the following hold:
- *run law*(K, s, x, 0) = *pushforward*(*status after an action*(0), *initial law*(K)).
- *run law*(K, s, x, n + 1) = (*mixture of measures*(*run law*(K, s, x, n), *one-step law*(K, s, x, ⟨n⟩)) if n < T, and *run law*(K, s, x, n) otherwise) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L387) · `OAI.PosteriorRegression.CompletedKernelLearner.runMeasure`

## *observation reference measure*

Let d ∈ ℕ.

By definition, *observation reference measure*(d) = *standard Gaussian measure*(*vector*(d)) ⊗ *Lebesgue measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L339) · `OAI.PosteriorRegression.observationReference`

## *null-space component*

Let d and k be natural numbers. Let A be an element of *row family*(d, k). Let x be an element of *real vector*(d).

By definition, *null-space component*(A, x) = x − *lifted label*(A, *observed labels*(A, x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L108) · `OAI.PosteriorReplicas.kernelComponent`

## *status after an action*

Let M and n be natural numbers. Let v be an element of *learner action*(M).

By definition, *status after an action*(n, v) = (*right injection*((n, (the second component of v))) if (the first component of v) = *true*, and *left injection*((the second component of v)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L375) · `OAI.PosteriorRegression.CompletedKernelLearner.destStatus`

## *one-step law*

*Setting D.* Let i ∈ {0, …, T − 1}.

All of the following hold:
- *one-step law*(K, s, x, i, *right injection*(done)) = *Dirac measure*(*right injection*(done)) for every pair done in ℕ × *memory state*(M).
- *one-step law*(K, s, x, i, *left injection*(a)) = *pushforward*(*status after an action*(i + 1), *transition kernel*(K, i + 1, a)((x(i), *inner product*(ℝ, x(i), s)))) for every element a of *memory state*(M).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L382) · `OAI.PosteriorRegression.CompletedKernelLearner.stepMeasure`

## Labels without a checked definition

- *lifted label* `OAI.PosteriorReplicas.liftLabel`: no reading yet (ValueError: ⁻¹ on Matrix is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Dirac measure* | `MeasureTheory.Measure.dirac` |
| *Euclidean label norm* | `OAI.PosteriorReplicas.labelNorm` |
| *Gamma function* | `Real.Gamma` |
| *Gaussian* | `OAI.PosteriorReplicas.BaseLaw.gaussian` |
| *Gaussian comparison block bound* | `OAI.PosteriorReplicas.GaussianReplicaBlock` |
| *Gaussian row law* | `OAI.PosteriorReplicas.gaussianRows` |
| *Gaussian sample law* | `OAI.PosteriorRegression.sampleLaw` |
| *Gaussian-smoothing density version* | `OAI.PosteriorReplicas.gaussianDensityVersion` |
| *Gram matrix* | `Matrix.gram` |
| *Gram-Schmidt orthonormalization* | `InnerProductSpace.gramSchmidtNormed` |
| *Haar comparison block bound* | `OAI.PosteriorReplicas.HaarReplicaBlock` |
| *Haar row law* | `OAI.PosteriorReplicas.haarRows` |
| *Haar side-information law with state* | `OAI.PosteriorReplicas.stateHaarSideLaw` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *Lp vector* | `WithLp.toLp` |
| *Shannon entropy* | `OAI.PosteriorReplicas.finiteEntropy` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *almost-everywhere filter* | `MeasureTheory.ae` |
| *ambient uniform sphere law* | `OAI.PosteriorReplicas.sphereLaw` |
| *angular error* | `OAI.PosteriorRegression.Learner.angularError` |
| *arccos* | `Real.arccos` |
| *ball-average density version* | `OAI.PosteriorReplicas.ballDensityVersion` |
| *base fiber law* | `OAI.PosteriorReplicas.baseFiber` |
| *base label density* | `OAI.PosteriorReplicas.baseDensity` |
| *base law* | `OAI.PosteriorReplicas.BaseLaw` |
| *base measure* | `OAI.PosteriorReplicas.BaseLaw.measure` |
| *completed kernel learner mk* | `OAI.PosteriorRegression.CompletedKernelLearner.mk` |
| *completed observation space* | `OAI.PosteriorRegression.CompletedObservation` |
| *composition product* | `MeasureTheory.Measure.compProd` |
| *conditional entropy of the message given the state* | `OAI.PosteriorReplicas.terminalConditionalEntropy` |
| *conditional information* | `OAI.PosteriorReplicas.conditionalInformation` |
| *conditional kernel* | `MeasureTheory.Measure.condKernel` |
| *conditional mutual information* | `OAI.PosteriorReplicas.cmi` |
| *constrained Gaussian row law* | `OAI.PosteriorReplicas.constrainedRows` |
| *density form of the equal-label identity* | `OAI.PosteriorReplicas.EqualLabelVersions` |
| *determinant* | `Matrix.det` |
| *deterministic kernel* | `ProbabilityTheory.Kernel.deterministic` |
| *difference Gram volume* | `OAI.PosteriorReplicas.affineVolume` |
| *differences from the first replica* | `OAI.PosteriorReplicas.differences` |
| *distance comparison block bound* | `OAI.PosteriorReplicas.DistanceReplicaBlock` |
| *equal-label identity* | `OAI.PosteriorReplicas.EqualLabelMeasureIdentity` |
| *estimate law* | `OAI.PosteriorRegression.CompletedKernelLearner.estimateLaw` |
| *eventually equal* | `Filter.EventuallyEq` |
| *exp* | `Real.exp` |
| *extended positive part* | `ENNReal.ofReal` |
| *filter at infinity* | `Filter.atTop` |
| *first marginal* | `MeasureTheory.Measure.fst` |
| *first marginal kernel* | `ProbabilityTheory.Kernel.fst` |
| *incidence comparison block bound* | `OAI.PosteriorReplicas.IncidenceReplicaBlock` |
| *initial law* | `OAI.PosteriorRegression.CompletedKernelLearner.initial` |
| *inner product* | `Inner.inner` |
| *is a Markov kernel* | `ProbabilityTheory.IsMarkovKernel` |
| *is a finite measure* | `MeasureTheory.IsFiniteMeasure` |
| *joint kernel experiment* | `OAI.PosteriorRegression.JointKernelExperiment` |
| *joint kernel experiment mk* | `OAI.PosteriorRegression.JointKernelExperiment.mk` |
| *joint law* | `OAI.PosteriorRegression.JointKernelExperiment.law` |
| *kernel* | `ProbabilityTheory.Kernel` |
| *kernel learner on completed observations* | `OAI.PosteriorRegression.CompletedKernelLearner` |
| *kernel precomposition* | `ProbabilityTheory.Kernel.comap` |
| *label vector* | `OAI.PosteriorReplicas.Labels` |
| *learner action* | `OAI.PosteriorRegression.Destination` |
| *learner at seed* | `OAI.PosteriorRegression.JointKernelExperiment.rules` |
| *left injection* | `Sum.inl` |
| *left side of the equal-label identity* | `OAI.PosteriorReplicas.equalLabelLeft` |
| *lifted label* | `OAI.PosteriorReplicas.liftLabel` |
| *limit inferior* | `Filter.liminf` |
| *linearly independent* | `LinearIndependent` |
| *measurability proof of the message map* | `OAI.PosteriorReplicas.messageKernel._proof_1` |
| *measurability proof of the state message map* | `OAI.PosteriorReplicas.stateMessageKernel._proof_1` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *memory state* | `OAI.PosteriorRegression.State` |
| *memory-sample lower bound for joint kernel experiments* | `OAI.PosteriorRegression.KernelSubquadraticMemory` |
| *message entropy* | `OAI.PosteriorReplicas.messageEntropy` |
| *message kernel* | `OAI.PosteriorReplicas.messageKernel` |
| *mixture of measures* | `MeasureTheory.Measure.bind` |
| *natural logarithm* | `Real.log` |
| *nonempty* | `Nonempty` |
| *nonzero natural number* | `NeZero` |
| *null-space component* | `OAI.PosteriorReplicas.kernelComponent` |
| *observation reference measure* | `OAI.PosteriorRegression.observationReference` |
| *observed data* | `OAI.PosteriorReplicas.Data` |
| *observed labels* | `OAI.PosteriorReplicas.labels` |
| *one-step law* | `OAI.PosteriorRegression.CompletedKernelLearner.stepMeasure` |
| *orthogonal complement* | `Submodule.orthogonal` |
| *orthogonal projection* | `Submodule.starProjection` |
| *output kernel* | `OAI.PosteriorRegression.JointKernelExperiment.outputKernel` |
| *output law* | `OAI.PosteriorRegression.CompletedKernelLearner.output` |
| *product kernel* | `ProbabilityTheory.Kernel.prod` |
| *projected label density* | `OAI.PosteriorReplicas.projectedDensity` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *range* | `Set.range` |
| *real mass* | `MeasureTheory.Measure.real` |
| *real vector* | `OAI.PosteriorReplicas.Vec` |
| *relative entropy* | `InformationTheory.klDiv` |
| *replica tuple* | `OAI.PosteriorReplicas.Tuple` |
| *right injection* | `Sum.inr` |
| *right side of the equal-label identity* | `OAI.PosteriorReplicas.equalLabelRight` |
| *row Gram matrix* | `OAI.PosteriorReplicas.rowGram` |
| *row family* | `OAI.PosteriorReplicas.Rows` |
| *run law* | `OAI.PosteriorRegression.CompletedKernelLearner.runMeasure` |
| *sample sequence* | `OAI.PosteriorRegression.Samples` |
| *second marginal* | `MeasureTheory.Measure.snd` |
| *second marginal kernel* | `ProbabilityTheory.Kernel.snd` |
| *side-information law* | `OAI.PosteriorReplicas.sideLaw` |
| *signal-message law* | `OAI.PosteriorReplicas.signalMessageLaw` |
| *signal-message law with state* | `OAI.PosteriorReplicas.stateMessageLaw` |
| *space with null measurable sets* | `MeasureTheory.NullMeasurableSpace` |
| *span* | `Submodule.span` |
| *span of differences* | `OAI.PosteriorReplicas.differenceSpan` |
| *sphere* | `Metric.sphere` |
| *spherical* | `OAI.PosteriorReplicas.BaseLaw.spherical` |
| *standard Borel space* | `StandardBorelSpace` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *state message kernel* | `OAI.PosteriorReplicas.stateMessageKernel` |
| *status after an action* | `OAI.PosteriorRegression.CompletedKernelLearner.destStatus` |
| *stopping step and state* | `OAI.PosteriorRegression.CompletedKernelLearner.finishState` |
| *successor* | `Fin.succ` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *synthetic comparison block bound* | `OAI.PosteriorReplicas.SyntheticReplicaBlock` |
| *terminal status law* | `OAI.PosteriorRegression.CompletedKernelLearner.terminalLaw` |
| *tilted fiber law* | `OAI.PosteriorReplicas.tiltedFiber` |
| *tilted fiber mass* | `OAI.PosteriorReplicas.tiltMass` |
| *transition kernel* | `OAI.PosteriorRegression.CompletedKernelLearner.transition` |
| *true* | `Bool.true` |
| *underlying element* | `Subtype.val` |
| *uniform sphere law* | `OAI.PosteriorRegression.uniformSphere` |
| *uniform-prior success probability* | `OAI.PosteriorRegression.JointKernelExperiment.uniformSuccess` |
| *unit sphere* | `OAI.PosteriorRegression.UnitSphere` |
| *vector* | `OAI.PosteriorRegression.Vector` |
| *π* | `Real.pi` |
