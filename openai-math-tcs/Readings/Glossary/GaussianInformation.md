# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the GaussianInformation readings](../GaussianInformation.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let d ∈ ℕ. Let ν be an element of *measure*(*potential ambient space*(d)).

### Setting B

Let d and N be natural numbers. Let μ be an element of *measure*(the type (*potential ambient space*(d) × {0, …, N − 1})).

### Setting C

Let n, N and t be natural numbers. Let rules be an element of *rule sequence*(n, N, t).

### Setting D

Let n, N and t be natural numbers. Let Q be an element of *disclosure*(n, N, t). Let zw be a pair in *coordinate vector*(n) × *message history*(N, t).

## *coercivity statement*

By definition, *coercivity statement* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let S = *uniform sphere probability*(d). All of the following hold:
  - Let ν be an element of *measure*(*potential ambient space*(d)). Suppose that ν is *a probability measure*. Suppose that ν *has bounded density*. Then (1 / 2) · (the *real number value* of *relative entropy*(ν, S)) − C · d ≤ *potential functional*(ν).
  - *potential functional*(S) ≤ 2 · ⌊d / 16⌋ · *natural logarithm*(2).
  - Let q ∈ ℕ. Let w be a function from {0, …, q − 1} to ℝ. Suppose that 0 ≤ w(i) for every i ∈ {0, …, q − 1}. Suppose that (the sum of w(i) over all i ∈ {0, …, q − 1}) = 1. Let ν be a function from {0, …, q − 1} to *measure*(*potential ambient space*(d)). Suppose that ν(i) is *a probability measure* for every i ∈ {0, …, q − 1}. Suppose that ν(i) *has bounded density* for every i ∈ {0, …, q − 1}. Then *potential functional*((the sum of (*extended positive part*(w(i)) • ν(i)) over all i ∈ {0, …, q − 1})) ≤ (the sum of (w(i) · *potential functional*(ν(i))) over all i ∈ {0, …, q − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L184) · `OAI.KernelPotential.CoercivityStatement`

## *drift statement*

By definition, *drift statement* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let N ≥ 1 with *natural logarithm*(N) ≤ d<sup>2</sup>. Let μ be an element of *measure*(the type (*potential ambient space*(d) × {0, …, N − 1})). Suppose that μ is *a probability measure*. Suppose that *pushforward*(*first projection*, μ) = *uniform sphere probability*(d). Let rule be an element of *potential block rule*(d, N). Then *average potential functional*(*outgoing law*(μ, rule)) ≤ *average potential functional*(μ) + C · d.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L194) · `OAI.KernelPotential.DriftStatement`

## *inverse volume statement*

By definition, *inverse volume statement* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There is d₀ ∈ ℕ, depending only on C, with the following property. Let d ≥ d₀. Let ν be an element of *measure*(*volume ambient space*(d)). Suppose that ν is *a probability measure*. Suppose that ν *satisfies the ball bound*. Let u be an element of *volume ambient space*(d). Then (∫⁻ function z from {0, …, ⌊d / 100⌋ − 1} to *volume ambient space*(d), *inverse volume*(u, z) ∂(the product of copies of ν indexed by {0, …, ⌊d / 100⌋ − 1})) ≤ *extended positive part*(*exp*(C · d · ⌊d / 100⌋)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L133) · `OAI.AllScaleInverseVolume.InverseVolumeStatement`

## *repeated localization bound*

By definition, *repeated localization bound* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- There is n₀ ∈ ℕ, depending only on c, with the following property. Let C₀ ∈ ℝ. Suppose that 0 < C₀. Then there is C ∈ ℝ with the following properties:
  - 0 < C.
  - Let n, N and t be natural numbers. Suppose that n₀ ≤ n. Suppose that 1 ≤ N. Let rules be an element of *rule sequence*(n, N, t). Suppose that in ℝ, (2 / ⌊n / 8⌋ + *exp*(−c · ⌊n / 16⌋)) · *natural logarithm*(N) ≤ C₀ · (n + 1). Then there is an element Q of *disclosure*(n, N, t) such that Q *is a valid disclosure* and the *mutual information* of *augmented law*(rules, Q) ≤ *extended positive part*(C · ((n : ℝ) + 1) · (t : ℝ)) and *integral*(*experiment law*(rules), (zw ∈ (*coordinate vector*(n) × *message history*(N, t)) ↦ (*final localization level*(Q, zw) : ℝ))) ≤ C · (t : ℝ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L96) · `OAI.RepeatedLocalization.MainStatement`

