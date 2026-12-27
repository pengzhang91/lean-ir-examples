# Glossary · Limiting random SAT thresholds, sharp variance and computability (result 235)

Definitions of the labels in [the SATVariance readings](../SATVariance.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and k be natural numbers. Let ω be an element of *clause stream*(n, k).

## *clause stream law*

Let n and k be natural numbers.

By definition, *clause stream law*(n, k) = *infinite product measure*((the constant function *uniform clause law*(n, k))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L33) · `OAI.RandomKSAT.streamLaw`

## *clipped hitting time*

Let n and k be natural numbers. Let B ∈ ℝ. Let ω be an element of *clause stream*(n, k).

By definition, *clipped hitting time*(B, ω) = *natural value*(min(*first unsatisfiable prefix length*(ω), *clipping level*(n, B))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L46) · `OAI.RandomKSAT.T`

## *hitting time*

*Setting A.*

By definition, *hitting time*(ω) = *natural value*(*first unsatisfiable prefix length*(ω)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L42) · `OAI.RandomKSAT.H`

## *clause stream*

Let n and k be natural numbers.

By definition, elements of *clause stream*(n, k) are sequences of elements of *clause*(n, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L29) · `OAI.RandomKSAT.Stream`

## *clipping level*

Let n ∈ ℕ. Let B ∈ ℝ.

By definition, *clipping level*(n, B) = *floor*(B · n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L44) · `OAI.RandomKSAT.cap`

## *uniform clause law*

Let n and k be natural numbers.

By definition, *uniform clause law*(n, k) = *uniform distribution on*(the universal set).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L31) · `OAI.RandomKSAT.clauseLaw`

## *first unsatisfiable prefix length*

*Setting A.*

By definition, *first unsatisfiable prefix length*(ω) = the *infimum* of (the image of {m ∈ ℕ : the first m clauses of ω are not *jointly satisfiable*} under (m ∈ ℕ ↦ (m : *extended natural number*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L39) · `OAI.RandomKSAT.firstFailure`

## *clause*

Let n and k be natural numbers.

By definition, elements of *clause*(n, k) are elements of *dependent pair*((s ∈ ↥(the set of finite sets s of elements of {0, …, n − 1} such that #s = k) ↦ the type (↥(s : (Finset {0, …, n − 1})) → Bool))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L13) · `OAI.RandomKSAT.Clause`

## *jointly satisfiable*

*Setting A.* Let m ∈ ℕ.

By definition, the first m clauses of ω are *jointly satisfiable* if and only if the following holds.

There is an element a of *assignment*(n), depending only on n, k, ω and m, with the following property.

Let i ∈ ℕ.

Suppose that i < m.

Then ω(i) *is satisfied by* a.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L36) · `OAI.RandomKSAT.PrefixSAT`

## *assignment*

Let n ∈ ℕ.

By definition, elements of *assignment*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L11) · `OAI.RandomKSAT.Assignment`

## *is satisfied by*

Let n and k be natural numbers. Let c be an element of *clause*(n, k). Let a be an element of *assignment*(n).

By definition, c *is satisfied by* a if and only if the following holds.

There is a member v of (↑(the *first component* of c) : (Finset {0, …, n − 1})) such that a((↑v : {0, …, n − 1})) = *second component*(c, v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATVariance.lean#L26) · `OAI.RandomKSAT.Satisfies`

## Labels

| Label | Lean constant |
|---|---|
| *assignment* | `OAI.RandomKSAT.Assignment` |
| *clause* | `OAI.RandomKSAT.Clause` |
| *clause stream* | `OAI.RandomKSAT.Stream` |
| *clause stream law* | `OAI.RandomKSAT.streamLaw` |
| *clipped hitting time* | `OAI.RandomKSAT.T` |
| *clipping level* | `OAI.RandomKSAT.cap` |
| *dependent pair* | `Sigma` |
| *extended natural number* | `ENat` |
| *first component* | `Sigma.fst` |
| *first unsatisfiable prefix length* | `OAI.RandomKSAT.firstFailure` |
| *floor* | `Nat.floor` |
| *hitting time* | `OAI.RandomKSAT.H` |
| *infimum* | `InfSet.sInf` |
| *infinite product measure* | `MeasureTheory.Measure.infinitePi` |
| *is satisfied by* | `OAI.RandomKSAT.Satisfies` |
| *jointly satisfiable* | `OAI.RandomKSAT.PrefixSAT` |
| *natural value* | `ENat.toNat` |
| *second component* | `Sigma.snd` |
| *uniform clause law* | `OAI.RandomKSAT.clauseLaw` |
| *uniform distribution on* | `ProbabilityTheory.uniformOn` |
