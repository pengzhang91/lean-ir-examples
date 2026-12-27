# Glossary · One-sample matroid prophet inequalities against an almighty adversary (result 111)

Definitions of the labels in [the MatroidSecretary readings](../MatroidSecretary.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and bits be natural numbers. Let A be an element of *hidden rule*(n, bits). Let r be an element of *seed*(bits). Let w be an element of *weight vector*(n).

### Setting B

Let n and bits be natural numbers. Let A be an element of *online rule*(n, bits). Let r be an element of *seed*(bits). Let s and v be elements of *weight vector*(n). Let π be an element of *arrival order*(n).

### Setting C

Let n ∈ ℕ. Let Q be a type that is a *measurable space*. Let A be an element of *secretary rule*(n, Q). Let q be an element of Q. Let w be an element of *weight vector*(n). Let π be an element of *arrival order*(n).

## *hidden-vector selection inequality*

By definition, *hidden-vector selection inequality* holds if and only if the following holds.

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}).

Suppose that the *ground set* of M = the universal set.

Then there are bits ∈ ℕ and an element ν of *measure*(*seed*(bits)) with the following properties:
- ν is *a probability measure*.
- There is an element A of *hidden rule*(n, bits) with the following properties:
  - Let w be an element of *weight vector*(n). Suppose that 0 ≤ w(e) for every e ∈ {0, …, n − 1}. Let r be an element of *seed*(bits). Let π be an element of *arrival order*(n). Let t ∈ ℕ. Then *underlying set*(*hidden accepted before step*(A, r, w, π, t)) is *independent* in M.
  - Let w be an element of *weight vector*(n). Suppose that 0 ≤ w(e) for every e ∈ {0, …, n − 1}. Then ((2<sup>293</sup>)⁻¹) · *offline optimum*(M, w) ≤ (∫ element r of *seed*(bits), *worst-order reward*(A, w, r) ∂ν).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L137) · `OAI.MatroidProphet.HiddenVectorChallenge`

## *one-sample matroid prophet inequality*

By definition, *one-sample matroid prophet inequality* holds if and only if the following holds.

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}).

Suppose that the *ground set* of M = the universal set.

Then there are bits ∈ ℕ and an element ν of *measure*(*seed*(bits)) with the following properties:
- ν is *a probability measure*.
- There is an element A of *online rule*(n, bits) with the following properties:
  - A is *prefix-feasible* in M.
  - Let Ω be a type that is a *measurable space*. Let μ be an element of *measure*(Ω). Assume that μ is *a probability measure*. Let S and V be functions from Ω to *weight vector*(n). Let R be a function from Ω to *seed*(bits). Suppose that S is *measurable*. Suppose that V is *measurable*. Suppose that R is *measurable*. Suppose that for almost every element ω of Ω under μ, 0 ≤ S(ω, e) for every e ∈ {0, …, n − 1}. Suppose that for almost every element ω of Ω under μ, 0 ≤ V(ω, e) for every e ∈ {0, …, n − 1}. Suppose that *paired coordinates*(S, V) is a *mutually independent family* under μ. Suppose that *pushforward*((ω ↦ S(ω, e)), μ) = *pushforward*((ω ↦ V(ω, e)), μ) for every e ∈ {0, …, n − 1}. Suppose that (ω ↦ (S(ω), V(ω))) and R are *stochastically independent* under μ. Suppose that *pushforward*(R, μ) = ν. Suppose that (ω ↦ *offline optimum*(M, V(ω))) is *integrable* with respect to μ. Let π be a function from Ω to *arrival order*(n). Suppose that π is *measurable*. Then (ω ↦ *reward*(A, R(ω), S(ω), V(ω), π(ω))) is *integrable* with respect to μ and ((2<sup>310</sup>)⁻¹) · (∫ element ω of Ω, *offline optimum*(M, V(ω)) ∂μ) ≤ (∫ element ω of Ω, *reward*(A, R(ω), S(ω), V(ω), π(ω)) ∂μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L72) · `OAI.MatroidProphet.OneSampleChallenge`

## *sample-prefix matroid secretary inequality*