## *volume ambient space*

Let d ∈ ℕ.

By definition, elements of *volume ambient space*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L115) · `OAI.AllScaleInverseVolume.Ambient`

## *satisfies the ball bound*

Let d ∈ ℕ. Let ν be an element of *measure*(*volume ambient space*(d)).

By definition, ν *satisfies the ball bound* if and only if the following holds.

Let x be an element of *volume ambient space*(d). Let r ∈ ℝ.

Suppose that 0 < r.

Then ν(*open ball*(x, r)) ≤ *extended positive part*(r<sup>((d : ℝ) − 1) / 2</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L130) · `OAI.AllScaleInverseVolume.BallBound`

## *inverse volume*

Let d ∈ ℕ. Let u be an element of *volume ambient space*(d). Let z be a function from {0, …, ⌊d / 100⌋ − 1} to *volume ambient space*(d).

By definition, *inverse volume*(u, z) = (*extended positive part*(*Gram volume*(u, z))⁻¹)<sup>⌊d / 100⌋</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L128) · `OAI.AllScaleInverseVolume.inverseVolume`

## *potential ambient space*

Let d ∈ ℕ.

By definition, elements of *potential ambient space*(d) are vectors in ℝ<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L148) · `OAI.KernelPotential.Ambient`

## *potential block rule*

Let d and N be natural numbers. Let prob be a function from {0, …, N − 1} × *row matrix*(d) × ({0, …, ⌊d / 16⌋ − 1} → ℝ) and {0, …, N − 1} to ℝ.

Suppose that (x ↦ prob(x, w)) is *measurable* for every w ∈ {0, …, N − 1}. Suppose that for every tuple x in {0, …, N − 1} × *row matrix*(d) × ({0, …, ⌊d / 16⌋ − 1} → ℝ), 0 ≤ prob(x, w) for every w ∈ {0, …, N − 1}. Suppose that (the sum of prob(x, w) over all w ∈ {0, …, N − 1}) = 1 for every tuple x in {0, …, N − 1} × *row matrix*(d) × ({0, …, ⌊d / 16⌋ − 1} → ℝ).

Together, these make the element of *potential block rule*(d, N) whose *potential rule probability* is prob.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L167) · `OAI.KernelPotential.BlockRule`

## *has bounded density*

*Setting A.*

By definition, ν *has bounded density* if and only if the following holds.

There is H ∈ ℝ such that 0 < H and ν ≤ *extended positive part*(H) • *uniform sphere probability*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L160) · `OAI.KernelPotential.BoundedDensity`

## *potential functional*

*Setting A.*

By definition, *potential functional*(ν) = (the *real number value* of *relative entropy*(ν, *uniform sphere probability*(d))) − *mean log potential*(ν).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L157) · `OAI.KernelPotential.Phi`

## *average potential functional*

*Setting B.*

By definition, *average potential functional*(μ) = (the sum of ((the *real number value* of *message component*(μ, v)(the universal set)) · *potential functional*(*posterior*(μ, v))) over all v ∈ {0, …, N − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L181) · `OAI.KernelPotential.averagePhi`

## *uniform sphere probability*

Let d ∈ ℕ. Let V = *Lebesgue measure*(*potential ambient space*(d)).

By definition, *uniform sphere probability*(d) = *pushforward*((x ∈ *potential ambient space*(d) ↦ *radial projection*(x)), (V(*open ball*(0, 1))⁻¹) • *restriction*(V, *open ball*(0, 1))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L151) · `OAI.KernelPotential.sphereProbability`

## *coordinate vector*

Let n ∈ ℕ.

By definition, elements of *coordinate vector*(n) are functions from {0, …, n − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L11) · `OAI.RepeatedLocalization.Coordinate`

## *disclosure*

Let n, N and t be natural numbers.

By definition, elements of *disclosure*(n, N, t) are functions assigning to each i ∈ {0, …, t − 1} a function from *coordinate vector*(n) and *message history*(N, i + 1) to *dyadic cell*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L68) · `OAI.RepeatedLocalization.Disclosure`

## *message history*

Let N and t be natural numbers.

By definition, elements of *message history*(N, t) are functions from {0, …, t − 1} to {0, …, N − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L14) · `OAI.RepeatedLocalization.History`

