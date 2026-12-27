# Glossary · One-sample matroid prophet inequalities against an almighty adversary (result 111)

Definitions of the labels in [the MatroidProphet readings](../MatroidProphet.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and bits be natural numbers. Let A be an element of *online rule*(n, bits). Let r be an element of *seed*(bits). Let s and v be elements of *weight vector*(n). Let π be an element of *arrival order*(n).

## *one-sample matroid prophet inequality*

By definition, *one-sample matroid prophet inequality* holds if and only if the following holds.

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}).

Suppose that the *ground set* of M = the universal set.

Then there are bits ∈ ℕ and an element ν of *measure*(*seed*(bits)) with the following properties:
- ν is *a probability measure*.
- There is an element A of *online rule*(n, bits) with the following properties:
  - A is *prefix-feasible* in M.
  - Let Ω be a type that is a *measurable space*. Let μ be an element of *measure*(Ω). Assume that μ is *a probability measure*. Let S and V be functions from Ω to *weight vector*(n). Let R be a function from Ω to *seed*(bits). Suppose that S is *measurable*. Suppose that V is *measurable*. Suppose that R is *measurable*. Suppose that for almost every element ω of Ω under μ, 0 ≤ S(ω, e) for every e ∈ {0, …, n − 1}. Suppose that for almost every element ω of Ω under μ, 0 ≤ V(ω, e) for every e ∈ {0, …, n − 1}. Suppose that *paired coordinates*(S, V) is a *mutually independent family* under μ. Suppose that *pushforward*((ω ↦ S(ω, e)), μ) = *pushforward*((ω ↦ V(ω, e)), μ) for every e ∈ {0, …, n − 1}. Suppose that (ω ↦ (S(ω), V(ω))) and R are *stochastically independent* under μ. Suppose that *pushforward*(R, μ) = ν. Suppose that (ω ↦ *offline optimum*(M, V(ω))) is *integrable* with respect to μ. Let π be a function from Ω to *arrival order*(n). Suppose that π is *measurable*. Then (ω ↦ *reward*(A, R(ω), S(ω), V(ω), π(ω))) is *integrable* with respect to μ and ((2<sup>310</sup>)⁻¹) · (∫ element ω of Ω, *offline optimum*(M, V(ω)) ∂μ) ≤ (∫ element ω of Ω, *reward*(A, R(ω), S(ω), V(ω), π(ω)) ∂μ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L70) · `OAI.MatroidProphet.OneSampleChallenge`

## *arrival order*

Let n ∈ ℕ.

By definition, elements of *arrival order*(n) are elements of *permutation group*({0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L22) · `OAI.MatroidProphet.ArrivalOrder`

## *prefix-feasible*

Let n and bits be natural numbers. Let M be an element of *matroid*({0, …, n − 1}). Let A be an element of *online rule*(n, bits).

By definition, A is *prefix-feasible* in M if and only if the following holds.

Let r be an element of *seed*(bits). Let s and v be elements of *weight vector*(n). Let π be an element of *arrival order*(n). Let t ∈ ℕ.

Suppose that 0 ≤ s(e) for every e ∈ {0, …, n − 1}. Suppose that 0 ≤ v(e) for every e ∈ {0, …, n − 1}.

Then *underlying set*(*accepted before step*(A, r, s, v, π, t)) is *independent* in M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L61) · `OAI.MatroidProphet.Feasible`

## *online rule*

Let n and bits be natural numbers. Let decide be a function assigning to each k ∈ {0, …, n − 1} a function from *seed*(bits), *weight vector*(n) and *observed prefix*(n, k) to Bool.

Suppose that ((x₁, x₂, x₃) ↦ decide(k, x₁, x₂, x₃)) is *measurable* for every k ∈ {0, …, n − 1}.

Together, these make the element of *online rule*(n, bits) whose *acceptance decision* is decide.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L27) · `OAI.MatroidProphet.OnlineRule`

## *seed*

Let bits ∈ ℕ.

By definition, elements of *seed*(bits) are functions from {0, …, bits − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L21) · `OAI.MatroidProphet.Seed`

## *weight vector*

Let n ∈ ℕ.

By definition, elements of *weight vector*(n) are functions from {0, …, n − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L20) · `OAI.MatroidProphet.Weights`

## *offline optimum*

Let n ∈ ℕ. Let M be an element of *matroid*({0, …, n − 1}). Let v be an element of *weight vector*(n).

