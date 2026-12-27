# Glossary · Quantitative trace-reconstruction bounds with a uniform decoder (result 122)

Definitions of the labels in [the TraceReconstruction readings](../TraceReconstruction.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *minimum trace-law distance*

Let n ∈ ℕ. Let q ∈ ℝ.

By definition, *minimum trace-law distance*(n, q) = the *infimum* of {t ∈ ℝ : there are elements x and y of *binary word*(n) such that x ≠ y and t = *trace-law distance*(q, x, y)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L55) · `OAI.TraceReconstruction.minTraceTV`

## *sample complexity*

Let n ∈ ℕ. Let q and s be real numbers.

By definition, *sample complexity*(n, q, s) = the *infimum* of {t ∈ [0, ∞] : there is m ∈ ℕ such that m traces *suffice* for words of length n with deletion probability q and success probability at least s and t = m}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L51) · `OAI.TraceReconstruction.sampleComplexity`

## *suffice*

Let n ∈ ℕ. Let q and s be real numbers. Let m ∈ ℕ.

By definition, m traces *suffice* for words of length n with deletion probability q and success probability at least s if and only if the following holds.

There is a function A from ({0, …, m − 1} → *trace*) and *binary word*(n) to ℝ with the following properties:
- A is *a randomized decoder*.
- s ≤ *success probability*(q, A, x) for every element x of *binary word*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L47) · `OAI.TraceReconstruction.SufficientBudget`

## *binary word*

Let n ∈ ℕ.

By definition, elements of *binary word*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L10) · `OAI.TraceReconstruction.Word`

## *trace-law distance*

Let n ∈ ℕ. Let q ∈ ℝ. Let x and y be elements of *binary word*(n).

By definition, *trace-law distance*(q, x, y) = (1 / 2) · (the sum of |*trace probability*(q, x, w) − *trace probability*(q, y, w)| over all w ∈ *traces up to length*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L31) · `OAI.TraceReconstruction.traceTV`

## *a randomized decoder*

Let n and m be natural numbers. Let A be a function from ({0, …, m − 1} → *trace*) and *binary word*(n) to ℝ.

By definition, A is *a randomized decoder* if and only if the following holds.

All of the following hold:
- Let z be a function from {0, …, m − 1} to *trace*. Let x be an element of *binary word*(n). Then 0 ≤ A(z, x).
- (the sum of A(z, x) over all elements x of *binary word*(n)) = 1 for every function z from {0, …, m − 1} to *trace*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L35) · `OAI.TraceReconstruction.IsEstimator`

## *trace*

By definition, *traces* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L12) · `OAI.TraceReconstruction.Trace`

## *success probability*

Let n and m be natural numbers. Let q ∈ ℝ. Let A be a function from ({0, …, m − 1} → *trace*) and *binary word*(n) to ℝ. Let x be an element of *binary word*(n).

By definition, *success probability*(q, A, x) = (the sum of ((the product of *mask probability*(q, a(j)) over all j ∈ {0, …, m − 1}) · A((j ↦ *kept subsequence*(x, a(j))), x)) over all functions a from {0, …, m − 1} to *deletion mask*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L40) · `OAI.TraceReconstruction.reconstructionSuccess`

## *trace probability*

Let n ∈ ℕ. Let q ∈ ℝ. Let x be an element of *binary word*(n). Let w be a *trace*.

By definition, *trace probability*(q, x, w) = (the sum of (*mask probability*(q, a) if *kept subsequence*(x, a) = w, and 0 otherwise) over all elements a of *deletion mask*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L22) · `OAI.TraceReconstruction.traceMass`

## *traces up to length*

Let n ∈ ℕ.

By definition, *traces up to length*(n) = *union over*(*full set*({0, …, n}), (k ∈ {0, …, n} ↦ *image*((x ↦ *list of values*(x)), *full set*(*binary word*(k))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L26) · `OAI.TraceReconstruction.traceSpace`

## *deletion mask*

Let n ∈ ℕ.

By definition, elements of *deletion mask*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L11) · `OAI.TraceReconstruction.Mask`

## *mask probability*

Let n ∈ ℕ. Let q ∈ ℝ. Let a be an element of *deletion mask*(n).

By definition, *mask probability*(q, a) = (the product of (1 − q if a(i) = *true*, and q otherwise) over all i ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L18) · `OAI.TraceReconstruction.maskWeight`

## *kept subsequence*

Let n ∈ ℕ. Let x be an element of *binary word*(n). Let a be an element of *deletion mask*(n).

By definition, *kept subsequence*(x, a) = (the list of x(y) for the entries y of *filter*((i ↦ a(i)), *index list*(n))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TraceReconstruction.lean#L14) · `OAI.TraceReconstruction.traceOfMask`

## Labels

| Label | Lean constant |
|---|---|
| *a randomized decoder* | `OAI.TraceReconstruction.IsEstimator` |
| *binary word* | `OAI.TraceReconstruction.Word` |
| *deletion mask* | `OAI.TraceReconstruction.Mask` |
| *filter* | `List.filter` |
| *full set* | `Finset.univ` |
| *image* | `Finset.image` |
| *index list* | `List.finRange` |
| *infimum* | `InfSet.sInf` |
| *kept subsequence* | `OAI.TraceReconstruction.traceOfMask` |
| *list of values* | `List.ofFn` |
| *mask probability* | `OAI.TraceReconstruction.maskWeight` |
| *minimum trace-law distance* | `OAI.TraceReconstruction.minTraceTV` |
| *sample complexity* | `OAI.TraceReconstruction.sampleComplexity` |
| *success probability* | `OAI.TraceReconstruction.reconstructionSuccess` |
| *suffice* | `OAI.TraceReconstruction.SufficientBudget` |
| *trace* | `OAI.TraceReconstruction.Trace` |
| *trace probability* | `OAI.TraceReconstruction.traceMass` |
| *trace-law distance* | `OAI.TraceReconstruction.traceTV` |
| *traces up to length* | `OAI.TraceReconstruction.traceSpace` |
| *true* | `Bool.true` |
| *union over* | `Finset.biUnion` |