## *rule sequence*

Let n, N and t be natural numbers.

By definition, elements of *rule sequence*(n, N, t) are functions assigning to each i ∈ {0, …, t − 1} a function from *message history*(N, i) to *localization block rule*(n, N).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L46) · `OAI.RepeatedLocalization.Rules`

## *is a valid disclosure*

Let n, N and t be natural numbers. Let I = *initial cube*(n). Let Q be an element of *disclosure*(n, N, t).

By definition, Q *is a valid disclosure* if and only if the following holds.

All of the following hold:
- ((zh₁, zh₂) ↦ Q(i, zh₁, zh₂)) is *measurable* for every i ∈ {0, …, t − 1}.
- *range*((zh ↦ Q(i, (the first component of zh), (the second component of zh)))) is *finite* for every i ∈ {0, …, t − 1}.
- Let z ∈ I. Let w be an element of *message history*(N, t). Let i ∈ {0, …, t − 1}. Then z ∈ *cell region*(Q(i, z, *history through step*(w, i))) and *cell region*(Q(i, z, *history through step*(w, i))) ≤ I.
- Let z ∈ I. Let w be an element of *message history*(N, t). Let i ∈ {0, …, t − 1}. Let j ∈ {0, …, t − 1} with i ≤ j. Then *cell region*(Q(j, z, *history through step*(w, j))) ≤ *cell region*(Q(i, z, *history through step*(w, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L70) · `OAI.RepeatedLocalization.ValidDisclosure`

## *augmented law*

*Setting C.* Let Q be an element of *disclosure*(n, N, t).

By definition, *augmented law*(rules, Q) = *pushforward*(*transcript map*(Q), *experiment law*(rules)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L82) · `OAI.RepeatedLocalization.augmentedLaw`

## *experiment law*

*Setting C.*

By definition, *experiment law*(rules) = (the sum of *pushforward*((z ↦ (z, w)), *measure with density*(*uniform cube law*(n), (z ↦ *extended positive part*(*history likelihood*(rules, z, w))))) over all elements w of *message history*(N, t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L62) · `OAI.RepeatedLocalization.experimentLaw`

## *final localization level*

*Setting D.*

By definition, *final localization level*(Q, zw) = (the *level* of Q(⟨(t − 1)₊⟩, (the first component of zw), *history through step*((the second component of zw), ⟨(t − 1)₊⟩)) if 0 < t, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L89) · `OAI.RepeatedLocalization.finalLevel`

## *mutual information*

Let α and β be types in universes u_1 and u_2, respectively. Assume that α and β are both *measurable spaces*. Let μ be an element of *measure*(the type (α × β)).

By definition, the *mutual information* of μ = *relative entropy*(μ, *pushforward*(*first projection*, μ) ⊗ *pushforward*(*second projection*, μ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L85) · `OAI.RepeatedLocalization.mutualInformation`

## *Gram volume*

Let d and k be natural numbers. Let u be an element of *volume ambient space*(d). Let z be a function from {0, …, k − 1} to *volume ambient space*(d).

By definition, *Gram volume*(u, z) = √*determinant*(*Gram matrix*(ℝ, (i ↦ z(i) − u))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L126) · `OAI.AllScaleInverseVolume.gramVolume`

## *mean log potential*

*Setting A.*

By definition, *mean log potential*(ν) = (∫ element s of *potential ambient space*(d), *natural logarithm*(the *real number value* of *kernel potential*(ν, s)) ∂ν).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L155) · `OAI.KernelPotential.B`

## *kernel potential block rule mk*

*kernel potential block rule mk* is the constructor of *potential block rule*: the entry of *potential block rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L167) · `OAI.KernelPotential.BlockRule.mk` · constructor of `OAI.KernelPotential.BlockRule`

## *potential rule probability*

*potential rule probability* is a field of *potential block rule*: the entry of *potential block rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L168) · `OAI.KernelPotential.BlockRule.prob` · field of `OAI.KernelPotential.BlockRule`

## *row matrix*

Let d ∈ ℕ.

By definition, elements of *row matrix*(d) are functions from {0, …, ⌊d / 16⌋ − 1} and {0, …, d − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L149) · `OAI.KernelPotential.Rows`

## *message component*

*Setting B.* Let v ∈ {0, …, N − 1}.

By definition, *message component*(μ, v) = *pushforward*(*first projection*, *restriction*(μ, (the set of pairs x in *potential ambient space*(d) × {0, …, N − 1} such that (the second component of x) = v))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L177) · `OAI.KernelPotential.component`

## *noiseless labels*

Let d ∈ ℕ. Let a be an element of *row matrix*(d). Let s be an element of *potential ambient space*(d). Let i ∈ {0, …, ⌊d / 16⌋ − 1}.

By definition, *noiseless labels*(a, s, i) = (the sum of (a(i, j) · *coordinates of*(s, j)) over all j ∈ {0, …, d − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L165) · `OAI.KernelPotential.labels`

## *posterior*

*Setting B.* Let v ∈ {0, …, N − 1}.

By definition, *posterior*(μ, v) = (*message component*(μ, v)(the universal set)⁻¹) • *message component*(μ, v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L179) · `OAI.KernelPotential.posterior`

## *radial projection*

Let d ∈ ℕ. Let x be an element of *potential ambient space*(d).

By definition, *radial projection*(x) = (‖x‖⁻¹) • x.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L150) · `OAI.KernelPotential.radial`

## *Gaussian row law*

Let d ∈ ℕ.

By definition, *Gaussian row law*(d) = (the product of copies of (the product of copies of *normal law*(0, 1) indexed by {0, …, d − 1}) indexed by {0, …, ⌊d / 16⌋ − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L163) · `OAI.KernelPotential.rowLaw`

## *localization block rule*

Let n and N be natural numbers. Let prob be a function from *Gaussian block*(n) × *label vector*(n) and {0, …, N − 1} to ℝ.

Suppose that (data ↦ prob(data, w)) is *measurable* for every w ∈ {0, …, N − 1}. Suppose that for every pair data in *Gaussian block*(n) × *label vector*(n), 0 ≤ prob(data, w) for every w ∈ {0, …, N − 1}. Suppose that (the sum of prob(data, w) over all w ∈ {0, …, N − 1}) = 1 for every pair data in *Gaussian block*(n) × *label vector*(n).

Together, these make the element of *localization block rule*(n, N) whose *localization rule probability* is prob.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L40) · `OAI.RepeatedLocalization.BlockRule`

## *dyadic cell*

Let n ∈ ℕ.

By definition, elements of *dyadic cell*(n) are elements of *dependent pair*((J ↦ the type ({0, …, n − 1} → {0, …, (2<sup>J</sup>) − 1}))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L15) · `OAI.RepeatedLocalization.Cell`

## *cell region*

Let n ∈ ℕ. Let Q be an element of *dyadic cell*(n).

By definition, *cell region*(Q) = (the set of elements z of *coordinate vector*(n) such that for every a ∈ {0, …, n − 1}, −1 / (2 · √n) + *position*(Q, a) / (√n · 2<sup>the *level* of Q</sup>) ≤ z(a) < −1 / (2 · √n) + (*position*(Q, a) + 1) / (√n · 2<sup>the *level* of Q</sup>)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L28) · `OAI.RepeatedLocalization.cellSet`

## *uniform cube law*

Let n ∈ ℕ.

By definition, *uniform cube law*(n) = *conditional measure*(*Lebesgue measure*, *initial cube*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L22) · `OAI.RepeatedLocalization.cubePrior`

## *history likelihood*

*Setting C.* Let z be an element of *coordinate vector*(n). Let w be an element of *message history*(N, t).

By definition, *history likelihood*(rules, z, w) = (the product of *block probability*(rules(i, *history before step*(w, i)), z, w(i)) over all i ∈ {0, …, t − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L58) · `OAI.RepeatedLocalization.historyLikelihood`

## *initial cube*

Let n ∈ ℕ.

By definition, *initial cube*(n) = *product set*(the universal set, (the constant function the interval [−1 / (2 · √n), 1 / (2 · √n)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L19) · `OAI.RepeatedLocalization.initialCube`

## *history through step*

Let N and t be natural numbers. Let w be an element of *message history*(N, t). Let i ∈ {0, …, t − 1}. Let j ∈ {0, …, i}.

By definition, *history through step*(w, i, j) = w(⟨j⟩).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L51) · `OAI.RepeatedLocalization.through`

## *transcript map*

*Setting D.*

By definition, *transcript map*(Q, zw) = ((the first component of zw), (the second component of zw), (i ↦ Q(i, (the first component of zw), *history through step*((the second component of zw), i)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L78) · `OAI.RepeatedLocalization.transcriptMap`

## *kernel potential*

*Setting A.* Let s be an element of *potential ambient space*(d).

By definition, *kernel potential*(ν, s) = (∫⁻ element u of *potential ambient space*(d), (*extended positive part*(‖u − s‖)⁻¹)<sup>2 · ⌊d / 16⌋</sup> ∂ν).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L153) · `OAI.KernelPotential.J`

## *repeated localization block rule mk*

*repeated localization block rule mk* is the constructor of *localization block rule*: the entry of *localization block rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L40) · `OAI.RepeatedLocalization.BlockRule.mk` · constructor of `OAI.RepeatedLocalization.BlockRule`

## *localization rule probability*

*localization rule probability* is a field of *localization block rule*: the entry of *localization block rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L41) · `OAI.RepeatedLocalization.BlockRule.prob` · field of `OAI.RepeatedLocalization.BlockRule`

## *Gaussian block*

Let n ∈ ℕ.

By definition, elements of *Gaussian block*(n) are functions from {0, …, ⌊n / 16⌋ − 1} and {0, …, n} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L12) · `OAI.RepeatedLocalization.GaussianBlock`

## *label vector*

Let n ∈ ℕ.

By definition, elements of *label vector*(n) are functions from {0, …, ⌊n / 16⌋ − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L13) · `OAI.RepeatedLocalization.Label`

## *block probability*

Let n and N be natural numbers. Let rule be an element of *localization block rule*(n, N). Let z be an element of *coordinate vector*(n). Let w ∈ {0, …, N − 1}.

By definition, *block probability*(rule, z, w) = (∫ element X of *Gaussian block*(n), *localization rule probability*(rule, (X, *exact label*(X, z)), w) ∂*Gaussian block law*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L54) · `OAI.RepeatedLocalization.blockProbability`

## *history before step*

Let N and t be natural numbers. Let w be an element of *message history*(N, t). Let i ∈ {0, …, t − 1}. Let j ∈ {0, …, i − 1}.

By definition, *history before step*(w, i, j) = w(⟨j⟩).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L48) · `OAI.RepeatedLocalization.past`

