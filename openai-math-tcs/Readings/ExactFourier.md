# Exact Fourier transforms, batched circuits, and uniform algorithms (result 130)

Declarations: ComparatorChallenges/ExactFourier.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main_theorem`

*subsequential savings for exact DFT circuits* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L57) · `OAI.ExactFourier.main_theorem`

## `fourierComplexity`

*two-sided Fourier complexity bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L245) · `OAI.LinearAlgebra.FiniteFourier.fourierComplexity`

## `batchedFourierComplexity`

*two-sided batched Fourier complexity bound* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L310) · `OAI.LinearAlgebra.FiniteFourier.batchedFourierComplexity`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *subsequential savings for exact DFT circuits* | `OAI.ExactFourier.MainStatement` |
| *two-sided Fourier complexity bound* | `OAI.LinearAlgebra.FiniteFourier.FourierComplexityTheorem` |
| *two-sided batched Fourier complexity bound* | `OAI.LinearAlgebra.FiniteFourier.BatchedFourierComplexityTheorem` |