By definition, *sample-prefix matroid secretary inequality* holds if and only if the following holds.

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}).

Suppose that the *ground set* of M = the universal set.

Then there are q ∈ ℕ and an element ν of *measure*({0, …, q − 1}) with the following properties:
- ν is *a probability measure*.
- There is an element A of *secretary rule*(n, {0, …, q − 1}) with the following properties:
  - A is *secretary-feasible* in M.
  - Let w be an element of *weight vector*(n). Suppose that 0 ≤ w(e) for every e ∈ {0, …, n − 1}. Let Ω be a type that is a *measurable space*. Let μ be an element of *measure*(Ω). Assume that μ is *a probability measure*. Let Q be a function from Ω to {0, …, q − 1}. Let σ and π be functions from Ω to *arrival order*(n). Suppose that Q is *measurable*. Suppose that σ is *measurable*. Suppose that π is *measurable*. Suppose that *pushforward*(Q, μ) = ν. Suppose that *pushforward*(σ, μ) = *uniform arrival law*(n). Suppose that Q and σ are *stochastically independent* under μ. Suppose that for almost every element ω of Ω under μ, σ(ω) and π(ω) have the *same prefix* of length *prefix length*(A, Q(ω)). Then (ω ↦ *secretary reward*(A, Q(ω), w, π(ω))) is *integrable* with respect to μ and ((2<sup>293</sup>)⁻¹) · *offline optimum*(M, w) ≤ (∫ element ω of Ω, *secretary reward*(A, Q(ω), w, π(ω)) ∂μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L213) · `OAI.MatroidProphet.SecretaryChallenge`

## *arrival order*

Let n ∈ ℕ.

By definition, elements of *arrival order*(n) are elements of *permutation group*({0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L24) · `OAI.MatroidProphet.ArrivalOrder`

## *prefix-feasible*

Let n and bits be natural numbers. Let M be an element of *matroid*({0, …, n − 1}). Let A be an element of *online rule*(n, bits).

By definition, A is *prefix-feasible* in M if and only if the following holds.

Let r be an element of *seed*(bits). Let s and v be elements of *weight vector*(n). Let π be an element of *arrival order*(n). Let t ∈ ℕ.

Suppose that 0 ≤ s(e) for every e ∈ {0, …, n − 1}. Suppose that 0 ≤ v(e) for every e ∈ {0, …, n − 1}.

Then *underlying set*(*accepted before step*(A, r, s, v, π, t)) is *independent* in M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L63) · `OAI.MatroidProphet.Feasible`

## *hidden rule*

Let n and bits be natural numbers. Let mask be a function from *seed*(bits) to finite sets of elements of {0, …, n − 1}. Let core be an element of *online rule*(n, bits).

Together, these make the element of *hidden rule*(n, bits) whose *mask* is mask and whose *core* is core.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L105) · `OAI.MatroidProphet.HiddenRule`

## *online rule*

Let n and bits be natural numbers. Let decide be a function assigning to each k ∈ {0, …, n − 1} a function from *seed*(bits), *weight vector*(n) and *observed prefix*(n, k) to Bool.

Suppose that ((x₁, x₂, x₃) ↦ decide(k, x₁, x₂, x₃)) is *measurable* for every k ∈ {0, …, n − 1}.

Together, these make the element of *online rule*(n, bits) whose *acceptance decision* is decide.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L29) · `OAI.MatroidProphet.OnlineRule`

## *same prefix*

Let n and K be natural numbers. Let σ and π be elements of *arrival order*(n).

By definition, σ and π have the *same prefix* of length K if and only if the following holds.

Let k ∈ {0, …, n − 1}.

Suppose that k < K.

Then σ(k) = π(k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L165) · `OAI.MatroidProphet.SamePrefix`

## *uniform arrival law*

Let n ∈ ℕ.

By definition, *uniform arrival law*(n) = *associated measure*(*uniform distribution*(*arrival order*(n))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L200) · `OAI.MatroidProphet.Secretary.uniformArrivalLaw`

## *secretary-feasible*

Let n ∈ ℕ. Let Q be a type that is a *measurable space*. Let M be an element of *matroid*({0, …, n − 1}). Let A be an element of *secretary rule*(n, Q).