## *exact label*

Let n ∈ ℕ. Let X be an element of *Gaussian block*(n). Let z be an element of *coordinate vector*(n). Let row ∈ {0, …, ⌊n / 16⌋ − 1}.

By definition, *exact label*(X, z, row) = (the sum of (X(row, a) · *sphere chart*(z, a)) over all a ∈ {0, …, n}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L37) · `OAI.RepeatedLocalization.exactLabel`

## *Gaussian block law*

Let n ∈ ℕ.

By definition, *Gaussian block law*(n) = (the product of copies of (the product of copies of *normal law*(0, 1) indexed by {0, …, n}) indexed by {0, …, ⌊n / 16⌋ − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L34) · `OAI.RepeatedLocalization.gaussianBlockLaw`

## *sphere chart*

Let n ∈ ℕ. Let z be an element of *coordinate vector*(n). Let i ∈ {0, …, n}.

By definition, *sphere chart*(z, i) = *extension by last entry*(√(1 − (the sum of (z(a)<sup>2</sup>) over all a ∈ {0, …, n − 1})), z, i).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianInformation.lean#L25) · `OAI.RepeatedLocalization.chart`

## Labels without a checked definition

- *outgoing law* `OAI.KernelPotential.outgoingLaw`: no checked reading yet (Lean: elaboration error: refused: the reading writes / on Nat is not known to be exact arithmetic)

## Labels

| Label | Lean constant |
|---|---|
| *Gaussian block* | `OAI.RepeatedLocalization.GaussianBlock` |
| *Gaussian block law* | `OAI.RepeatedLocalization.gaussianBlockLaw` |
| *Gaussian row law* | `OAI.KernelPotential.rowLaw` |
| *Gram matrix* | `Matrix.gram` |
| *Gram volume* | `OAI.AllScaleInverseVolume.gramVolume` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *augmented law* | `OAI.RepeatedLocalization.augmentedLaw` |
| *average potential functional* | `OAI.KernelPotential.averagePhi` |
| *block probability* | `OAI.RepeatedLocalization.blockProbability` |
| *cell region* | `OAI.RepeatedLocalization.cellSet` |
| *coercivity statement* | `OAI.KernelPotential.CoercivityStatement` |
| *conditional measure* | `ProbabilityTheory.cond` |
| *coordinate vector* | `OAI.RepeatedLocalization.Coordinate` |
| *coordinates of* | `WithLp.ofLp` |
| *dependent pair* | `Sigma` |
| *determinant* | `Matrix.det` |
| *disclosure* | `OAI.RepeatedLocalization.Disclosure` |
| *drift statement* | `OAI.KernelPotential.DriftStatement` |
| *dyadic cell* | `OAI.RepeatedLocalization.Cell` |
| *exact label* | `OAI.RepeatedLocalization.exactLabel` |
| *exp* | `Real.exp` |
| *experiment law* | `OAI.RepeatedLocalization.experimentLaw` |
| *extended positive part* | `ENNReal.ofReal` |
| *extension by last entry* | `Fin.lastCases` |
| *final localization level* | `OAI.RepeatedLocalization.finalLevel` |
| *finite* | `Set.Finite` |
| *first projection* | `Prod.fst` |
| *has bounded density* | `OAI.KernelPotential.BoundedDensity` |
| *history before step* | `OAI.RepeatedLocalization.past` |
| *history likelihood* | `OAI.RepeatedLocalization.historyLikelihood` |
| *history through step* | `OAI.RepeatedLocalization.through` |
| *initial cube* | `OAI.RepeatedLocalization.initialCube` |
| *integral* | `MeasureTheory.integral` |
| *inverse volume* | `OAI.AllScaleInverseVolume.inverseVolume` |
| *inverse volume statement* | `OAI.AllScaleInverseVolume.InverseVolumeStatement` |
| *is a valid disclosure* | `OAI.RepeatedLocalization.ValidDisclosure` |
| *kernel potential* | `OAI.KernelPotential.J` |
| *kernel potential block rule mk* | `OAI.KernelPotential.BlockRule.mk` |
| *label vector* | `OAI.RepeatedLocalization.Label` |
| *level* | `Sigma.fst` |
| *localization block rule* | `OAI.RepeatedLocalization.BlockRule` |
| *localization rule probability* | `OAI.RepeatedLocalization.BlockRule.prob` |
| *mean log potential* | `OAI.KernelPotential.B` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *measure with density* | `MeasureTheory.Measure.withDensity` |
| *message component* | `OAI.KernelPotential.component` |
| *message history* | `OAI.RepeatedLocalization.History` |
| *mutual information* | `OAI.RepeatedLocalization.mutualInformation` |
| *natural logarithm* | `Real.log` |
| *noiseless labels* | `OAI.KernelPotential.labels` |
| *normal law* | `ProbabilityTheory.gaussianReal` |
| *open ball* | `Metric.ball` |
| *outgoing law* | `OAI.KernelPotential.outgoingLaw` |
| *position* | `Sigma.snd` |
| *posterior* | `OAI.KernelPotential.posterior` |
| *potential ambient space* | `OAI.KernelPotential.Ambient` |
| *potential block rule* | `OAI.KernelPotential.BlockRule` |
| *potential functional* | `OAI.KernelPotential.Phi` |
| *potential rule probability* | `OAI.KernelPotential.BlockRule.prob` |
| *product set* | `Set.pi` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *radial projection* | `OAI.KernelPotential.radial` |
| *range* | `Set.range` |
| *real number value* | `ENNReal.toReal` |
| *relative entropy* | `InformationTheory.klDiv` |
| *repeated localization block rule mk* | `OAI.RepeatedLocalization.BlockRule.mk` |
| *repeated localization bound* | `OAI.RepeatedLocalization.MainStatement` |
| *restriction* | `MeasureTheory.Measure.restrict` |
| *row matrix* | `OAI.KernelPotential.Rows` |
| *rule sequence* | `OAI.RepeatedLocalization.Rules` |
| *satisfies the ball bound* | `OAI.AllScaleInverseVolume.BallBound` |
| *second projection* | `Prod.snd` |
| *sphere chart* | `OAI.RepeatedLocalization.chart` |
| *transcript map* | `OAI.RepeatedLocalization.transcriptMap` |
| *uniform cube law* | `OAI.RepeatedLocalization.cubePrior` |
| *uniform sphere probability* | `OAI.KernelPotential.sphereProbability` |
| *volume ambient space* | `OAI.AllScaleInverseVolume.Ambient` |
