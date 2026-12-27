# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the SubsphereCurrent readings](../SubsphereCurrent.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space* and a *Borel space*.

### Setting B

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *normed additive commutative group*. Assume that *inner product space*(ℝ, E). Assume that E and J are both *measurable spaces*. Let T ∈ ℕ. Let L be an element of *streaming learner*(E, J, T).

### Setting C

Let d, M and T be natural numbers. Let Ω be a type that is a *measurable space*. Let L be an element of *seeded learner*(d, M, T, Ω). Let ρ be an element of *measure*(Ω).

### Setting D

Let d, M and T be natural numbers. Let L be an element of *kernel learner*(d, M, T). Let s be a member of *unit sphere*(d). Let x be an element of *sample sequence*(d, T).

## *affine subsphere estimate*

By definition, *affine subsphere estimate* holds if and only if the following holds.

There is d₀ ∈ ℕ with the following property.

Let d ≥ d₀. Let k ∈ ℕ with ⌊(d + 1) / 2⌋ + 2 · k ≤ d. Let W ∈ ℝ with 1 ≤ W. Let J be a type in universe v. Assume that J is *finite*, *nonempty* and a *measurable space*. Assume that J is a *space with measurable singletons*.

Suppose that in ℝ, (the number of elements of J) ≤ W. Suppose that W<sup>1 / (⌊d / 8⌋ : ℝ)</sup> ≤ 2<sup>d</sup>.

Let ε ∈ ℝ.

Suppose that 0 < ε. Suppose that ε ≤ 1 / 10.

Let Ω be a type in universe u. Assume that Ω is a *measurable space*. Let ρ be an element of *measure*(Ω).

Suppose that ρ is *a probability measure*.

Let L be a function from Ω to *streaming learner*(*affine-estimate vector*(d), J, k · ⌊d / 16⌋).

Suppose that for almost every element ω of Ω under ρ, L(ω) *has measurable transitions* and for every element q of J, for almost every element y of *affine-estimate vector*(d) under *stream output law*(L(ω), q), ‖y‖ = 1.

Let ℓ ∈ ℕ with ℓ ≤ k. Let v be an element of J. Let n ≥ ⌊(d + 1) / 2⌋ + 2 · ℓ. Let A be an element of *subsphere*(d, n).

Then *integral of a nonnegative function*(*affine-estimate uniform sphere law*(the type ↥*subsphere direction*(A)) ⊗ (ρ ⊗ *Gaussian row law*(*affine-estimate vector*(d), ℓ · ⌊d / 16⌋)), ((z₁, z₂, z₃) ↦ *angular success probability*(*suffix learner*(L(z₂), (k − ℓ)₊ · ⌊d / 16⌋, ℓ · ⌊d / 16⌋, v), ε, *subsphere point*(A, z₁), z₃))) ≤ *extended positive part*((16 · (1000<sup>32</sup>)<sup>ℓ</sup> · ε / *subsphere radius*(A))<sup>2 · ⌊d / 32⌋</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L303) · `OAI.SubsphereCurrent.Affine.AllAffineFullEstimate`

## *dimension estimate*

By definition, *dimension estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 2 ≤ C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let j ∈ ℕ. Let m ∈ ℕ. Suppose that (↑d : ℝ) / 2 + 2 · (↑j : ℝ) ≤ (↑m : ℝ). Suppose that m ≤ d. Let η ∈ ℝ. Suppose that 0 < η. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Let P = *dimension-estimate uniform sphere law*(*dimension-estimate vector*(m)) ⊗ (ρ ⊗ *Gaussian row law*(*dimension-estimate vector*(m), j · ⌊d / 32⌋)). Suppose that ρ is *a probability measure*. Let L be a function from Ω to *streaming learner*(*dimension-estimate vector*(m), {0, …, (2<sup>d<sup>2</sup></sup>) − 1}, j · ⌊d / 32⌋). Suppose that for almost every element ω of Ω under ρ, L(ω) *has measurable transitions*. Suppose that (z ∈ (↥*dimension-estimate unit sphere*(*dimension-estimate vector*(m)) × (Ω × ({0, …, (j · ⌊d / 32⌋) − 1} → *dimension-estimate vector*(m)))) ↦ *Euclidean success probability*(L((the first component of (the second component of z))), η, (↑(the first component of z) : *dimension-estimate vector*(m)), (the second component of (the second component of z)))) is *almost everywhere measurable* with respect to P. Then *integral of a nonnegative function*(P, (z ∈ (↥*dimension-estimate unit sphere*(*dimension-estimate vector*(m)) × (Ω × ({0, …, (j · ⌊d / 32⌋) − 1} → *dimension-estimate vector*(m)))) ↦ *Euclidean success probability*(L((the first component of (the second component of z))), η, (↑(the first component of z) : *dimension-estimate vector*(m)), (the second component of (the second component of z))))) ≤ *extended positive part*((C<sup>j + 1</sup> · η)<sup>(↑d : ℝ) / 32</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L278) · `OAI.SubsphereCurrent.Fixed.DimensionEstimate`

## *explicit-constant lower bound*

By definition, *explicit-constant lower bound* holds if and only if the following holds.

Let M be a sequence of natural numbers.

Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ.

Then there is d₀ ∈ ℕ, depending only on M, with the following property.

Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ.

Suppose that 0 < ε. Suppose that ε ≤ 1 / 10.

Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω).

Suppose that ρ is *a probability measure*.

Let L be an element of *seeded learner*(d, M(d), T, Ω).

