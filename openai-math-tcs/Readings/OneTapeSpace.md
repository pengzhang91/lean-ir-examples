# One-tape time simulation in two-fifths-power space (result 137)

Declarations: ComparatorChallenges/OneTapeSpace.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## Throughout

Each setting below begins several readings on this page. A reading that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full reading.

### Setting A

Let X be a type. Let M be an element of *one-tape machine*(X). Assume that X is *finitely enumerated*. Let A be an element of *work-tape machine*(X, *argument tag*, *tape alphabet*(M)). Let p and q be real numbers.

Suppose that in ℝ, 1 ≤ p. Suppose that in ℝ, 1 ≤ q.

## `capped`

*Setting A.*

Then there are an element N of *work-tape machine*(X, *one-element type*, the type (*control state set*(M) × Bool)), C ∈ ℕ and c ∈ ℝ with the following properties:
- In ℝ, 0 < c.
- Let x be a word over X. Let T ≥ 2. Suppose that *polylogarithmic-space access*(M, A, p, q, x, T). Then there is b ∈ ℕ such that N *returns* *outcome at time*(M, x, T) on *binary input*(x, (the constant function T)) within b bits and in ℝ, b ≤ c · T<sup>(2 : ℝ) / (5 : ℝ)</sup> · (*natural logarithm*(T + 2) / *natural logarithm*(2))<sup>C</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L258) · `OAI.Fifths.Single.capped`

## `unknown`

*Setting A.*

Then there are an element N of *work-tape machine*(X, *empty type*, the type (*control state set*(M) × Bool)), C ∈ ℕ and c ∈ ℝ with the following properties:
- In ℝ, 0 < c.
- Let x be a word over X. Suppose that for every T ≥ 2, *polylogarithmic-space access*(M, A, p, q, x, T). Let t ∈ ℕ. Suppose that (the second component of *outcome at time*(M, x, t)) = *true*. Then there is b ∈ ℕ such that N *returns* *outcome at time*(M, x, t) on (the *input data* whose *public word* is x and whose *argument word* is *function from the empty type*) within b bits and in ℝ, b ≤ c · (t + 2)<sup>(2 : ℝ) / (5 : ℝ)</sup> · (*natural logarithm*(t + 2) / *natural logarithm*(2))<sup>C</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L265) · `OAI.Fifths.Single.unknown`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *returns* Z on Y within W bits” stands for *returns*(X, Y, Z, W). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *argument tag* | `OAI.Fifths.Single.Arg` |
| *argument word* | `OAI.Fifths.Inputs.arg` |
| *binary input* | `OAI.Fifths.binaryIn` |
| *control state set* | `OAI.Fifths.Single.Q` |
| *empty type* | `Empty` |
| *finitely enumerated* | `Fintype` |
| *function from the empty type* | `Empty.elim` |
| *input data* | `OAI.Fifths.Inputs` |
| *natural logarithm* | `Real.log` |
| *one-element type* | `Unit` |
| *one-tape machine* | `OAI.Fifths.Single` |
| *outcome at time* | `OAI.Fifths.Single.outcome` |
| *polylogarithmic-space access* | `OAI.Fifths.Single.Access` |
| *public word* | `OAI.Fifths.Inputs.publicWord` |
| *returns* | `OAI.Fifths.TM.Within` |
| *tape alphabet* | `OAI.Fifths.Single.A` |
| *true* | `Bool.true` |
| *work-tape machine* | `OAI.Fifths.TM` |