By definition, A is *secretary-feasible* in M if and only if the following holds.

Let q be an element of Q. Let w be an element of *weight vector*(n).

Suppose that 0 ≤ w(e) for every e ∈ {0, …, n − 1}.

Let π be an element of *arrival order*(n). Let t ∈ ℕ.

Then *underlying set*(*secretary accepted before step*(A, q, w, π, t)) is *independent* in M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L184) · `OAI.MatroidProphet.SecretaryFeasible`

## *secretary rule*

Let n ∈ ℕ. Let Q be a type that is a *measurable space*. Let prefixLength be a function from Q to {0, …, n}.

Suppose that prefixLength is *measurable*.

Let decide be a function assigning to each k ∈ {0, …, n − 1} a function from Q and *observed prefix*(n, k) to Bool.

Suppose that ((x₁, x₂) ↦ decide(k, x₁, x₂)) is *measurable* for every k ∈ {0, …, n − 1}.

Together, these make the element of *secretary rule*(n, Q) whose *prefix length* is prefixLength and whose *secretary acceptance decision* is decide.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L158) · `OAI.MatroidProphet.SecretaryRule`

## *prefix length*

*prefix length* is a field of *secretary rule*: the entry of *secretary rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L159) · `OAI.MatroidProphet.SecretaryRule.prefixLength` · field of `OAI.MatroidProphet.SecretaryRule`

## *seed*

Let bits ∈ ℕ.

By definition, elements of *seed*(bits) are functions from {0, …, bits − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L23) · `OAI.MatroidProphet.Seed`

## *weight vector*

Let n ∈ ℕ.

By definition, elements of *weight vector*(n) are functions from {0, …, n − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L22) · `OAI.MatroidProphet.Weights`

## *hidden accepted before step*

*Setting A.* Let π be an element of *arrival order*(n). Let t ∈ ℕ.

By definition, *hidden accepted before step*(A, r, w, π, t) = *accepted before step*(*core*(A), r, *observed weight*(A, r, w), w, π, t) ∖ *mask*(A, r).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L114) · `OAI.MatroidProphet.hiddenAcceptedThrough`

## *worst-order reward*

Let n and bits be natural numbers. Let A be an element of *hidden rule*(n, bits). Let w be an element of *weight vector*(n). Let r be an element of *seed*(bits).

By definition, *worst-order reward*(A, w, r) = *minimum over*(*full set*, *hidden reward*(A, r, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L122) · `OAI.MatroidProphet.hiddenWorstReward`

## *offline optimum*

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}). Let v be an element of *weight vector*(n).

By definition, *offline optimum*(M, v) = *maximum over*(*full set*, (I ↦ ((the sum of v(e) over all e ∈ I) if *underlying set*(I) is *independent* in M, and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L58) · `OAI.MatroidProphet.optimum`

## *paired coordinates*

Let n ∈ ℕ. Let Ω be a type. Let S and V be functions from Ω to *weight vector*(n). Let i be a pair in {0, …, n − 1} × Bool.

By definition, *paired coordinates*(S, V, i) = ((ω ↦ S(ω, (the first component of i))) if (the second component of i) = *true*, and (ω ↦ V(ω, (the first component of i))) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L68) · `OAI.MatroidProphet.pairedCoordinates`

## *reward*

*Setting B.*

By definition, *reward*(A, r, s, v, π) = (the sum of v(e) over all e ∈ *accepted set*(A, r, s, v, π)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L54) · `OAI.MatroidProphet.reward`

## *secretary reward*

*Setting C.*

By definition, *secretary reward*(A, q, w, π) = (the sum of w(e) over all e ∈ *secretary accepted before step*(A, q, w, π, n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L180) · `OAI.MatroidProphet.secretaryReward`

## *core*

*core* is a field of *hidden rule*: the entry of *hidden rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L107) · `OAI.MatroidProphet.HiddenRule.core` · field of `OAI.MatroidProphet.HiddenRule`

## *mask*

*mask* is a field of *hidden rule*: the entry of *hidden rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L106) · `OAI.MatroidProphet.HiddenRule.mask` · field of `OAI.MatroidProphet.HiddenRule`

## *hidden rule mk*

*hidden rule mk* is the constructor of *hidden rule*: the entry of *hidden rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L105) · `OAI.MatroidProphet.HiddenRule.mk` · constructor of `OAI.MatroidProphet.HiddenRule`