Suppose that L is *admissible* for the seed law ρ. Suppose that 2 / 3 ≤ *uniform-prior success probability*(L, ρ, ε) or (2 / 3 ≤ *success probability*(L, ρ, ε, s) for every member s of *unit sphere*(d)).

Then in ℝ, (2⁻¹)<sup>16</sup> · d · log_2(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L98) · `OAI.SubsphereCurrent.ExplicitPrecision`

## *radius-weighted block estimate*

By definition, *radius-weighted block estimate* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 1 ≤ C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let O = *extended positive part*(C<sup>d</sup>). All of the following hold:
  - Let W ∈ ℝ with 1 ≤ W. Let V be a finite type. Assume that V is *nonempty*. Suppose that in ℝ, (the number of elements of V) ≤ W. Let κ be a function from V and *observation block*(d, ⌊d / 16⌋) to [0, ∞]. Suppose that κ(v) is *measurable* for every element v of V. Suppose that (the sum of κ(v, obs) over all elements v of V) ≤ 1 for every element obs of *observation block*(d, ⌊d / 16⌋). Let g be a function from V and ↥*weighted-estimate unit sphere*(d) to [0, ∞]. Suppose that g(v) is *measurable* for every element v of V. Suppose that for every element v of V, g(v, s) ≤ 1 for every member s of *weighted-estimate unit sphere*(d). Let n ∈ ℕ. Suppose that in ℝ, d / 2 ≤ n. Suppose that n ≤ d. Then *radius-weighted subsphere norm*(d, n, *block input weight*(κ, g)) ≤ *extended positive part*(W)<sup>1 / (⌊d / 16⌋ : ℝ)</sup> · O · (the supremum of *radius-weighted subsphere norm*(d, (n − 2)₊, g(v)) over all element v of V).
  - Let n ∈ ℕ. Suppose that in ℝ, d / 2 ≤ n. Suppose that n ≤ d. Let π be an element of *measure*(the type ↥*weighted-estimate unit sphere*(d)). Suppose that π is *a probability measure*. Let ε ∈ ℝ. Suppose that 0 < ε. Then *radius-weighted subsphere norm*(d, n, *terminal input mass*(π, ε)) ≤ O · *extended positive part*(ε)<sup>(d : ℝ) / 16</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L185) · `OAI.SubsphereCurrent.Weighted.RadiusWeightedFullEstimate`

## *satisfies the beta-mixture comparison*

Let E be a finite-dimensional real inner product space. Let F = *dimension*(ℝ, E). Assume that E is a *measurable space* and a *Borel space*. Let K = *ambient uniform sphere law*(E).

By definition, E *satisfies the beta-mixture comparison* if and only if the following holds.

All of the following hold:
- Let V be an element of *submodule*(ℝ, E). Let N be an element of *submodule*(ℝ, E) with V ≤ N. Suppose that 1 ≤ *dimension*(ℝ, the type V). Suppose that *dimension*(ℝ, the type V) < *dimension*(ℝ, the type N). Suppose that *dimension*(ℝ, the type N) < F. Let e be a member of *sphere*(0, 1). Then *direction law*(V, N) ≤ (2<sup>F</sup>) • (K + *latitude law*(V, e, (*dimension*(ℝ, the type N) − *dimension*(ℝ, the type V)) / 2, (F − *dimension*(ℝ, the type N)) / 2)).
- Let N be an element of *submodule*(ℝ, E) with 1 ≤ *dimension*(ℝ, the type N). Then *direction law*(⊥, N) = K.
- Let V be an element of *submodule*(ℝ, E). Let t ∈ ℕ. Suppose that 1 ≤ F. Then *joint direction law*(V, ⊤, t) = (the product of copies of K indexed by {0, …, t − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L404) · `OAI.SubsphereCurrent.Mixture.MixtureEstimate`

## *success one-half lower bound*

By definition, *success one-half lower bound* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- Let M be a sequence of natural numbers. Suppose that (M(d) : ℝ) = o((d : ℝ)<sup>2</sup>) as d → ∞ in ℕ. Then there is d₀ ∈ ℕ, depending only on c and M, with the following property. Let d ≥ d₀. Let T ∈ ℕ. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let L be an element of *seeded learner*(d, M(d), T, Ω). Suppose that L is *admissible* for the seed law ρ. Suppose that 1 / 2 ≤ *uniform-prior success probability*(L, ρ, ε). Then in ℝ, c · d · log_2(1 / ε) ≤ T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L210) · `OAI.SubsphereCurrent.HalfPrecision`

## *subsphere*

Let d and n be natural numbers. Let space be an element of *submodule*(ℝ, *affine-estimate vector*(d)).

Suppose that *dimension*(ℝ, the type space) = n.

Let center be an element of *affine-estimate vector*(d).

Suppose that center ∈ *orthogonal complement*(space).

Let radius ∈ ℝ.

Suppose that 0 < radius. Suppose that ‖center‖<sup>2</sup> + radius<sup>2</sup> = 1.

Together, these make the element of *subsphere*(d, n) whose *subsphere direction* is space, whose *subsphere center* is center and whose *subsphere radius* is radius.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L125) · `OAI.SubsphereCurrent.Affine.Test`

## *subsphere point*

Let d and n be natural numbers. Let A be an element of *subsphere*(d, n). Let s be a member of *affine-estimate unit sphere*(the type ↥*subsphere direction*(A)).

By definition, *subsphere point*(A, s) = *subsphere center*(A) + (*subsphere radius*(A) • s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L134) · `OAI.SubsphereCurrent.Affine.Test.point`

## *subsphere radius*

