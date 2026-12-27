# Quantitative trace-reconstruction bounds with a uniform decoder (result 122)

Declarations: ComparatorChallenges/TraceReconstruction.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `quantitative_sample_lower_bound`

Let s and c be real numbers.

Suppose that s ∈ the interval (0, 1]. Suppose that c ∈ the open interval (0, 1 / (4 · *natural logarithm*(2))).

Let n be a sequence of natural numbers. Let q be a sequence of real numbers.

Suppose that n *tends to* (*filter at infinity*) along *filter at infinity*. Suppose that q(k) ∈ the open interval (0, 1) for every k ∈ ℕ. Suppose that q(k)<sup>3</sup> · *natural logarithm*(n(k)) → ∞ as k → ∞ in ℕ.

Then for all sufficiently large k ∈ ℕ, *extended positive part*(n(k)<sup>c · *natural logarithm*(q(k)<sup>3</sup> · *natural logarithm*(n(k)))</sup>) ≤ *sample complexity*(n(k), q(k), s).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L62) · `OAI.TraceReconstruction.quantitative_sample_lower_bound`

## `superpolynomial_one_trace`

Let q ∈ the open interval (0, 1). Let C ∈ ℝ.

Suppose that 0 < C.

Then n<sup>C</sup> · *minimum trace-law distance*(n, q) → 0 as n → ∞ in ℕ.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L74) · `OAI.TraceReconstruction.superpolynomial_one_trace`

## `superpolynomial_sample_complexity`

Let q ∈ the open interval (0, 1). Let s ∈ the interval (0, 1]. Let C ∈ ℝ.

Suppose that 0 < C.

Then *sample complexity*(n, q, s) / *extended positive part*(n<sup>C</sup>) → ⊤ as n → ∞ in ℕ.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L79) · `OAI.TraceReconstruction.superpolynomial_sample_complexity`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *tends to* Z along Y” stands for *tends to*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *extended positive part* | `ENNReal.ofReal` |
| *filter at infinity* | `Filter.atTop` |
| *minimum trace-law distance* | `OAI.TraceReconstruction.minTraceTV` |
| *natural logarithm* | `Real.log` |
| *sample complexity* | `OAI.TraceReconstruction.sampleComplexity` |
| *tends to* | `Filter.Tendsto` |
