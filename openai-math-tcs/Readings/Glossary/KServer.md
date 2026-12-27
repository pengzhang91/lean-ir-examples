# Glossary · Optimal-order randomized k-server on arbitrary metrics (result 110)

Definitions of the labels in [the KServer readings](../KServer.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let k ∈ ℕ. Let X be a type that is a *metric space*. Let s be an element of *server configuration*(k, X).

## *squared-logarithmic competitive ratio for randomized k-server*

By definition, *squared-logarithmic competitive ratio for randomized k-server* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- Let k ≥ 2. Let X be a type. Let m be an element of *metric space*(X). Suppose that there is a function embedding from {0, …, k} to X such that embedding is injective. Let s be an element of *server configuration*(k, X). There are an element A of *policy*(k, X) and B ∈ ℝ with the following properties:
  - 0 ≤ B.
  - Suppose that s is injective. Then B = 0.
  - *expected movement*(A, s, requests) ≤ C · *natural logarithm*(k + 1)<sup>2</sup> · *offline optimum*(s, requests) + B for every word requests over X.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L51) · `OAI.KServer.MainStatement`

## *server configuration*

Let k ∈ ℕ. Let X be a type.

By definition, elements of *server configuration*(k, X) are functions from {0, …, k − 1} to X.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L13) · `OAI.KServer.Configuration`

## *policy*

Let k ∈ ℕ. Let X be a type.

By definition, elements of *policy*(k, X) are functions from lists of pairs in X × {0, …, k − 1} and X to *distribution over servers*(k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L19) · `OAI.KServer.Policy`

## *expected movement*

Let k ∈ ℕ. Let X be a type that is a *metric space*. Let A be an element of *policy*(k, X). Let s be an element of *server configuration*(k, X). Let requests be a word over X.

By definition, *expected movement*(A, s, requests) = (the sum of (*path probability*(A, [], requests, labels) · *service cost*(s, requests, labels)) over all functions labels from {0, …, *length*(requests) − 1} to {0, …, k − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L42) · `OAI.KServer.expectedCost`

## *offline optimum*

*Setting A.* Let requests be a word over X.

By definition, *offline optimum*(s, requests) = the *infimum* of *range*(*service cost*(s, requests)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L47) · `OAI.KServer.optimalCost`

## *distribution over servers*

Let k ∈ ℕ.

By definition, elements of *distribution over servers*(k) are members of (the set of functions probability from {0, …, k − 1} to ℝ such that (0 ≤ probability(label) for every label ∈ {0, …, k − 1}) and (the sum of probability(label) over all label ∈ {0, …, k − 1}) = 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L15) · `OAI.KServer.LabelDistribution`

## *path probability*

Let k ∈ ℕ. Let X be a type. Let A be an element of *policy*(k, X). Let history be a list of pairs in X × {0, …, k − 1}.

All of the following hold:
- *path probability*(A, history, [], x_2) = 1 for every function x_2 from {0, …, *length*([]) − 1} to {0, …, k − 1}.
- Let request be an element of X. Let requests be a word over X. Let labels be a function from {0, …, *length*(*list with head*(request, requests)) − 1} to {0, …, k − 1}. Then *path probability*(A, history, *list with head*(request, requests), labels) = *underlying function*(A(history, request), labels(0)) · *path probability*(A, history ++ [(request, labels(0))], requests, (index ↦ labels(*successor*(index)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L33) · `OAI.KServer.pathProbability`

## *service cost*

*Setting A.*

All of the following hold:
- *service cost*(s, [], x_2) = 0 for every function x_2 from {0, …, *length*([]) − 1} to {0, …, k − 1}.
- Let request be an element of X. Let requests be a word over X. Let labels be a function from {0, …, *length*(*list with head*(request, requests)) − 1} to {0, …, k − 1}. Then *service cost*(s, *list with head*(request, requests), labels) = *distance*(s(labels(0)), request) + *service cost*(*configuration after move*(s, labels(0), request), requests, (index ↦ labels(*successor*(index)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L26) · `OAI.KServer.serviceCost`

## *configuration after move*

Let k ∈ ℕ. Let X be a type. Let s be an element of *server configuration*(k, X). Let label ∈ {0, …, k − 1}. Let request be an element of X.

By definition, *configuration after move*(s, label, request) = (s with label sent to request).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/KServer.lean#L22) · `OAI.KServer.serve`

## Labels

| Label | Lean constant |
|---|---|
| *configuration after move* | `OAI.KServer.serve` |
| *distance* | `Dist.dist` |
| *distribution over servers* | `OAI.KServer.LabelDistribution` |
| *expected movement* | `OAI.KServer.expectedCost` |
| *infimum* | `InfSet.sInf` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *metric space* | `MetricSpace` |
| *natural logarithm* | `Real.log` |
| *offline optimum* | `OAI.KServer.optimalCost` |
| *path probability* | `OAI.KServer.pathProbability` |
| *policy* | `OAI.KServer.Policy` |
| *range* | `Set.range` |
| *server configuration* | `OAI.KServer.Configuration` |
| *service cost* | `OAI.KServer.serviceCost` |
| *squared-logarithmic competitive ratio for randomized k-server* | `OAI.KServer.MainStatement` |
| *successor* | `Fin.succ` |
| *underlying function* | `Subtype.val` |
