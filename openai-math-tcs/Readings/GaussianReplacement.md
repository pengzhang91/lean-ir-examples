# Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Declarations: ComparatorChallenges/GaussianReplacement.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## Throughout

Each setting below begins several readings on this page. A reading that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full reading.

### Setting A

Let d, m, r and q be natural numbers. Let W be a type that is a *measurable space*. Assume that W is *countable* and a *space with measurable singletons*.

Suppose that d, m, r and q are *admissible dimensions*.

Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(m, d))). Let M = *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), W, *rows*(m, d)), P). Let S be the *second marginal* of M. Assume that P is *a probability measure*. Let ν be an element of *measure*(the type ↥*unit sphere*(d)). Assume that ν is *a probability measure*.

Suppose that the *first marginal* of M = ν ⊗ *Gaussian rows law*(m, d).

Let H ∈ ℝ with ν ≤ *extended positive part*(H) • *uniform sphere prior*(d).

Suppose that the *Shannon entropy* of S ≠ ⊤.

Let ρ be a function from *message of positive mass*(S) to *measure*(the type ↥*unit sphere*(d)). Assume that ρ(w) *is a finite measure* for every element w of *message of positive mass*(S).

Suppose that ρ(w) is *absolutely continuous* with respect to *uniform sphere prior*(d) for every element w of *message of positive mass*(S).

Let B and D be functions from *message of positive mass*(S) to ℝ. Let C = *extended family*(S, B, 1). Let K = *extended family*(S, D, 1).

Suppose that 0 < B(w) for every element w of *message of positive mass*(S). Suppose that 0 < D(w) for every element w of *message of positive mass*(S). Suppose that ρ(w) has *local growth* of exponent m + r with constant B(w) for every element w of *message of positive mass*(S). Suppose that ρ(w) has *local growth* of exponent (d − 1)₊ with constant D(w) for every element w of *message of positive mass*(S). Suppose that ((sw₁, sw₂) ↦ *natural logarithm*(1 + *moment bound*(9, d, C(sw₂), K(sw₂)))) is *integrable* with respect to the *first marginal* of P.

## `mixedMomentMain`

*mixed moment statement* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L433) · `OAI.CurrentProjection.mixedMomentMain`

## `actualRowMain`

*Setting A.*

Then *actual row conclusion*(r, q, P, *extended family*(S, ρ, 0), C, K).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L436) · `OAI.CurrentProjection.actualRowMain`

## `actualRowRefinement`

Let d and m be natural numbers. Let G = *Gaussian rows law*(m, d). Let W and E be types in universes u_1 and u_2, respectively. Assume that W and E are both *measurable spaces*. Assume that W is *countable* and a *space with measurable singletons*. Assume that E is *countable* and a *space with measurable singletons*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(m, d))). Assume that P is *a probability measure*. Let e be a function from ↥*unit sphere*(d) × W to E.

Suppose that e is *measurable*. Suppose that the *Shannon entropy* of (the *second marginal* of *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), the type (W × E), *rows*(m, d)), *pushforward*((((p₁, p₂), p₃) ↦ ((p₁, p₂, e((p₁, p₂))), p₃)), P))) ≠ ⊤.

Then *row information*(*pushforward*((p ↦ (((the first component of (the first component of p)), (the second component of (the first component of p)), e((the first component of p))), (the second component of p))), P), G) = *row information*(P, G).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L457) · `OAI.CurrentProjection.actualRowRefinement`

## `actualRowSourceMain`

*Setting A.*

Then *actual row source conclusion*(r, q, P, *extended family*(S, ρ, 0), C, K).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L468) · `OAI.CurrentProjection.actualRowSourceMain`

## `actualRowSourceRefinement`

Let d and m be natural numbers. Let W and E be types in universes u_1 and u_2, respectively. Assume that W and E are both *measurable spaces*. Assume that W is *countable* and a *space with measurable singletons*. Assume that E is *countable* and a *space with measurable singletons*. Let P be an element of *measure*(the type ((↥*unit sphere*(d) × W) × *rows*(m, d))). Assume that P is *a probability measure*. Let ν be an element of *measure*(the type ↥*unit sphere*(d)). Assume that ν is *a probability measure*.