## *observed prefix*

Let n ∈ ℕ. Let k ∈ {0, …, n − 1}.

By definition, elements of *observed prefix*(n, k) are functions from {0, …, k} to {0, …, n − 1} × ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L27) · `OAI.MatroidProphet.History`

## *acceptance decision*

*acceptance decision* is a field of *online rule*: the entry of *online rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L30) · `OAI.MatroidProphet.OnlineRule.decide` · field of `OAI.MatroidProphet.OnlineRule`

## *online rule mk*

*online rule mk* is the constructor of *online rule*: the entry of *online rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L29) · `OAI.MatroidProphet.OnlineRule.mk` · constructor of `OAI.MatroidProphet.OnlineRule`

## *secretary acceptance decision*

*secretary acceptance decision* is a field of *secretary rule*: the entry of *secretary rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L161) · `OAI.MatroidProphet.SecretaryRule.decide` · field of `OAI.MatroidProphet.SecretaryRule`

## *secretary rule mk*

*secretary rule mk* is the constructor of *secretary rule*: the entry of *secretary rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L158) · `OAI.MatroidProphet.SecretaryRule.mk` · constructor of `OAI.MatroidProphet.SecretaryRule`

## *accepted set*

*Setting B.*

By definition, *accepted set*(A, r, s, v, π) = *accepted before step*(A, r, s, v, π, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L50) · `OAI.MatroidProphet.accepted`

## *accepted before step*

*Setting B.* Let t ∈ ℕ.

By definition, *accepted before step*(A, r, s, v, π, t) = {e ∈ *full set* : *inverse*(π)(e) < t and *decision at step*(A, r, s, v, π, *inverse*(π)(e)) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L44) · `OAI.MatroidProphet.acceptedThrough`

## *hidden reward*

*Setting A.* Let π be an element of *arrival order*(n).

