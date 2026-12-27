# Glossary · Exponential semidefinite complexity of perfect matching (result 126)

Definitions of the labels in [the MatchingPSD readings](../MatchingPSD.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *PSD rank*

Let n ∈ ℕ.

By definition, *PSD rank*(n) = the *infimum* of {r ∈ ℕ : 0 < r and the slack matrix on n vertices has a *PSD factorization* of size r}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L40) · `OAI.PerfectMatchingPSD.psdRank`

## *PSD factorization*

Let n and r be natural numbers.

By definition, the slack matrix on n vertices has a *PSD factorization* of size r if and only if the following holds.

There are a function A from *slack matrix row*(n) to *matrix*({0, …, r − 1}, {0, …, r − 1}, ℝ) and a function B from *perfect matching*(n) to *matrix*({0, …, r − 1}, {0, …, r − 1}, ℝ) with the following properties:
- A(i) is *positive semidefinite* for every element i of *slack matrix row*(n).
- B(M) is *positive semidefinite* for every element M of *perfect matching*(n).
- Let i be an element of *slack matrix row*(n). Let M be an element of *perfect matching*(n). Then *slack*(i, M) = *trace*(A(i) · B(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L33) · `OAI.PerfectMatchingPSD.HasFactorization`

## *perfect matching*

Let n ∈ ℕ.

By definition, elements of *perfect matching*(n) are members of (the set of finite sets M of elements of *edge*(n) such that M is *a perfect matching*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L12) · `OAI.PerfectMatchingPSD.PerfectMatching`

## *slack matrix row*

Let n ∈ ℕ.

By definition, elements of *slack matrix row*(n) are elements of *edge*(n) ⊕ *odd cut*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L17) · `OAI.PerfectMatchingPSD.Row`

## *slack*

Let n ∈ ℕ. Let M be an element of *perfect matching*(n).

All of the following hold:
- *slack*(*left injection*(e), M) = (1 if e ∈ (M : (Finset *edge*(n))), and 0 otherwise) for every element e of *edge*(n).
- For every element U of *odd cut*(n), in ℝ, *slack*(*right injection*(U), M) = *number of crossing edges*((U : (Finset {0, …, n − 1})), M) − 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L27) · `OAI.PerfectMatchingPSD.slack`

## *edge*

Let n ∈ ℕ.

By definition, elements of *edge*(n) are members of (the set of pairs p in {0, …, n − 1} × {0, …, n − 1} such that (the first component of p) < (the second component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L7) · `OAI.PerfectMatchingPSD.Edge`

## *odd cut*

Let n ∈ ℕ.

By definition, elements of *odd cut*(n) are members of (the set of finite sets U of elements of {0, …, n − 1} such that #U is *odd*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L15) · `OAI.PerfectMatchingPSD.OddCut`

## *number of crossing edges*

Let n ∈ ℕ. Let U be a finite set of elements of {0, …, n − 1}. Let M be an element of *perfect matching*(n).

By definition, *number of crossing edges*(U, M) = #{x ∈ M : x *crosses* U}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L22) · `OAI.PerfectMatchingPSD.crossingCount`

## *crosses*

Let n ∈ ℕ. Let U be a finite set of elements of {0, …, n − 1}. Let e be an element of *edge*(n).

By definition, e *crosses* U if and only if the following holds.

Exactly one of the following holds:
- (the first component of (e : ({0, …, n − 1} × {0, …, n − 1}))) ∈ U.
- (the second component of (e : ({0, …, n − 1} × {0, …, n − 1}))) ∈ U.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingPSD.lean#L19) · `OAI.PerfectMatchingPSD.Crosses`

## Labels without a checked definition

- *a perfect matching* `OAI.PerfectMatchingPSD.IsPerfectMatching`: no checked reading yet (Lean: kernel mismatch: statement mismatch for 'IRGlossary.OAI.PerfectMatchingPSD.IsPerfectMatching')

## Labels

| Label | Lean constant |
|---|---|
| *PSD factorization* | `OAI.PerfectMatchingPSD.HasFactorization` |
| *PSD rank* | `OAI.PerfectMatchingPSD.psdRank` |
| *a perfect matching* | `OAI.PerfectMatchingPSD.IsPerfectMatching` |
| *crosses* | `OAI.PerfectMatchingPSD.Crosses` |
| *edge* | `OAI.PerfectMatchingPSD.Edge` |
| *infimum* | `InfSet.sInf` |
| *left injection* | `Sum.inl` |
| *matrix* | `Matrix` |
| *number of crossing edges* | `OAI.PerfectMatchingPSD.crossingCount` |
| *odd* | `Odd` |
| *odd cut* | `OAI.PerfectMatchingPSD.OddCut` |
| *perfect matching* | `OAI.PerfectMatchingPSD.PerfectMatching` |
| *positive semidefinite* | `Matrix.PosSemidef` |
| *right injection* | `Sum.inr` |
| *slack* | `OAI.PerfectMatchingPSD.slack` |
| *slack matrix row* | `OAI.PerfectMatchingPSD.Row` |
| *trace* | `Matrix.trace` |
