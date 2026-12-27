# Glossary · Exponential semidefinite complexity of perfect matching (result 126)

Definitions of the labels in [the MatchingAffineLift readings](../MatchingAffineLift.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *exact affine semidefinite lift*

Let n and r be natural numbers.

By definition, the perfect matching polytope on n vertices has an *exact affine semidefinite lift* of size r if and only if the following holds.

There are an element L of *affine subspace*(ℝ, *matrix*({0, …, r − 1}, {0, …, r − 1}, ℝ)) and an element T of *affine map*(ℝ, *matrix*({0, …, r − 1}, {0, …, r − 1}, ℝ), the type (*edge*(n) → ℝ)) with the following property. (the image of (the set of X ∈ L such that X is *positive semidefinite*) under T) = *perfect matching polytope*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L22) · `OAI.PerfectMatchingPSD.HasAffineLift`

## *edge*

Let n ∈ ℕ.

By definition, elements of *edge*(n) are members of (the set of pairs p in {0, …, n − 1} × {0, …, n − 1} such that (the first component of p) < (the second component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L7) · `OAI.PerfectMatchingPSD.Edge`

## *perfect matching polytope*

Let n ∈ ℕ.

By definition, *perfect matching polytope*(n) = *convex hull*(ℝ)(*range*(*indicator vector*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L19) · `OAI.PerfectMatchingPSD.matchingPolytope`

## *indicator vector*

Let n ∈ ℕ. Let M be an element of *perfect matching*(n). Let e be an element of *edge*(n).

By definition, *indicator vector*(M, e) = (1 if e ∈ (M : (Finset *edge*(n))), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L15) · `OAI.PerfectMatchingPSD.matchingPoint`

## *perfect matching*

Let n ∈ ℕ.

By definition, elements of *perfect matching*(n) are members of (the set of finite sets M of elements of *edge*(n) such that M is *a perfect matching*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingAffineLift.lean#L12) · `OAI.PerfectMatchingPSD.PerfectMatching`

## Labels without a checked definition

- *a perfect matching* `OAI.PerfectMatchingPSD.IsPerfectMatching`: no checked reading yet (Lean: kernel mismatch: statement mismatch for 'IRGlossary.OAI.PerfectMatchingPSD.IsPerfectMatching')

## Labels

| Label | Lean constant |
|---|---|
| *a perfect matching* | `OAI.PerfectMatchingPSD.IsPerfectMatching` |
| *affine map* | `AffineMap` |
| *affine subspace* | `AffineSubspace` |
| *convex hull* | `convexHull` |
| *edge* | `OAI.PerfectMatchingPSD.Edge` |
| *exact affine semidefinite lift* | `OAI.PerfectMatchingPSD.HasAffineLift` |
| *indicator vector* | `OAI.PerfectMatchingPSD.matchingPoint` |
| *matrix* | `Matrix` |
| *perfect matching* | `OAI.PerfectMatchingPSD.PerfectMatching` |
| *perfect matching polytope* | `OAI.PerfectMatchingPSD.matchingPolytope` |
| *positive semidefinite* | `Matrix.PosSemidef` |
| *range* | `Set.range` |