*subsphere radius* is a field of *subsphere*: the entry of *subsphere* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L130) · `OAI.SubsphereCurrent.Affine.Test.radius` · field of `OAI.SubsphereCurrent.Affine.Test`

## *subsphere direction*

*subsphere direction* is a field of *subsphere*: the entry of *subsphere* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L126) · `OAI.SubsphereCurrent.Affine.Test.space` · field of `OAI.SubsphereCurrent.Affine.Test`

## *affine-estimate vector*

Let d ∈ ℕ.

By definition, elements of *affine-estimate vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L117) · `OAI.SubsphereCurrent.Affine.Vector`

## *affine-estimate uniform sphere law*

*Setting A.* Let σ = *surface measure*(*Lebesgue measure*).

Then *affine-estimate uniform sphere law*(E) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L120) · `OAI.SubsphereCurrent.Affine.sphereLaw`

## *dimension-estimate unit sphere*

Let E be a type that is a *normed additive commutative group*.

By definition, *dimension-estimate unit sphere*(E) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L230) · `OAI.SubsphereCurrent.Fixed.Sphere`

## *streaming learner*

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *measurable space*. Let T ∈ ℕ. Let initial be an element of *probability mass function*(J). Let transition be a sequence of functions from J and E × ℝ to *probability mass function*(J). Let output be a function from J to *measure*(E).

Suppose that output(q) is *a probability measure* for every element q of J.

Together, these make the element of *streaming learner*(E, J, T) whose *stream initial law* is initial, whose *stream transition law* is transition and whose *stream output law* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L241) · `OAI.SubsphereCurrent.Fixed.Stream`

## *has measurable transitions*

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *measurable space*. Let T ∈ ℕ. Let L be an element of *streaming learner*(E, J, T).

By definition, L *has measurable transitions* if and only if the following holds.

Let n ∈ ℕ. Let q and a be elements of J.

Then (obs ↦ *stream transition law*(L, n, q, obs)(a)) is *measurable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L267) · `OAI.SubsphereCurrent.Fixed.Stream.BorelRules`

## *angular success probability*

*Setting B.* Let ε ∈ ℝ. Let s be an element of E. Let x be a function from {0, …, T − 1} to E.

By definition, *angular success probability*(L, ε, s, x) = *estimate law*(L, s, x)((the set of elements y of E such that *arccos*(*inner product*(ℝ, y, s)) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L264) · `OAI.SubsphereCurrent.Fixed.Stream.angularSuccess`

## *Euclidean success probability*

*Setting B.* Let η ∈ ℝ. Let s be an element of E. Let x be a function from {0, …, T − 1} to E.

By definition, *Euclidean success probability*(L, η, s, x) = *estimate law*(L, s, x)((the set of elements y of E such that ‖y − s‖ ≤ η)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L261) · `OAI.SubsphereCurrent.Fixed.Stream.euclideanSuccess`

## *stream output law*

*stream output law* is a field of *streaming learner*: the entry of *streaming learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L244) · `OAI.SubsphereCurrent.Fixed.Stream.output` · field of `OAI.SubsphereCurrent.Fixed.Stream`

## *suffix learner*

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *measurable space*. Let T ∈ ℕ. Let L be an element of *streaming learner*(E, J, T). Let n and k be natural numbers. Let v be an element of J.

By definition, *suffix learner*(L, n, k, v) = *streaming learner with rules*(k, *point mass*(v), (t ↦ *stream transition law*(L, n + t)), *stream output law*(L), *proof that the output laws are probability laws*(L)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L270) · `OAI.SubsphereCurrent.Fixed.Stream.suffix`

## *dimension-estimate vector*

Let m ∈ ℕ.

By definition, elements of *dimension-estimate vector*(m) are vectors in ℝ<sup>m</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L229) · `OAI.SubsphereCurrent.Fixed.Vector`

## *Gaussian row law*

*Setting A.* Let T ∈ ℕ.

By definition, *Gaussian row law*(E, T) = (the product of copies of *standard Gaussian measure*(E) indexed by {0, …, T − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L237) · `OAI.SubsphereCurrent.Fixed.rowsLaw`

## *dimension-estimate uniform sphere law*

*Setting A.* Let σ = *surface measure*(*Lebesgue measure*).

Then *dimension-estimate uniform sphere law*(E) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L232) · `OAI.SubsphereCurrent.Fixed.sphereLaw`

## *joint direction law*

*Setting A.* Let V and N be elements of *submodule*(ℝ, E). Let t ∈ ℕ.

