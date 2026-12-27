# Glossary · Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Definitions of the labels in [the GaussianFiniteEntropy readings](../GaussianFiniteEntropy.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let P be an element of *measure*(*coordinate vector*(n)). Let Q be an element of *dyadic cell*(n).

### Setting B

Let n ∈ ℕ. Let P be an element of *measure*(*coordinate vector*(n)).

## *regularization statement*

By definition, *regularization statement* holds if and only if the following holds.

There is n₀ ∈ ℕ with the following property.

Let n ≥ n₀. Let Q be an element of *dyadic cell*(n). Let P be an element of *measure*(*coordinate vector*(n)). Let K = *relative entropy*(P, the *uniform cell law* of Q). Let M = *terminal attempt log*(P, Q).

Suppose that P is *a probability measure*. Suppose that P is *absolutely continuous* with respect to the *uniform cell law* of Q. Suppose that K ≠ ⊤.

All of the following hold:
- For almost every element z of *coordinate vector*(n) under P, regularization of P from Q *terminates* on z.
- M is *measurable*.
- Let h_4 be an element of *attempt log*(n). Let T = *terminal cell*(P, Q, h_4). Suppose that P((the set of elements z of *coordinate vector*(n) such that M(z) = h_4)) ≠ 0. Then T *descends from* Q and *terminal law*(P, Q, h_4) is *regular* on T.
- (z ∈ *coordinate vector*(n) ↦ (*depth*(P, Q, z) : ℝ)) is *integrable* with respect to P.
- (z ∈ *coordinate vector*(n) ↦ (*number of attempts*(P, Q, z) : ℝ)) is *integrable* with respect to P.
- (∫ element z of *coordinate vector*(n), (*number of attempts*(P, Q, z) : ℝ) ∂P) ≤ 2 · (1 + (∫ element z of *coordinate vector*(n), (*depth*(P, Q, z) : ℝ) ∂P)).
- (∫⁻ element z of *coordinate vector*(n), *relative entropy*(*terminal law*(P, Q, M(z)), the *uniform cell law* of *terminal cell*(P, Q, M(z))) ∂P) + *extended positive part*((*natural logarithm*(2) / 4) · (n : ℝ) · (∫ element z of *coordinate vector*(n), (*depth*(P, Q, z) : ℝ) ∂P)) ≤ K + *extended positive part*(2 / *exp*(1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L184) · `OAI.RepeatedLocalization.FiniteEntropy.FiniteEntropyStatement`

## *dyadic cell*

Let n ∈ ℕ.

By definition, elements of *dyadic cell*(n) are elements of *dependent pair*((J ↦ the type ({0, …, n − 1} → {0, …, (2<sup>J</sup>) − 1}))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L14) · `OAI.RepeatedLocalization.Cell`

## *coordinate vector*

Let n ∈ ℕ.

By definition, elements of *coordinate vector*(n) are functions from {0, …, n − 1} to ℝ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L10) · `OAI.RepeatedLocalization.Coordinate`

## *descends from*

Let n ∈ ℕ. Let Q and R be elements of *dyadic cell*(n).

By definition, R *descends from* Q if and only if the following holds.

the *level* of Q ≤ the *level* of R and *cell region*(R) ≤ *cell region*(Q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L108) · `OAI.RepeatedLocalization.FiniteEntropy.Descendant`

## *attempt log*

Let n ∈ ℕ.

By definition, elements of *attempt log*(n) are lists of elements of *attempt outcome*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L123) · `OAI.RepeatedLocalization.FiniteEntropy.Log`

## *regular*

*Setting A.*

By definition, P is *regular* on Q if and only if the following holds.

All of the following hold:
- P(*cell region*(Q)) = 1.
- Let R be an element of *dyadic cell*(n). Suppose that R *descends from* Q. Suppose that the *level* of Q < the *level* of R. Then the *real number value* of P(*cell region*(R)) ≤ 2 · *mass threshold*(n, ((the *level* of R) − (the *level* of Q))₊).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L180) · `OAI.RepeatedLocalization.FiniteEntropy.Regular`

## *terminates*

*Setting A.* Let z be an element of *coordinate vector*(n).