Suppose that the *first marginal* of *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), W, *rows*(m, d)), P) = ν ⊗ *Gaussian rows law*(m, d).

Let e be a function from ↥*unit sphere*(d) × W to E.

Suppose that e is *measurable*. Suppose that the *Shannon entropy* of (the *second marginal* of *pushforward*(*last-two swap*(the type ↥*unit sphere*(d), the type (W × E), *rows*(m, d)), *pushforward*((((p₁, p₂), p₃) ↦ ((p₁, p₂, e((p₁, p₂))), p₃)), P))) ≠ ⊤.

Then *conditional row information*(*pushforward*((p ↦ (((the first component of (the first component of p)), (the second component of (the first component of p)), e((the first component of p))), (the second component of p))), P)) = *conditional row information*(P).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L489) · `OAI.CurrentProjection.actualRowSourceRefinement`

## `criticalComparisonMain`

*critical comparison bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L502) · `OAI.CurrentProjection.criticalComparisonMain`

## `oneLevelComparisonMain`

*one-level comparison bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L505) · `OAI.CurrentProjection.oneLevelComparisonMain`

## `twoLabelComparisonMain`

*two-label comparison bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L508) · `OAI.CurrentProjection.twoLabelComparisonMain`

## `hybridBlockMain`

*hybrid block growth bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L511) · `OAI.CurrentProjection.hybridBlockMain`

## `fiberTwoPointMain`

*two-point fiber identity* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L514) · `OAI.CurrentProjection.fiberTwoPointMain`

## `fiberBlockMain`

*fiber block growth bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GaussianReplacement.lean#L517) · `OAI.CurrentProjection.fiberBlockMain`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *absolutely continuous* with respect to Y” stands for *absolutely continuous*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *Shannon entropy* of X” stands for *Shannon entropy*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Gaussian rows law* | `OAI.CurrentProjection.gaussianRows` |
| *Shannon entropy* | `OAI.CurrentProjection.shannonEntropy` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *absolutely continuous* | `MeasureTheory.Measure.AbsolutelyContinuous` |
| *actual row conclusion* | `OAI.CurrentProjection.ActualRowConclusion` |
| *actual row source conclusion* | `OAI.CurrentProjection.ActualRowSourceConclusion` |
| *admissible dimensions* | `OAI.CurrentProjection.AdmissibleDimensions` |
| *conditional row information* | `OAI.CurrentProjection.actualConditionalRowInformation` |
| *countable* | `Countable` |
| *critical comparison bound* | `OAI.CurrentProjection.CriticalComparisonMain` |
| *extended family* | `OAI.CurrentProjection.completeFamily` |
| *extended positive part* | `ENNReal.ofReal` |
| *fiber block growth bound* | `OAI.CurrentProjection.FiberBlockMain` |
| *first marginal* | `MeasureTheory.Measure.fst` |
| *hybrid block growth bound* | `OAI.CurrentProjection.HybridBlockMain` |
| *integrable* | `MeasureTheory.Integrable` |
| *is a finite measure* | `MeasureTheory.IsFiniteMeasure` |
| *last-two swap* | `OAI.CurrentProjection.swapLast` |
| *local growth* | `OAI.CurrentProjection.LocalGrowth` |
| *measurable* | `Measurable` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *message of positive mass* | `OAI.CurrentProjection.PositiveMessage` |
| *mixed moment statement* | `OAI.CurrentProjection.MixedMomentMain` |
| *moment bound* | `OAI.CurrentProjection.momentBound` |
| *natural logarithm* | `Real.log` |
| *one-level comparison bound* | `OAI.CurrentProjection.OneLevelComparisonMain` |
| *pushforward* | `MeasureTheory.Measure.map` |
| *row information* | `OAI.CurrentProjection.rowInformation` |
| *rows* | `OAI.CurrentProjection.Rows` |
| *second marginal* | `MeasureTheory.Measure.snd` |
| *space with measurable singletons* | `MeasurableSingletonClass` |
| *two-label comparison bound* | `OAI.CurrentProjection.TwoLabelComparisonMain` |
| *two-point fiber identity* | `OAI.CurrentProjection.FiberTwoPointMain` |
| *uniform sphere prior* | `OAI.CurrentProjection.uniformSphere` |
| *unit sphere* | `OAI.CurrentProjection.Sphere` |