By definition, *joint direction law*(V, N, t) = *pushforward*((z ∈ (↥*orthogonal group*(the type ↥*orthogonal complement*(V)) × ({0, …, t − 1} → N)) ↦ (i ∈ {0, …, t − 1} ↦ *block isometry*(V, 1, (the first component of z))((*second projection*(z, i) : E)))), *Haar law on the orthogonal group*(the type ↥*orthogonal complement*(V)) ⊗ (the product of copies of *ambient uniform sphere law*(the type N) indexed by {0, …, t − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L390) · `OAI.SubsphereCurrent.Mixture.directionJointLaw`

## *direction law*

*Setting A.* Let V and N be elements of *submodule*(ℝ, E).

By definition, *direction law*(V, N) = *pushforward*((z ∈ (↥*orthogonal group*(the type ↥*orthogonal complement*(V)) × N) ↦ *block isometry*(V, 1, (the first component of z))((↑(the second component of z) : E))), *Haar law on the orthogonal group*(the type ↥*orthogonal complement*(V)) ⊗ *ambient uniform sphere law*(the type N)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L386) · `OAI.SubsphereCurrent.Mixture.directionLaw`

## *latitude law*

*Setting A.* Let V be an element of *submodule*(ℝ, E). Let e be a member of *sphere*(0, 1). Let a and delta be real numbers.

By definition, *latitude law*(V, e, a, delta) = *pushforward*(((z₁, z₂, z₃) ↦ *block isometry*(V, z₂, 1)((√(1 − z₁) • ↑↑e) + (√z₁ • ↑z₃))), *beta distribution*(a, delta) ⊗ (*Haar law on the orthogonal group*(the type V) ⊗ *ambient uniform sphere law*(the type ↥*latitude space*(V, e)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L398) · `OAI.SubsphereCurrent.Mixture.latitudeLaw`

## *seeded learner*

Let d, M and T be natural numbers. Let Ω be a type. Let rules be a function from Ω to *kernel learner*(d, M, T).

Together, these make the element of *seeded learner*(d, M, T, Ω) whose *learner at seed* is rules.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L70) · `OAI.SubsphereCurrent.SeededLearner`

## *admissible*

*Setting C.* Let P = ρ ⊗ *Gaussian sample law*(d, T).

By definition, L is *admissible* for the seed law ρ if and only if the following holds.

All of the following hold:
- For almost every element ω of Ω under ρ, *learner at seed*(L, ω) *has almost everywhere measurable transitions*.
- Let s be a member of *unit sphere*(d). Let ε ∈ ℝ. Then ((z₁, z₂) ↦ *conditional success probability*(*learner at seed*(L, z₁), ε, s, z₂)) is *almost everywhere measurable* with respect to P.
- (z ↦ *conditional success probability*(*learner at seed*(L, (the first component of (the second component of z))), ε, (the first component of z), (the second component of (the second component of z)))) is *almost everywhere measurable* with respect to *uniform sphere law*(d) ⊗ P for every ε ∈ ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L75) · `OAI.SubsphereCurrent.SeededLearner.Admissible`

## *success probability*

*Setting C.* Let ε ∈ ℝ. Let s be a member of *unit sphere*(d).

By definition, *success probability*(L, ρ, ε, s) = *integral of a nonnegative function*(ρ ⊗ *Gaussian sample law*(d, T), ((z₁, z₂) ↦ *conditional success probability*(*learner at seed*(L, z₁), ε, s, z₂))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L86) · `OAI.SubsphereCurrent.SeededLearner.success`

## *uniform-prior success probability*

*Setting C.* Let ε ∈ ℝ.

By definition, *uniform-prior success probability*(L, ρ, ε) = *integral of a nonnegative function*(*uniform sphere law*(d) ⊗ (ρ ⊗ *Gaussian sample law*(d, T)), ((z₁, z₂, z₃) ↦ *conditional success probability*(*learner at seed*(L, z₂), ε, z₁, z₃))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L91) · `OAI.SubsphereCurrent.SeededLearner.uniformSuccess`

## *unit sphere*

Let d ∈ ℕ.

By definition, *unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L11) · `OAI.SubsphereCurrent.UnitSphere`

## *observation block*

Let d and k be natural numbers.

By definition, elements of *observation block*(d, k) are pairs in *row family*(d, k) × ({0, …, k − 1} → ℝ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L148) · `OAI.SubsphereCurrent.Weighted.Observation`

## *weighted-estimate unit sphere*

Let d ∈ ℕ.

By definition, *weighted-estimate unit sphere*(d) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L146) · `OAI.SubsphereCurrent.Weighted.Sphere`

## *block input weight*

Let d and k be natural numbers. Let V be a finite type. Let κ be a function from V and *observation block*(d, k) to [0, ∞]. Let g be a function from V and ↥*weighted-estimate unit sphere*(d) to [0, ∞]. Let s be a member of *weighted-estimate unit sphere*(d).

