# Exact square and rectangular matrix multiplication exponents over every field (result 107)

Declarations: ComparatorChallenges/MatrixExponent.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `square_exponent`

Let F be a type that is a *field*.

Then *matrix multiplication exponent*(F, 1, 1, 1) = 9 / 4.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L107) · `OAI.LinearAlgebra.SpectralBooks.square_exponent`

## `dual_exponent`

Let F be a type that is a *field*.

Then *dual matrix multiplication exponent*(F) = 1 / 2.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L118) · `OAI.LinearAlgebra.SpectralBooks.dual_exponent`

## `rectangular_exponent`

Let F be a type that is a *field*. Let a, b and c be real numbers. Let A = max(a, 0). Let B = max(b, 0). Let C = max(c, 0). Let x = max(A, max(B, C)). Let z = min(A, min(B, C)). Let y = A + B + C − x − z.

Then *matrix multiplication exponent*(F, a, b, c) = x + y + max((x + y) · z − x · y, 0)<sup>2</sup> / (4 · x · y · z).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L123) · `OAI.LinearAlgebra.SpectralBooks.rectangular_exponent`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *dual matrix multiplication exponent* | `OAI.LinearAlgebra.SpectralBooks.formalAlpha` |
| *field* | `Field` |
| *matrix multiplication exponent* | `OAI.LinearAlgebra.SpectralBooks.formalOmega` |