By definition, regularization of P from Q *terminates* on z if and only if the following holds.

There is N ∈ ℕ such that *stopped*(*state after log*(P, Q, *partial attempt log*(P, Q, N, z))) = *true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L161) · `OAI.RepeatedLocalization.FiniteEntropy.Terminates`

## *number of attempts*

*Setting A.* Let z be an element of *coordinate vector*(n).

By definition, *number of attempts*(P, Q, z) = (*least witness* if regularization of P from Q *terminates* on z, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L164) · `OAI.RepeatedLocalization.FiniteEntropy.attempts`

## *depth*

*Setting A.* Let z be an element of *coordinate vector*(n).

By definition, *depth*(P, Q, z) = ((the *level* of *terminal cell*(P, Q, *terminal attempt log*(P, Q, z))) − (the *level* of Q))₊.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L177) · `OAI.RepeatedLocalization.FiniteEntropy.depth`

## *terminal cell*

*Setting A.* Let h be an element of *attempt log*(n).

By definition, *terminal cell*(P, Q, h) = *current cell*(*state after log*(P, Q, h)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L171) · `OAI.RepeatedLocalization.FiniteEntropy.terminalCell`

## *terminal law*

*Setting A.* Let h be an element of *attempt log*(n).

By definition, *terminal law*(P, Q, h) = *conditional measure*(P, (the set of elements z of *coordinate vector*(n) such that *terminal attempt log*(P, Q, z) = h)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L174) · `OAI.RepeatedLocalization.FiniteEntropy.terminalLaw`

## *terminal attempt log*

*Setting A.* Let z be an element of *coordinate vector*(n).

By definition, *terminal attempt log*(P, Q, z) = *partial attempt log*(P, Q, *number of attempts*(P, Q, z), z).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L168) · `OAI.RepeatedLocalization.FiniteEntropy.terminalLog`

## *uniform cell law*

Let n ∈ ℕ. Let Q be an element of *dyadic cell*(n).

By definition, the *uniform cell law* of Q = *conditional measure*(*Lebesgue measure*, *cell region*(Q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L105) · `OAI.RepeatedLocalization.FiniteEntropy.uniformCell`

## *attempt outcome*

Let n ∈ ℕ.

By definition, elements of *attempt outcome*(n) are optional elements of *dyadic cell*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L122) · `OAI.RepeatedLocalization.FiniteEntropy.Letter`

## *current cell*

*current cell* is a field of *procedure state*: the entry of *procedure state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L138) · `OAI.RepeatedLocalization.FiniteEntropy.State.cell` · field of `OAI.RepeatedLocalization.FiniteEntropy.State`

## *stopped*

*stopped* is a field of *procedure state*: the entry of *procedure state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L140) · `OAI.RepeatedLocalization.FiniteEntropy.State.stopped` · field of `OAI.RepeatedLocalization.FiniteEntropy.State`

## *partial attempt log*

*Setting A.* Let x be an element of *coordinate vector*(n).

All of the following hold:
- *partial attempt log*(P, Q, 0, x) = [].
- *partial attempt log*(P, Q, N + 1, x) = (*partial attempt log*(P, Q, N, x) if *stopped*(*state after log*(P, Q, *partial attempt log*(P, Q, N, x))) = *true*, and *partial attempt log*(P, Q, N, x) ++ [*attempt result*(*conditional measure*(P, *surviving event*(*state after log*(P, Q, *partial attempt log*(P, Q, N, x)))), *current cell*(*state after log*(P, Q, *partial attempt log*(P, Q, N, x))), x)] otherwise) for every N ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L153) · `OAI.RepeatedLocalization.FiniteEntropy.run`

## *state after log*

*Setting A.* Let h be an element of *attempt log*(n).

By definition, *state after log*(P, Q, h) = *left fold*(*state update*(P), (the *procedure state* whose *current cell* is Q, whose *surviving event* is *cell region*(Q) and whose *stopped* is *false*), h).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L150) · `OAI.RepeatedLocalization.FiniteEntropy.state`

## *mass threshold*

Let n and h be natural numbers.