By definition, *block input weight*(κ, g, s) = (∫⁻ element X of *row family*(d, k), (the sum of (κ(v, (X, (i ↦ *inner product*(ℝ, X(i), s)))) · g(v, s)) over all elements v of V) ∂(the product of copies of *standard Gaussian measure*(*weighted-estimate vector*(d)) indexed by {0, …, k − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L167) · `OAI.SubsphereCurrent.Weighted.blockInput`

## *radius-weighted subsphere norm*

Let d and n be natural numbers. Let g be a function from ↥*weighted-estimate unit sphere*(d) to [0, ∞].

By definition, *radius-weighted subsphere norm*(d, n, g) = (the supremum of (*extended positive part*(*subsphere radius*(A))<sup>(d : ℝ) / 16</sup> · (∫⁻ member s of *affine-estimate unit sphere*(the type ↥*subsphere direction*(A)), g(*point of the subsphere on the sphere*(A, s)) ∂*affine-estimate uniform sphere law*(the type ↥*subsphere direction*(A)))) over all element A of *subsphere*(d, n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L163) · `OAI.SubsphereCurrent.Weighted.norm`

## *terminal input mass*

Let d ∈ ℕ. Let π be an element of *measure*(the type ↥*weighted-estimate unit sphere*(d)). Let ε ∈ ℝ. Let s be a member of *weighted-estimate unit sphere*(d).

By definition, *terminal input mass*(π, ε, s) = π((the set of members u of *weighted-estimate unit sphere*(d) such that *arccos*(*inner product*(ℝ, (u : *weighted-estimate vector*(d)), (s : *weighted-estimate vector*(d)))) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L173) · `OAI.SubsphereCurrent.Weighted.terminalInput`

## *ambient uniform sphere law*

*Setting A.*

By definition, *ambient uniform sphere law*(E) = *pushforward*(*underlying element*, *normalized surface measure*(E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L339) · `OAI.SubsphereRegression.ambientSphereLaw`

## *affine-estimate unit sphere*

Let E be a type that is a *normed additive commutative group*.

By definition, *affine-estimate unit sphere*(E) = *sphere*(0, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L118) · `OAI.SubsphereCurrent.Affine.Sphere`

## *subsphere center*

*subsphere center* is a field of *subsphere*: the entry of *subsphere* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L128) · `OAI.SubsphereCurrent.Affine.Test.center` · field of `OAI.SubsphereCurrent.Affine.Test`

## *test mk*

*test mk* is the constructor of *subsphere*: the entry of *subsphere* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L125) · `OAI.SubsphereCurrent.Affine.Test.mk` · constructor of `OAI.SubsphereCurrent.Affine.Test`

## *estimate law*

*Setting B.* Let s be an element of E. Let x be a function from {0, …, T − 1} to E.

By definition, *estimate law*(L, s, x) = *mixture of measures*(*associated measure*(*stream state law*(L, s, x, T)), *stream output law*(L)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L258) · `OAI.SubsphereCurrent.Fixed.Stream.estimateLaw`

## *stream initial law*

*stream initial law* is a field of *streaming learner*: the entry of *streaming learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L242) · `OAI.SubsphereCurrent.Fixed.Stream.initial` · field of `OAI.SubsphereCurrent.Fixed.Stream`

## *streaming learner with rules*

*streaming learner with rules* is the constructor of *streaming learner*: the entry of *streaming learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L241) · `OAI.SubsphereCurrent.Fixed.Stream.mk` · constructor of `OAI.SubsphereCurrent.Fixed.Stream`

## *proof that the output laws are probability laws*

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *measurable space*. Let T ∈ ℕ. Let L be an element of *streaming learner*(E, J, T). Let q be an element of J.

Then *stream output law*(L, q) is *a probability measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L245) · `OAI.SubsphereCurrent.Fixed.Stream.output_probability` · field of `OAI.SubsphereCurrent.Fixed.Stream`

## *stream transition law*

*stream transition law* is a field of *streaming learner*: the entry of *streaming learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L243) · `OAI.SubsphereCurrent.Fixed.Stream.transition` · field of `OAI.SubsphereCurrent.Fixed.Stream`

## *kernel learner*

Let d, M and T be natural numbers. Let initial be an element of *probability mass function*(the type (Bool × *memory state*(M))). Let transition be a sequence of functions from *memory state*(M) and *vector*(d) × ℝ to *probability mass function*(the type (Bool × *memory state*(M))). Let output be a sequence of functions from *memory state*(M) to *measure*(the type ↥*unit sphere*(d)).

Suppose that for every t ∈ ℕ, output(t, q) is *a probability measure* for every element q of *memory state*(M).

Together, these make the element of *kernel learner*(d, M, T) whose *initial law* is initial, whose *transition law* is transition and whose *output law* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L25) · `OAI.SubsphereCurrent.KernelLearner`

## *has almost everywhere measurable transitions*

Let d, M and T be natural numbers. Let L be an element of *kernel learner*(d, M, T).

By definition, L *has almost everywhere measurable transitions* if and only if the following holds.

Let t ∈ ℕ. Let q be an element of *memory state*(M). Let dest be a pair in Bool × *memory state*(M).

Then (obs ↦ *transition law*(L, t, q, obs)(dest)) is *almost everywhere measurable* with respect to *observation reference measure*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L65) · `OAI.SubsphereCurrent.KernelLearner.CompletedRules`

## *conditional success probability*

Let d, M and T be natural numbers. Let L be an element of *kernel learner*(d, M, T). Let ε ∈ ℝ. Let s be a member of *unit sphere*(d). Let x be an element of *sample sequence*(d, T).

By definition, *conditional success probability*(L, ε, s, x) = *kernel-learner estimate law*(L, s, x)((the set of members u of *unit sphere*(d) such that *angular error*(s, u) ≤ ε)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L61) · `OAI.SubsphereCurrent.KernelLearner.conditionalSuccess`

## *orthogonal group*

Let E be a finite-dimensional real inner product space.

By definition, *orthogonal group*(E) = *unitary group*(*continuous linear map*(*identity ring homomorphism*(ℝ), E, E)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L349) · `OAI.SubsphereCurrent.Mixture.Orthogonal`

## *block isometry*

Let E be a finite-dimensional real inner product space. Let V be an element of *submodule*(ℝ, E). Let O = *orthogonal decomposition*(V). Let u be a member of *orthogonal group*(the type V). Let w be a member of *orthogonal group*(the type ↥*orthogonal complement*(V)).

By definition, *block isometry*(V, u, w) = *sequential composition of isometries*(*sequential composition of isometries*(O, *product isometry*(2, (*isometry of a unitary*)(u), (*isometry of a unitary*)(w))), *inverse isometry*(O)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L372) · `OAI.SubsphereCurrent.Mixture.blockIso`

## *latitude space*

Let E be a real inner product space. Let V be an element of *submodule*(ℝ, E). Let e be a member of *sphere*(0, 1).

By definition, *latitude space*(V, e) = *orthogonal complement*(*span*(ℝ, {((e : ↥V) : E)})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L395) · `OAI.SubsphereCurrent.Mixture.latitudeSpace`

## *Haar law on the orthogonal group*

Let E be a finite-dimensional real inner product space.

