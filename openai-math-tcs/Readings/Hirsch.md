# Strongly polynomial-time linear programming (result 380)

Declarations: ComparatorChallenges/Hirsch.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

Let k be a sequence of natural numbers.

Suppose that 0 < k(n) for every n ∈ ℕ. Suppose that k is *subpolynomial*.

Then there is a sequence family of *polytopes with objective* with the following properties:
- For all sufficiently large n ∈ ℕ, *point set*(*underlying polytope*(family(n))) is *simple* and *step graph*(*point set*(*underlying polytope*(family(n))), 1) is *connected* and *number of facets*(*underlying polytope*(family(n))) = n.
- (n ↦ *dimension*(*underlying polytope*(family(n)))) is *subpolynomial*.
- (n ↦ *step distance*(*underlying polytope*(family(n)), k(n), *maximizing vertex*(*chosen objective*(family(n))), *minimizing vertex*(*chosen objective*(family(n))))) is *superpolynomial*.
- Let α ∈ ℝ. Suppose that 0 < α. Suppose that α < 1. Let exponent ∈ ℝ. Then for all sufficiently large n ∈ ℕ, for all elements first and last of *polytope vertex set*(*underlying polytope*(family(n))), if (in ℝ, n<sup>−α</sup> ≤ *relative gap*(*chosen objective*(family(n)), first, last)), then in ℝ, n<sup>exponent</sup> ≤ *step distance*(*underlying polytope*(family(n)), k(n), first, last).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L108) · `OAI.Geometry.Hirsch.main`

## `theorem_1_1`

Let k be a sequence of natural numbers.

Suppose that 0 < k(n) for every n ∈ ℕ. Suppose that k is *subpolynomial*.

Then there is a sequence family of *polytopes with objective* with the following properties:
- For all sufficiently large n ∈ ℕ, *point set*(*underlying polytope*(family(n))) is *simple* and *step graph*(*point set*(*underlying polytope*(family(n))), 1) is *connected* and *number of facets*(*underlying polytope*(family(n))) = n.
- (n ↦ *dimension*(*underlying polytope*(family(n)))) is *subpolynomial*.
- (n ↦ *diameter*(*step graph*(*point set*(*underlying polytope*(family(n))), k(n)))) is *superpolynomial*.
- Let α ∈ ℝ. Suppose that 0 < α. Suppose that α < 1. Let exponent ∈ ℝ. Then for all sufficiently large n ∈ ℕ, for all elements first and last of *polytope vertex set*(*underlying polytope*(family(n))), if (in ℝ, n<sup>−α</sup> ≤ *relative gap*(*chosen objective*(family(n)), first, last)), then in ℝ, n<sup>exponent</sup> ≤ *step distance*(*underlying polytope*(family(n)), k(n), first, last).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L121) · `OAI.Geometry.Hirsch.theorem_1_1`

## `superpolynomial_graph_diameter`

There is a sequence family of *rational polytopes* with the following property. (for all sufficiently large n ∈ ℕ, *point set*(family(n)) is *simple* and *step graph*(*point set*(family(n)), 1) is *connected* and *number of facets*(family(n)) = n) and (n ↦ *dimension*(family(n))) is *subpolynomial* and (n ↦ *diameter*(*step graph*(*point set*(family(n)), 1))) is *superpolynomial*.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L132) · `OAI.Geometry.Hirsch.superpolynomial_graph_diameter`

## `graph_diameter_beats_polynomials`

There is a sequence family of *rational polytopes* with the following properties:
- For all sufficiently large n ∈ ℕ, *point set*(family(n)) is *simple* and *step graph*(*point set*(family(n)), 1) is *connected* and *number of facets*(family(n)) = n.
- (n ↦ *dimension*(family(n))) is *subpolynomial*.
- For every *polynomial* p over ℝ, for all sufficiently large n ∈ ℕ, in ℝ, (the value of p at (n : ℝ)) < *diameter*(*step graph*(*point set*(family(n)), 1)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L140) · `OAI.Geometry.Hirsch.graph_diameter_beats_polynomials`

## `not_polynomialHirsch`

There is no coeff ∈ ℕ such that there is power ∈ ℕ such that for every *rational polytope* poly, if *point set*(poly) is *simple*, then if *step graph*(*point set*(poly), 1) is *connected*, then for all elements first and last of *polytope vertex set*(poly), *step distance*(poly, 1, first, last) ≤ coeff · (*number of facets*(poly) + 1)<sup>power</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L148) · `OAI.Geometry.Hirsch.not_polynomialHirsch`

## `theorem_1_2`

Let a and b be real numbers.

Suppose that 0 < a. Suppose that 0 < b.

Then there are c, δ ∈ ℝ with the following properties:
- 0 < c.
- 0 < δ.
- There is threshold ∈ ℕ, depending only on a, b, c and δ, with the following property. Let d ∈ ℕ. Let e ∈ ℕ with threshold ≤ min(d, e). There is a *rational polytope* poly with the following properties:
  - *point set*(poly) is *simple*.
  - *step graph*(*point set*(poly), 1) is *connected*.
  - *dimension*(poly) = d.
  - *number of facets*(poly) = d + e.
  - There are elements first and last of *polytope vertex set*(poly) with the following property. In ℝ, c · e · min((e : ℝ)<sup>a</sup>, (d : ℝ)<sup>b</sup>) ≤ *step distance*(poly, *floor*((min(d, e) : ℝ)<sup>δ</sup>), first, last).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Hirsch.lean#L153) · `OAI.Geometry.Hirsch.theorem_1_2`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *chosen objective* | `OAI.Geometry.Hirsch.Example.obj` |
| *connected* | `SimpleGraph.Connected` |
| *diameter* | `SimpleGraph.diam` |
| *dimension* | `OAI.Geometry.Hirsch.Polytope.dimension` |
| *floor* | `Nat.floor` |
| *maximizing vertex* | `OAI.Geometry.Hirsch.Polytope.Objective.high` |
| *minimizing vertex* | `OAI.Geometry.Hirsch.Polytope.Objective.low` |
| *number of facets* | `OAI.Geometry.Hirsch.Polytope.facetCount` |
| *point set* | `OAI.Geometry.Hirsch.Polytope.body` |
| *polynomial* | `Polynomial` |
| *polytope vertex set* | `OAI.Geometry.Hirsch.Polytope.V` |
| *polytope with objective* | `OAI.Geometry.Hirsch.Example` |
| *rational polytope* | `OAI.Geometry.Hirsch.Polytope` |
| *relative gap* | `OAI.Geometry.Hirsch.Polytope.Objective.gap` |
| *simple* | `OAI.Geometry.Hirsch.Simple` |
| *step distance* | `OAI.Geometry.Hirsch.Polytope.dist` |
| *step graph* | `OAI.Geometry.Hirsch.graph` |
| *subpolynomial* | `OAI.Geometry.Hirsch.Subpolynomial` |
| *superpolynomial* | `OAI.Geometry.Hirsch.Superpolynomial` |
| *underlying polytope* | `OAI.Geometry.Hirsch.Example.poly` |