By definition, *mass threshold*(n, h) = 2<sup>−(n : ℝ) · (h : ℝ) / 2</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L111) · `OAI.RepeatedLocalization.FiniteEntropy.threshold`

## *cell region*

Let n ∈ ℕ. Let Q be an element of *dyadic cell*(n).

By definition, *cell region*(Q) = (the set of elements z of *coordinate vector*(n) such that for every a ∈ {0, …, n − 1}, −1 / (2 · √n) + *position*(Q, a) / (√n · 2<sup>the *level* of Q</sup>) ≤ z(a) < −1 / (2 · √n) + (*position*(Q, a) + 1) / (√n · 2<sup>the *level* of Q</sup>)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L27) · `OAI.RepeatedLocalization.cellSet`

## *procedure state*

Let n ∈ ℕ. Let cell be an element of *dyadic cell*(n). Let event be a set of elements of *coordinate vector*(n). Let stopped be a Boolean.

Together, these make the element of *procedure state*(n) whose *current cell* is cell, whose *surviving event* is event and whose *stopped* is stopped.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L137) · `OAI.RepeatedLocalization.FiniteEntropy.State`

## *surviving event*

*surviving event* is a field of *procedure state*: the entry of *procedure state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L139) · `OAI.RepeatedLocalization.FiniteEntropy.State.event` · field of `OAI.RepeatedLocalization.FiniteEntropy.State`

## *attempt result*

*Setting A.* Let z be an element of *coordinate vector*(n).

By definition, *attempt result*(P, Q, z) = (*some*(*chosen witness of existence*((the property R ↦ R is *first heavy* for P below Q and z ∈ *cell region*(R)))) if (there is an element R of *dyadic cell*(n) such that R is *first heavy* for P below Q and z ∈ *cell region*(R)), and *none* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L132) · `OAI.RepeatedLocalization.FiniteEntropy.attemptLetter`

## *state update*

*Setting B.* Let s be an element of *procedure state*(n). Let a be an element of *attempt outcome*(n). Let μ = *conditional measure*(P, *surviving event*(s)). Let E = *branch event*(μ, *current cell*(s), a).

Then *state update*(P, s, a) = (s if *stopped*(s) = *true*, and (the *procedure state* whose *current cell* is (x if a = *some*(x), and *current cell*(s) if a = *none*), whose *surviving event* is *surviving event*(s) ∩ E and whose *stopped* is ((*true* if 1 / 2 ≤ the *real number value* of μ(E), and *false* otherwise) if a = *none*, and *false* otherwise)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L142) · `OAI.RepeatedLocalization.FiniteEntropy.update`

## *first heavy*

*Setting B.* Let Q and R be elements of *dyadic cell*(n).

By definition, R is *first heavy* for P below Q if and only if the following holds.

All of the following hold:
- R is *heavy* for P below Q.
- Let E be an element of *dyadic cell*(n). Suppose that E is *heavy* for P below Q. Suppose that R *descends from* E. Then E = R.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L116) · `OAI.RepeatedLocalization.FiniteEntropy.FirstHeavy`

## *mk*

*mk* is the constructor of *procedure state*: the entry of *procedure state* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L137) · `OAI.RepeatedLocalization.FiniteEntropy.State.mk` · constructor of `OAI.RepeatedLocalization.FiniteEntropy.State`

## *branch event*

*Setting A.*

All of the following hold:
- *branch event*(P, Q, *none*) = *residual event*(P, Q).
- *branch event*(P, Q, *some*(R)) = (*cell region*(R) if R is *first heavy* for P below Q, and *empty set* otherwise) for every element R of *dyadic cell*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L126) · `OAI.RepeatedLocalization.FiniteEntropy.branch`

## *heavy*

*Setting B.* Let Q and R be elements of *dyadic cell*(n).

By definition, R is *heavy* for P below Q if and only if the following holds.

R *descends from* Q and the *level* of Q < the *level* of R and *mass threshold*(n, ((the *level* of R) − (the *level* of Q))₊) < the *real number value* of P(*cell region*(R)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L113) · `OAI.RepeatedLocalization.FiniteEntropy.Heavy`

## *residual event*

*Setting A.*