By definition, *Haar law on the orthogonal group*(E) = *normalized Haar measure*((the *compact sets with nonempty interior* whose *underlying compact set* is *compact set given by*(the universal set, *compactness proof of the orthogonal group*(E)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L361) · `OAI.SubsphereCurrent.Mixture.orthogonalLaw`

## *seeded learner mk*

*seeded learner mk* is the constructor of *seeded learner*: the entry of *seeded learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L70) · `OAI.SubsphereCurrent.SeededLearner.mk` · constructor of `OAI.SubsphereCurrent.SeededLearner`

## *learner at seed*

*learner at seed* is a field of *seeded learner*: the entry of *seeded learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L71) · `OAI.SubsphereCurrent.SeededLearner.rules` · field of `OAI.SubsphereCurrent.SeededLearner`

## *row family*

Let d and k be natural numbers.

By definition, elements of *row family*(d, k) are functions from {0, …, k − 1} to *weighted-estimate vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L147) · `OAI.SubsphereCurrent.Weighted.Rows`

## *weighted-estimate vector*

Let d ∈ ℕ.

By definition, elements of *weighted-estimate vector*(d) are elements of *affine-estimate vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L145) · `OAI.SubsphereCurrent.Weighted.Vector`

## *point of the subsphere on the sphere*

Let d and n be natural numbers. Let A be an element of *subsphere*(d, n). Let s be a member of *affine-estimate unit sphere*(the type ↥*subsphere direction*(A)).

By definition, *point of the subsphere on the sphere*(A, s) = *subtype element*(*subsphere point*(A, s), *proof that a subsphere point has norm one*(A, s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L150) · `OAI.SubsphereCurrent.Weighted.onTest`

## *Gaussian sample law*

Let d and T be natural numbers.

By definition, *Gaussian sample law*(d, T) = (the product of copies of *standard Gaussian measure*(*vector*(d)) indexed by {0, …, T − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L19) · `OAI.SubsphereCurrent.sampleLaw`

## *uniform sphere law*

Let d ∈ ℕ. Let σ = *surface measure*(*Lebesgue measure*).

Then *uniform sphere law*(d) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L15) · `OAI.SubsphereCurrent.uniformSphere`

## *normalized surface measure*

*Setting A.* Let σ = *surface measure*(*Lebesgue measure*).

Then *normalized surface measure*(E) = (σ(the universal set)⁻¹) • σ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L330) · `OAI.SubsphereRegression.sphereLaw`

## *stream state law*

Let E and J be types in universes u_1 and u_2, respectively. Assume that E is a *normed additive commutative group*. Assume that *inner product space*(ℝ, E). Assume that E is a *measurable space*. Let T ∈ ℕ. Let L be an element of *streaming learner*(E, J, T). Let s be an element of E. Let x be a function from {0, …, T − 1} to E.

All of the following hold:
- *stream state law*(L, s, x, 0) = *stream initial law*(L).
- *stream state law*(L, s, x, n + 1) = *mixture of mass functions*(*stream state law*(L, s, x, n), (q ↦ (*stream transition law*(L, n + 1, q, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s))) if n < T, and *point mass*(q) otherwise))) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L252) · `OAI.SubsphereCurrent.Fixed.Stream.run`

## *angular error*

Let d ∈ ℕ. Let s and u be members of *unit sphere*(d).

By definition, *angular error*(s, u) = *arccos*(*inner product*(ℝ, (u : *vector*(d)), (s : *vector*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L58) · `OAI.SubsphereCurrent.KernelLearner.angularError`

## *kernel-learner estimate law*

*Setting D.*

By definition, *kernel-learner estimate law*(L, s, x) = *mixture of measures*(*associated measure*(*terminal status law*(L, s, x)), ((a₁, a₂) ↦ *output law*(L, a₁, a₂))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L54) · `OAI.SubsphereCurrent.KernelLearner.estimateLaw`

## *initial law*

*initial law* is a field of *kernel learner*: the entry of *kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L26) · `OAI.SubsphereCurrent.KernelLearner.initial` · field of `OAI.SubsphereCurrent.KernelLearner`

## *kernel learner mk*

*kernel learner mk* is the constructor of *kernel learner*: the entry of *kernel learner* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L25) · `OAI.SubsphereCurrent.KernelLearner.mk` · constructor of `OAI.SubsphereCurrent.KernelLearner`

## *output law*

*output law* is a field of *kernel learner*: the entry of *kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L28) · `OAI.SubsphereCurrent.KernelLearner.output` · field of `OAI.SubsphereCurrent.KernelLearner`

## *transition law*

*transition law* is a field of *kernel learner*: the entry of *kernel learner* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L27) · `OAI.SubsphereCurrent.KernelLearner.transition` · field of `OAI.SubsphereCurrent.KernelLearner`

## *sample sequence*

Let d and T be natural numbers.

By definition, elements of *sample sequence*(d, T) are functions from {0, …, T − 1} to *vector*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L13) · `OAI.SubsphereCurrent.Samples`

## *memory state*

Let M ∈ ℕ.

By definition, elements of *memory state*(M) are elements of {0, …, (2<sup>M</sup>) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L12) · `OAI.SubsphereCurrent.State`

## *vector*

Let d ∈ ℕ.

By definition, elements of *vector*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L10) · `OAI.SubsphereCurrent.Vector`

## *observation reference measure*

Let d ∈ ℕ.

By definition, *observation reference measure*(d) = *standard Gaussian measure*(*vector*(d)) ⊗ *Lebesgue measure*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L22) · `OAI.SubsphereCurrent.observationReference`

## *terminal status law*

*Setting D.*