By definition, *hidden reward*(A, r, w, π) = (the sum of w(e) over all e ∈ *hidden accepted before step*(A, r, w, π, n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L118) · `OAI.MatroidProphet.hiddenReward`

## *observed weight*

*Setting A.* Let e ∈ {0, …, n − 1}.

By definition, *observed weight*(A, r, w, e) = (w(e) if e ∈ *mask*(A, r), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L109) · `OAI.MatroidProphet.observed`

## *secretary accepted before step*

*Setting C.* Let t ∈ ℕ.

By definition, *secretary accepted before step*(A, q, w, π, t) = {e ∈ *full set* : *inverse*(π)(e) < t and *secretary decision at step*(A, q, w, π, *inverse*(π)(e)) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L173) · `OAI.MatroidProphet.secretaryAcceptedThrough`

## *decision at step*

*Setting B.* Let k ∈ {0, …, n − 1}.

By definition, *decision at step*(A, r, s, v, π, k) = *acceptance decision*(A, k, r, s, *observed history*(v, π, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L40) · `OAI.MatroidProphet.decisionAt`

## *secretary decision at step*

*Setting C.* Let k ∈ {0, …, n − 1}.

By definition, *secretary decision at step*(A, q, w, π, k) = (*false* if (k : ℕ) < (*prefix length*(A, q) : ℕ), and *secretary acceptance decision*(A, k, q, *observed history*(w, π, k)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L168) · `OAI.MatroidProphet.secretaryDecisionAt`

## *observed history*

Let n ∈ ℕ. Let v be an element of *weight vector*(n). Let π be an element of *arrival order*(n). Let k ∈ {0, …, n − 1}. Let j ∈ {0, …, k}. Let e = π(*position in prefix*(k, j)).

Then *observed history*(v, π, k, j) = (e, v(e)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L37) · `OAI.MatroidProphet.history`

## *position in prefix*

Let n ∈ ℕ. Let k ∈ {0, …, n − 1}. Let j ∈ {0, …, k}.

By definition, *position in prefix*(k, j) = ⟨j⟩.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidSecretary.lean#L34) · `OAI.MatroidProphet.prefixIndex`

## Labels

| Label | Lean constant |
|---|---|
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *acceptance decision* | `OAI.MatroidProphet.OnlineRule.decide` |
| *accepted before step* | `OAI.MatroidProphet.acceptedThrough` |
| *accepted set* | `OAI.MatroidProphet.accepted` |
| *arrival order* | `OAI.MatroidProphet.ArrivalOrder` |
| *associated measure* | `PMF.toMeasure` |
| *core* | `OAI.MatroidProphet.HiddenRule.core` |
| *decision at step* | `OAI.MatroidProphet.decisionAt` |
| *false* | `Bool.false` |
| *full set* | `Finset.univ` |
| *ground set* | `Matroid.E` |
| *hidden accepted before step* | `OAI.MatroidProphet.hiddenAcceptedThrough` |
| *hidden reward* | `OAI.MatroidProphet.hiddenReward` |
| *hidden rule* | `OAI.MatroidProphet.HiddenRule` |
| *hidden rule mk* | `OAI.MatroidProphet.HiddenRule.mk` |
| *hidden-vector selection inequality* | `OAI.MatroidProphet.HiddenVectorChallenge` |
| *independent* | `Matroid.Indep` |
| *integrable* | `MeasureTheory.Integrable` |
| *inverse* | `Equiv.symm` |
| *mask* | `OAI.MatroidProphet.HiddenRule.mask` |
| *matroid* | `Matroid` |
| *maximum over* | `Finset.sup'` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *minimum over* | `Finset.inf'` |
| *mutually independent family* | `ProbabilityTheory.iIndepFun` |
| *observed history* | `OAI.MatroidProphet.history` |
| *observed prefix* | `OAI.MatroidProphet.History` |
| *observed weight* | `OAI.MatroidProphet.observed` |
| *offline optimum* | `OAI.MatroidProphet.optimum` |
| *one-sample matroid prophet inequality* | `OAI.MatroidProphet.OneSampleChallenge` |
| *online rule* | `OAI.MatroidProphet.OnlineRule` |
| *online rule mk* | `OAI.MatroidProphet.OnlineRule.mk` |
| *paired coordinates* | `OAI.MatroidProphet.pairedCoordinates` |
| *permutation group* | `Equiv.Perm` |
| *position in prefix* | `OAI.MatroidProphet.prefixIndex` |
| *prefix length* | `OAI.MatroidProphet.SecretaryRule.prefixLength` |
| *prefix-feasible* | `OAI.MatroidProphet.Feasible` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *reward* | `OAI.MatroidProphet.reward` |
| *same prefix* | `OAI.MatroidProphet.SamePrefix` |
| *sample-prefix matroid secretary inequality* | `OAI.MatroidProphet.SecretaryChallenge` |
| *secretary acceptance decision* | `OAI.MatroidProphet.SecretaryRule.decide` |
| *secretary accepted before step* | `OAI.MatroidProphet.secretaryAcceptedThrough` |
| *secretary decision at step* | `OAI.MatroidProphet.secretaryDecisionAt` |
| *secretary reward* | `OAI.MatroidProphet.secretaryReward` |
| *secretary rule* | `OAI.MatroidProphet.SecretaryRule` |
| *secretary rule mk* | `OAI.MatroidProphet.SecretaryRule.mk` |
| *secretary-feasible* | `OAI.MatroidProphet.SecretaryFeasible` |
| *seed* | `OAI.MatroidProphet.Seed` |
| *stochastically independent* | `ProbabilityTheory.IndepFun` |
| *true* | `Bool.true` |
| *underlying set* | `SetLike.coe` |
| *uniform arrival law* | `OAI.MatroidProphet.Secretary.uniformArrivalLaw` |
| *uniform distribution* | `PMF.uniformOfFintype` |
| *weight vector* | `OAI.MatroidProphet.Weights` |
| *worst-order reward* | `OAI.MatroidProphet.hiddenWorstReward` |