By definition, *residual event*(P, Q) = *cell region*(Q) ∖ *indexed union*((R ∈ ↥(the set of elements R of *dyadic cell*(n) such that R is *first heavy* for P below Q) ↦ *cell region*(R))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianFiniteEntropy.lean#L119) · `OAI.RepeatedLocalization.FiniteEntropy.residual`

## Labels

| Label | Lean constant |
|---|---|
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *absolutely continuous* | `MeasureTheory.Measure.AbsolutelyContinuous` |
| *attempt log* | `OAI.RepeatedLocalization.FiniteEntropy.Log` |
| *attempt outcome* | `OAI.RepeatedLocalization.FiniteEntropy.Letter` |
| *attempt result* | `OAI.RepeatedLocalization.FiniteEntropy.attemptLetter` |
| *branch event* | `OAI.RepeatedLocalization.FiniteEntropy.branch` |
| *cell region* | `OAI.RepeatedLocalization.cellSet` |
| *chosen witness of existence* | `Exists.choose` |
| *conditional measure* | `ProbabilityTheory.cond` |
| *coordinate vector* | `OAI.RepeatedLocalization.Coordinate` |
| *current cell* | `OAI.RepeatedLocalization.FiniteEntropy.State.cell` |
| *dependent pair* | `Sigma` |
| *depth* | `OAI.RepeatedLocalization.FiniteEntropy.depth` |
| *descends from* | `OAI.RepeatedLocalization.FiniteEntropy.Descendant` |
| *dyadic cell* | `OAI.RepeatedLocalization.Cell` |
| *empty set* | `EmptyCollection.emptyCollection` |
| *exp* | `Real.exp` |
| *extended positive part* | `ENNReal.ofReal` |
| *false* | `Bool.false` |
| *first heavy* | `OAI.RepeatedLocalization.FiniteEntropy.FirstHeavy` |
| *heavy* | `OAI.RepeatedLocalization.FiniteEntropy.Heavy` |
| *indexed union* | `Set.iUnion` |
| *integrable* | `MeasureTheory.Integrable` |
| *least witness* | `Nat.find` |
| *left fold* | `List.foldl` |
| *level* | `Sigma.fst` |
| *mass threshold* | `OAI.RepeatedLocalization.FiniteEntropy.threshold` |
| *measurable* | `Measurable` |
| *measure* | `MeasureTheory.Measure` |
| *mk* | `OAI.RepeatedLocalization.FiniteEntropy.State.mk` |
| *natural logarithm* | `Real.log` |
| *none* | `Option.none` |
| *number of attempts* | `OAI.RepeatedLocalization.FiniteEntropy.attempts` |
| *partial attempt log* | `OAI.RepeatedLocalization.FiniteEntropy.run` |
| *position* | `Sigma.snd` |
| *procedure state* | `OAI.RepeatedLocalization.FiniteEntropy.State` |
| *real number value* | `ENNReal.toReal` |
| *regular* | `OAI.RepeatedLocalization.FiniteEntropy.Regular` |
| *regularization statement* | `OAI.RepeatedLocalization.FiniteEntropy.FiniteEntropyStatement` |
| *relative entropy* | `InformationTheory.klDiv` |
| *residual event* | `OAI.RepeatedLocalization.FiniteEntropy.residual` |
| *some* | `Option.some` |
| *state after log* | `OAI.RepeatedLocalization.FiniteEntropy.state` |
| *state update* | `OAI.RepeatedLocalization.FiniteEntropy.update` |
| *stopped* | `OAI.RepeatedLocalization.FiniteEntropy.State.stopped` |
| *surviving event* | `OAI.RepeatedLocalization.FiniteEntropy.State.event` |
| *terminal attempt log* | `OAI.RepeatedLocalization.FiniteEntropy.terminalLog` |
| *terminal cell* | `OAI.RepeatedLocalization.FiniteEntropy.terminalCell` |
| *terminal law* | `OAI.RepeatedLocalization.FiniteEntropy.terminalLaw` |
| *terminates* | `OAI.RepeatedLocalization.FiniteEntropy.Terminates` |
| *true* | `Bool.true` |
| *uniform cell law* | `OAI.RepeatedLocalization.FiniteEntropy.uniformCell` |
