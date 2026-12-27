# A cubic permanent–determinant lower bound (result 108)

Declarations: ComparatorChallenges/SmoothInitialForm.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `smooth_initial_form_lower_bound`

Let d and r be natural numbers. Let H = *homogeneous component*(r). Let g be an element of *multivariate polynomial ring*({0, …, d − 1}, ℂ). Let a be a function from {0, …, d − 1} to ℂ.

Suppose that 2 ≤ d. Suppose that 2 ≤ r. Suppose that H(*affine substitution*(a, (i ↦ (j ↦ (1 if i = j, and 0 otherwise))))(g)) ≠ 0. Suppose that *homogeneous component*(j)(*affine substitution*(a, (i ↦ (j_1 ↦ (1 if i = j_1, and 0 otherwise))))(g)) = 0 for every j < r. Suppose that for every function y from {0, …, d − 1} to ℂ, if *evaluation at*(y)(H(*affine substitution*(a, (i ↦ (j ↦ (1 if i = j, and 0 otherwise))))(g))) = 0, then if (*evaluation at*(y)(*partial derivative*(i)(H(*affine substitution*(a, (i_1 ↦ (j ↦ (1 if i_1 = j, and 0 otherwise))))(g)))) = 0 for every i ∈ {0, …, d − 1}), then y = 0.

Let n ∈ ℕ.

All of the following hold:
- Suppose that g has a *border determinantal representation* of size n. Then (r − 1)₊ · (d − 1)₊ / (4 · *exp*(1)) ≤ n.
- Suppose that g has an *exact determinantal representation* of size n. Then (r − 1)₊ · (d − 1)₊ / (4 · *exp*(1)) ≤ n.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SmoothInitialForm.lean#L35) · `OAI.PermanentBorder.smooth_initial_form_lower_bound`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y has a *border determinantal representation* of size X” stands for *border determinantal representation*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *affine substitution* | `OAI.PermanentBorder.affineSubstitution` |
| *border determinantal representation* | `OAI.PermanentBorder.HasBorderDeterminant` |
| *evaluation at* | `MvPolynomial.eval` |
| *exact determinantal representation* | `OAI.PermanentBorder.HasExactDeterminant` |
| *exp* | `Real.exp` |
| *homogeneous component* | `MvPolynomial.homogeneousComponent` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *partial derivative* | `MvPolynomial.pderiv` |