By definition, *offline optimum*(M, v) = *maximum over*(*full set*, (I ↦ ((the sum of v(e) over all e ∈ I) if *underlying set*(I) is *independent* in M, and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L56) · `OAI.MatroidProphet.optimum`

## *paired coordinates*

Let n ∈ ℕ. Let Ω be a type. Let S and V be functions from Ω to *weight vector*(n). Let i be a pair in {0, …, n − 1} × Bool.

By definition, *paired coordinates*(S, V, i) = ((ω ↦ S(ω, (the first component of i))) if (the second component of i) = *true*, and (ω ↦ V(ω, (the first component of i))) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L66) · `OAI.MatroidProphet.pairedCoordinates`

## *reward*

*Setting A.*

By definition, *reward*(A, r, s, v, π) = (the sum of v(e) over all e ∈ *accepted set*(A, r, s, v, π)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L52) · `OAI.MatroidProphet.reward`

## *observed prefix*

Let n ∈ ℕ. Let k ∈ {0, …, n − 1}.

By definition, elements of *observed prefix*(n, k) are functions from {0, …, k} to {0, …, n − 1} × ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L25) · `OAI.MatroidProphet.History`

## *acceptance decision*

*acceptance decision* is a field of *online rule*: the entry of *online rule* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L28) · `OAI.MatroidProphet.OnlineRule.decide` · field of `OAI.MatroidProphet.OnlineRule`

## *mk*

*mk* is the constructor of *online rule*: the entry of *online rule* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L27) · `OAI.MatroidProphet.OnlineRule.mk` · constructor of `OAI.MatroidProphet.OnlineRule`

## *accepted set*

*Setting A.*

By definition, *accepted set*(A, r, s, v, π) = *accepted before step*(A, r, s, v, π, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L48) · `OAI.MatroidProphet.accepted`

## *accepted before step*

*Setting A.* Let t ∈ ℕ.

By definition, *accepted before step*(A, r, s, v, π, t) = {e ∈ *full set* : *inverse*(π)(e) < t and *decision at step*(A, r, s, v, π, *inverse*(π)(e)) = *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L42) · `OAI.MatroidProphet.acceptedThrough`

## *decision at step*

*Setting A.* Let k ∈ {0, …, n − 1}.

By definition, *decision at step*(A, r, s, v, π, k) = *acceptance decision*(A, k, r, s, *observed history*(v, π, k)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L38) · `OAI.MatroidProphet.decisionAt`

## *observed history*

Let n ∈ ℕ. Let v be an element of *weight vector*(n). Let π be an element of *arrival order*(n). Let k ∈ {0, …, n − 1}. Let j ∈ {0, …, k}. Let e = π(*position in prefix*(k, j)).

Then *observed history*(v, π, k, j) = (e, v(e)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L35) · `OAI.MatroidProphet.history`

## *position in prefix*

Let n ∈ ℕ. Let k ∈ {0, …, n − 1}. Let j ∈ {0, …, k}.

By definition, *position in prefix*(k, j) = ⟨j⟩.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatroidProphet.lean#L32) · `OAI.MatroidProphet.prefixIndex`

## Labels

| Label | Lean constant |
|---|---|
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *acceptance decision* | `OAI.MatroidProphet.OnlineRule.decide` |
| *accepted before step* | `OAI.MatroidProphet.acceptedThrough` |
| *accepted set* | `OAI.MatroidProphet.accepted` |
| *arrival order* | `OAI.MatroidProphet.ArrivalOrder` |
| *decision at step* | `OAI.MatroidProphet.decisionAt` |
| *full set* | `Finset.univ` |
| *ground set* | `Matroid.E` |
| *independent* | `Matroid.Indep` |
| *integrable* | `MeasureTheory.Integrable` |
| *inverse* | `Equiv.symm` |
| *matroid* | `Matroid` |
| *maximum over* | `Finset.sup'` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *mk* | `OAI.MatroidProphet.OnlineRule.mk` |
| *mutually independent family* | `ProbabilityTheory.iIndepFun` |
| *observed history* | `OAI.MatroidProphet.history` |
| *observed prefix* | `OAI.MatroidProphet.History` |
| *offline optimum* | `OAI.MatroidProphet.optimum` |
| *one-sample matroid prophet inequality* | `OAI.MatroidProphet.OneSampleChallenge` |
| *online rule* | `OAI.MatroidProphet.OnlineRule` |
| *paired coordinates* | `OAI.MatroidProphet.pairedCoordinates` |
| *permutation group* | `Equiv.Perm` |
| *position in prefix* | `OAI.MatroidProphet.prefixIndex` |
| *prefix-feasible* | `OAI.MatroidProphet.Feasible` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *reward* | `OAI.MatroidProphet.reward` |
| *seed* | `OAI.MatroidProphet.Seed` |
| *stochastically independent* | `ProbabilityTheory.IndepFun` |
| *true* | `Bool.true` |
| *underlying set* | `SetLike.coe` |
| *weight vector* | `OAI.MatroidProphet.Weights` |
