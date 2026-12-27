# Uniform black-box noncommutative identity testing across characteristics (result 116)

Declarations: ComparatorChallenges/FormulaHitting.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `universal_hitting`

Let n and s be natural numbers.

Suppose that 1 ≤ n. Suppose that 1 ≤ s.

Let F be a type that is a *field*. Assume that F *has characteristic zero*. Let f be an element of *noncommutative formula*(F, n) with *size*(f) ≤ s.

Suppose that there is a list w of elements of {0, …, n − 1} such that *word coefficient*(f, w) ≠ 0.

Then *evaluation*(*scalar matrix map*({0, …, (1 if n = 1 and s = 1, and 2 · n · s<sup>2</sup> otherwise) − 1}), (i ↦ (r ↦ (q ↦ *image in the field*(*hitting matrices*(n, s, i, r, q))))), f) ≠ 0.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L57) · `OAI.NCHitting.universal_hitting`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *evaluation* | `OAI.NCHitting.Formula.eval` |
| *field* | `Field` |
| *has characteristic zero* | `CharZero` |
| *hitting matrices* | `OAI.NCHitting.generator` |
| *image in the field* | `Rat.cast` |
| *noncommutative formula* | `OAI.NCHitting.Formula` |
| *scalar matrix map* | `Matrix.scalar` |
| *size* | `OAI.NCHitting.Formula.size` |
| *word coefficient* | `OAI.NCHitting.Formula.coeff` |
