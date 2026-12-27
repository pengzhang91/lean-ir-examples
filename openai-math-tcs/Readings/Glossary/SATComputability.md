# Glossary · Limiting random SAT thresholds, sharp variance and computability (result 235)

Definitions of the labels in [the SATComputability readings](../SATComputability.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *computable random SAT threshold*

By definition, *computable random SAT threshold* holds if and only if the following holds.

There are α ∈ ℝ, a sequence q of rational numbers and a *partial recursive program* c with the following properties:
- 0 < α.
- Let a ∈ ℝ with 0 ≤ a. Suppose that a < α. Then *satisfiability probability*(n, 3, *floor*(a · n)) → 1 as n → ∞ in ℕ.
- Let a ∈ ℝ. Suppose that α < a. Then *satisfiability probability*(n, 3, *floor*(a · n)) → 0 as n → ∞ in ℕ.
- (r ↦ *natural-number code*(q(r))) is *computable*.
- *result of running*(c, r) = *defined result*(*natural-number code*(q(r))) for every r ∈ ℕ.
- |*real value*(q(r)) − α| ≤ (2<sup>r</sup>)⁻¹ for every r ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L34) · `OAI.FixedClauseThreshold.Computability.MainStatement`

## *satisfiability probability*

Let n, k and m be natural numbers.

By definition, *satisfiability probability*(n, k, m) = (the number of elements of ↥(the set of elements F of *formula*(n, k, m) such that F is *satisfiable*)) / (the number of elements of *formula*(n, k, m)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L23) · `OAI.FixedClauseThreshold.properSATProbability`

## *formula*

Let n, k and m be natural numbers.

By definition, elements of *formula*(n, k, m) are functions from {0, …, m − 1} to *proper clause*(n, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L12) · `OAI.FixedClauseThreshold.Formula`

## *satisfiable*

Let n, k and m be natural numbers. Let F be an element of *formula*(n, k, m).

By definition, F is *satisfiable* if and only if the following holds.

There is an element σ of *assignment*(n) such that σ *satisfies* F.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L20) · `OAI.FixedClauseThreshold.Satisfiable`

## *assignment*

Let n ∈ ℕ.

By definition, elements of *assignment*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L7) · `OAI.FixedClauseThreshold.Assignment`

## *proper clause*

Let n and k be natural numbers.

By definition, elements of *proper clause*(n, k) are members of (the set of functions C from {0, …, n − 1} to optional elements of Bool such that (the number of i ∈ {0, …, n − 1} such that *has a value*(C(i)) = *true*) = k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L9) · `OAI.FixedClauseThreshold.ProperClause`

## *satisfies*

Let n, k and m be natural numbers. Let σ be an element of *assignment*(n). Let F be an element of *formula*(n, k, m).

By definition, σ *satisfies* F if and only if the following holds.

Let j ∈ {0, …, m − 1}.

Then σ *satisfies clause* F(j).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L17) · `OAI.FixedClauseThreshold.Satisfies`

## *satisfies clause*

Let n and k be natural numbers. Let σ be an element of *assignment*(n). Let C be an element of *proper clause*(n, k).

By definition, σ *satisfies clause* C if and only if the following holds.

There is i ∈ {0, …, n − 1} such that *underlying element*(C, i) = *some*(σ(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATComputability.lean#L14) · `OAI.FixedClauseThreshold.SatisfiesClause`

## Labels

| Label | Lean constant |
|---|---|
| *assignment* | `OAI.FixedClauseThreshold.Assignment` |
| *computable* | `Computable` |
| *computable random SAT threshold* | `OAI.FixedClauseThreshold.Computability.MainStatement` |
| *defined result* | `Part.some` |
| *floor* | `Nat.floor` |
| *formula* | `OAI.FixedClauseThreshold.Formula` |
| *has a value* | `Option.isSome` |
| *natural-number code* | `Encodable.encode` |
| *partial recursive program* | `Nat.Partrec.Code` |
| *proper clause* | `OAI.FixedClauseThreshold.ProperClause` |
| *real value* | `Rat.cast` |
| *result of running* | `Nat.Partrec.Code.eval` |
| *satisfiability probability* | `OAI.FixedClauseThreshold.properSATProbability` |
| *satisfiable* | `OAI.FixedClauseThreshold.Satisfiable` |
| *satisfies* | `OAI.FixedClauseThreshold.Satisfies` |
| *satisfies clause* | `OAI.FixedClauseThreshold.SatisfiesClause` |
| *some* | `Option.some` |
| *true* | `Bool.true` |
| *underlying element* | `Subtype.val` |
