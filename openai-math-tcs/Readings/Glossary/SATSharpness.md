# Glossary · Limiting random SAT thresholds, sharp variance and computability (result 235)

Definitions of the labels in [the SATSharpness readings](../SATSharpness.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let u and s be natural numbers. Let S be a finite set of elements of *assignment*(u).

## *assignment*

Let n ∈ ℕ.

By definition, elements of *assignment*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L13) · `OAI.RandomKSAT.Assignment`

## *kill probability*

*Setting A.* Let g ∈ ℕ.

By definition, *kill probability*(u, s, S, g) = the *real number value* of *clause stream law*(u, s)((the set of elements ω of *clause stream*(u, s) such that it is not the case that S *survives* the first g clauses of ω)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L41) · `OAI.RandomKSAT.blockKill`

## *lifetime*

*Setting A.*

By definition, *lifetime*(u, s, S) = *infinite sum*((m ↦ *survival*(u, s, S, m)), *unconditional summation*(ℕ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L56) · `OAI.RandomKSAT.lifetime`

## *survives*

*Setting A.* Let ω be an element of *clause stream*(u, s). Let g ∈ ℕ.

By definition, S *survives* the first g clauses of ω if and only if the following holds.

There is an element a of *assignment*(u) with the following properties:
- a ∈ S.
- ω(i) *is satisfied by* a for every i < g.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L38) · `OAI.RandomKSAT.SetSAT`

## *clause stream*

Let n and k be natural numbers.

By definition, elements of *clause stream*(n, k) are sequences of elements of *clause*(n, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L31) · `OAI.RandomKSAT.Stream`

## *clause stream law*

Let n and k be natural numbers.

By definition, *clause stream law*(n, k) = *infinite product measure*((the constant function *uniform clause law*(n, k))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L35) · `OAI.RandomKSAT.streamLaw`

## *survival*

*Setting A.* Let m ∈ ℕ.

By definition, *survival*(u, s, S, m) = *iterate*(*one-clause average*(u, s), m, *nonempty indicator*(u), S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L53) · `OAI.RandomKSAT.survival`

## *clause*

Let n and k be natural numbers.

By definition, elements of *clause*(n, k) are elements of *dependent pair*((s ∈ ↥(the set of finite sets s of elements of {0, …, n − 1} such that #s = k) ↦ the type (↥(s : (Finset {0, …, n − 1})) → Bool))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L15) · `OAI.RandomKSAT.Clause`

## *is satisfied by*

Let n and k be natural numbers. Let c be an element of *clause*(n, k). Let a be an element of *assignment*(n).

By definition, c *is satisfied by* a if and only if the following holds.

There is a member v of (↑(the *first component* of c) : (Finset {0, …, n − 1})) such that a((↑v : {0, …, n − 1})) = *second component*(c, v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L28) · `OAI.RandomKSAT.Satisfies`

## *nonempty indicator*

Let u ∈ ℕ. Let S be a finite set of elements of *assignment*(u).

By definition, *nonempty indicator*(u, S) = (1 if S is *nonempty*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L51) · `OAI.RandomKSAT.alive`

## *uniform clause law*

Let n and k be natural numbers.

By definition, *uniform clause law*(n, k) = *uniform distribution on*(the universal set).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L33) · `OAI.RandomKSAT.clauseLaw`

## *one-clause average*

Let u and s be natural numbers. Let f be a function from finite sets of elements of *assignment*(u) to ℝ. Let S be a finite set of elements of *assignment*(u).

By definition, *one-clause average*(u, s, f, S) = *finite average*((c ∈ *clause*(u, s) ↦ f({x ∈ S : c *is satisfied by* x}))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L47) · `OAI.RandomKSAT.clauseStep`

## *finite average*

Let α be a finite type. Let f be a function from α to ℝ.

By definition, *finite average*(f) = (the sum of f(a) over all elements a of α) / (the number of elements of α).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L44) · `OAI.RandomKSAT.favg`

## Labels

| Label | Lean constant |
|---|---|
| *assignment* | `OAI.RandomKSAT.Assignment` |
| *clause* | `OAI.RandomKSAT.Clause` |
| *clause stream* | `OAI.RandomKSAT.Stream` |
| *clause stream law* | `OAI.RandomKSAT.streamLaw` |
| *dependent pair* | `Sigma` |
| *finite average* | `OAI.RandomKSAT.favg` |
| *first component* | `Sigma.fst` |
| *infinite product measure* | `MeasureTheory.Measure.infinitePi` |
| *infinite sum* | `tsum` |
| *is satisfied by* | `OAI.RandomKSAT.Satisfies` |
| *iterate* | `Nat.iterate` |
| *kill probability* | `OAI.RandomKSAT.blockKill` |
| *lifetime* | `OAI.RandomKSAT.lifetime` |
| *nonempty* | `Finset.Nonempty` |
| *nonempty indicator* | `OAI.RandomKSAT.alive` |
| *one-clause average* | `OAI.RandomKSAT.clauseStep` |
| *real number value* | `ENNReal.toReal` |
| *second component* | `Sigma.snd` |
| *survival* | `OAI.RandomKSAT.survival` |
| *survives* | `OAI.RandomKSAT.SetSAT` |
| *unconditional summation* | `SummationFilter.unconditional` |
| *uniform clause law* | `OAI.RandomKSAT.clauseLaw` |
| *uniform distribution on* | `ProbabilityTheory.uniformOn` |
