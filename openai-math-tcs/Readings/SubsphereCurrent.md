# Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Declarations: ComparatorChallenges/SubsphereCurrent.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `full_current_main_scope`

All of the following hold:
- *explicit-constant lower bound* holds.
- *radius-weighted block estimate* holds.
- *success one-half lower bound* holds.
- *affine subsphere estimate* holds.
- *dimension estimate* holds.
- Let E be a finite-dimensional real inner product space. Assume that E is a *measurable space* and a *Borel space*. Then E *satisfies the beta-mixture comparison*.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubsphereCurrent.lean#L442) · `OAI.SubsphereCurrent.full_current_main_scope`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Borel space* | `BorelSpace` |
| *affine subsphere estimate* | `OAI.SubsphereCurrent.Affine.AllAffineFullEstimate` |
| *dimension estimate* | `OAI.SubsphereCurrent.Fixed.DimensionEstimate` |
| *explicit-constant lower bound* | `OAI.SubsphereCurrent.ExplicitPrecision` |
| *measurable space* | `MeasurableSpace` |
| *radius-weighted block estimate* | `OAI.SubsphereCurrent.Weighted.RadiusWeightedFullEstimate` |
| *satisfies the beta-mixture comparison* | `OAI.SubsphereCurrent.Mixture.MixtureEstimate` |
| *success one-half lower bound* | `OAI.SubsphereCurrent.HalfPrecision` |