Then *terminal status law*(L, s, x) = *image mass function*((status ↦ ((T, q) if status = *left injection*(q), and done if status = *right injection*(done))), *kernel-learner status law*(L, s, x, T)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L47) · `OAI.SubsphereCurrent.KernelLearner.terminal`

## *kernel-learner status law*

*Setting D.*

All of the following hold:
- *kernel-learner status law*(L, s, x, 0) = *image mass function*(*tagged status*(M, 0), *initial law*(L)).
- *kernel-learner status law*(L, s, x, n + 1) = *mixture of mass functions*(*kernel-learner status law*(L, s, x, n), (status ↦ (*point mass*(*right injection*(done)) if status = *right injection*(done), and (*image mass function*(*tagged status*(M, n + 1), *transition law*(L, n + 1, q, (x(⟨n⟩), *inner product*(ℝ, x(⟨n⟩), s)))) if n < T, and *point mass*(*left injection*(q)) otherwise) if status = *left injection*(q)))) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L37) · `OAI.SubsphereCurrent.KernelLearner.run`

## *tagged status*

Let M and t be natural numbers. Let a be a pair in Bool × *memory state*(M).

By definition, *tagged status*(M, t, a) = (*right injection*((t, (the second component of a))) if (the first component of a) = *true*, and *left injection*((the second component of a)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L34) · `OAI.SubsphereCurrent.KernelLearner.tagged`

## Labels

| Label | Lean constant |
|---|---|
| *Borel space* | `BorelSpace` |
| *Euclidean success probability* | `OAI.SubsphereCurrent.Fixed.Stream.euclideanSuccess` |
| *Gaussian row law* | `OAI.SubsphereCurrent.Fixed.rowsLaw` |
| *Gaussian sample law* | `OAI.SubsphereCurrent.sampleLaw` |
| *Haar law on the orthogonal group* | `OAI.SubsphereCurrent.Mixture.orthogonalLaw` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *admissible* | `OAI.SubsphereCurrent.SeededLearner.Admissible` |
| *affine subsphere estimate* | `OAI.SubsphereCurrent.Affine.AllAffineFullEstimate` |
| *affine-estimate uniform sphere law* | `OAI.SubsphereCurrent.Affine.sphereLaw` |
| *affine-estimate unit sphere* | `OAI.SubsphereCurrent.Affine.Sphere` |
| *affine-estimate vector* | `OAI.SubsphereCurrent.Affine.Vector` |
| *almost everywhere measurable* | `AEMeasurable` |
| *ambient uniform sphere law* | `OAI.SubsphereRegression.ambientSphereLaw` |
| *angular error* | `OAI.SubsphereCurrent.KernelLearner.angularError` |
| *angular success probability* | `OAI.SubsphereCurrent.Fixed.Stream.angularSuccess` |
| *arccos* | `Real.arccos` |
| *associated measure* | `PMF.toMeasure` |
| *beta distribution* | `ProbabilityTheory.betaMeasure` |
| *block input weight* | `OAI.SubsphereCurrent.Weighted.blockInput` |
| *block isometry* | `OAI.SubsphereCurrent.Mixture.blockIso` |
| *compact set given by* | `TopologicalSpace.Compacts.mk` |
| *compact sets with nonempty interior* | `TopologicalSpace.PositiveCompacts` |
| *compactness proof of the orthogonal group* | `OAI.SubsphereCurrent.Mixture.orthogonalLaw._proof_4` |
| *conditional success probability* | `OAI.SubsphereCurrent.KernelLearner.conditionalSuccess` |
| *continuous linear map* | `ContinuousLinearMap` |
| *dimension* | `Module.finrank` |
| *dimension estimate* | `OAI.SubsphereCurrent.Fixed.DimensionEstimate` |
| *dimension-estimate uniform sphere law* | `OAI.SubsphereCurrent.Fixed.sphereLaw` |
| *dimension-estimate unit sphere* | `OAI.SubsphereCurrent.Fixed.Sphere` |
| *dimension-estimate vector* | `OAI.SubsphereCurrent.Fixed.Vector` |
| *direction law* | `OAI.SubsphereCurrent.Mixture.directionLaw` |
| *estimate law* | `OAI.SubsphereCurrent.Fixed.Stream.estimateLaw` |
| *explicit-constant lower bound* | `OAI.SubsphereCurrent.ExplicitPrecision` |
| *extended positive part* | `ENNReal.ofReal` |
| *finite* | `Fintype` |
| *has almost everywhere measurable transitions* | `OAI.SubsphereCurrent.KernelLearner.CompletedRules` |
| *has measurable transitions* | `OAI.SubsphereCurrent.Fixed.Stream.BorelRules` |
| *identity ring homomorphism* | `RingHom.id` |
| *image mass function* | `PMF.map` |
| *initial law* | `OAI.SubsphereCurrent.KernelLearner.initial` |
| *inner product* | `Inner.inner` |
| *inner product space* | `InnerProductSpace` |
| *integral of a nonnegative function* | `MeasureTheory.lintegral` |
| *inverse isometry* | `LinearIsometryEquiv.symm` |
| *isometry of a unitary* | `Unitary.linearIsometryEquiv` |
| *joint direction law* | `OAI.SubsphereCurrent.Mixture.directionJointLaw` |
| *kernel learner* | `OAI.SubsphereCurrent.KernelLearner` |
| *kernel learner mk* | `OAI.SubsphereCurrent.KernelLearner.mk` |
| *kernel-learner estimate law* | `OAI.SubsphereCurrent.KernelLearner.estimateLaw` |
| *kernel-learner status law* | `OAI.SubsphereCurrent.KernelLearner.run` |
| *latitude law* | `OAI.SubsphereCurrent.Mixture.latitudeLaw` |
| *latitude space* | `OAI.SubsphereCurrent.Mixture.latitudeSpace` |
| *learner at seed* | `OAI.SubsphereCurrent.SeededLearner.rules` |
| *left injection* | `Sum.inl` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *memory state* | `OAI.SubsphereCurrent.State` |
| *mixture of mass functions* | `PMF.bind` |
| *mixture of measures* | `MeasureTheory.Measure.bind` |
| *nonempty* | `Nonempty` |
| *normalized Haar measure* | `MeasureTheory.Measure.haarMeasure` |
| *normalized surface measure* | `OAI.SubsphereRegression.sphereLaw` |
| *normed additive commutative group* | `NormedAddCommGroup` |
| *observation block* | `OAI.SubsphereCurrent.Weighted.Observation` |
| *observation reference measure* | `OAI.SubsphereCurrent.observationReference` |
| *orthogonal complement* | `Submodule.orthogonal` |
| *orthogonal decomposition* | `Submodule.orthogonalDecomposition` |
| *orthogonal group* | `OAI.SubsphereCurrent.Mixture.Orthogonal` |
| *output law* | `OAI.SubsphereCurrent.KernelLearner.output` |
| *point mass* | `PMF.pure` |
| *point of the subsphere on the sphere* | `OAI.SubsphereCurrent.Weighted.onTest` |
| *probability mass function* | `PMF` |
| *product isometry* | `LinearIsometryEquiv.withLpProdCongr` |
| *proof that a subsphere point has norm one* | `OAI.SubsphereCurrent.Weighted.onTest._proof_1` |
| *proof that the output laws are probability laws* | `OAI.SubsphereCurrent.Fixed.Stream.output_probability` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *radius-weighted block estimate* | `OAI.SubsphereCurrent.Weighted.RadiusWeightedFullEstimate` |
| *radius-weighted subsphere norm* | `OAI.SubsphereCurrent.Weighted.norm` |
| *right injection* | `Sum.inr` |
| *row family* | `OAI.SubsphereCurrent.Weighted.Rows` |
| *sample sequence* | `OAI.SubsphereCurrent.Samples` |
| *satisfies the beta-mixture comparison* | `OAI.SubsphereCurrent.Mixture.MixtureEstimate` |
| *second projection* | `Prod.snd` |
| *seeded learner* | `OAI.SubsphereCurrent.SeededLearner` |
| *seeded learner mk* | `OAI.SubsphereCurrent.SeededLearner.mk` |
| *sequential composition of isometries* | `LinearIsometryEquiv.trans` |
| *space with measurable singletons* | `MeasurableSingletonClass` |
| *span* | `Submodule.span` |
| *sphere* | `Metric.sphere` |
| *standard Gaussian measure* | `ProbabilityTheory.stdGaussian` |
| *stream initial law* | `OAI.SubsphereCurrent.Fixed.Stream.initial` |
| *stream output law* | `OAI.SubsphereCurrent.Fixed.Stream.output` |
| *stream state law* | `OAI.SubsphereCurrent.Fixed.Stream.run` |
| *stream transition law* | `OAI.SubsphereCurrent.Fixed.Stream.transition` |
| *streaming learner* | `OAI.SubsphereCurrent.Fixed.Stream` |
| *streaming learner with rules* | `OAI.SubsphereCurrent.Fixed.Stream.mk` |
| *submodule* | `Submodule` |
| *subsphere* | `OAI.SubsphereCurrent.Affine.Test` |
| *subsphere center* | `OAI.SubsphereCurrent.Affine.Test.center` |
| *subsphere direction* | `OAI.SubsphereCurrent.Affine.Test.space` |
| *subsphere point* | `OAI.SubsphereCurrent.Affine.Test.point` |
| *subsphere radius* | `OAI.SubsphereCurrent.Affine.Test.radius` |
| *subtype element* | `Subtype.mk` |
| *success one-half lower bound* | `OAI.SubsphereCurrent.HalfPrecision` |
| *success probability* | `OAI.SubsphereCurrent.SeededLearner.success` |
| *suffix learner* | `OAI.SubsphereCurrent.Fixed.Stream.suffix` |
| *surface measure* | `MeasureTheory.Measure.toSphere` |
| *tagged status* | `OAI.SubsphereCurrent.KernelLearner.tagged` |
| *terminal input mass* | `OAI.SubsphereCurrent.Weighted.terminalInput` |
| *terminal status law* | `OAI.SubsphereCurrent.KernelLearner.terminal` |
| *test mk* | `OAI.SubsphereCurrent.Affine.Test.mk` |
| *transition law* | `OAI.SubsphereCurrent.KernelLearner.transition` |
| *true* | `Bool.true` |
| *underlying compact set* | `TopologicalSpace.PositiveCompacts.toCompacts` |
| *underlying element* | `Subtype.val` |
| *uniform sphere law* | `OAI.SubsphereCurrent.uniformSphere` |
| *uniform-prior success probability* | `OAI.SubsphereCurrent.SeededLearner.uniformSuccess` |
| *unit sphere* | `OAI.SubsphereCurrent.UnitSphere` |
| *unitary group* | `unitary` |
| *vector* | `OAI.SubsphereCurrent.Vector` |
| *weighted-estimate unit sphere* | `OAI.SubsphereCurrent.Weighted.Sphere` |
| *weighted-estimate vector* | `OAI.SubsphereCurrent.Weighted.Vector` |
