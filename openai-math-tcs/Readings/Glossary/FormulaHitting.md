# Glossary · Uniform black-box noncommutative identity testing across characteristics (result 116)

Definitions of the labels in [the FormulaHitting readings](../FormulaHitting.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let F be a type. Let n ∈ ℕ.

## *evaluation*

Let F and A be types in universes u_1 and u_2, respectively. Let n ∈ ℕ. Assume that A is a *semiring*. Let scalarMap be a function from F to A. Let T be a function from {0, …, n − 1} to A.

All of the following hold:
- *evaluation*(scalarMap, T, *scalar formula*(n, a)) = scalarMap(a) for every element a of F.
- *evaluation*(scalarMap, T, *variable formula*(F, a)) = T(a) for every a ∈ {0, …, n − 1}.
- For all elements f and g of *noncommutative formula*(F, n), *evaluation*(scalarMap, T, *sum gate*(f, g)) = *evaluation*(scalarMap, T, f) + *evaluation*(scalarMap, T, g).
- For all elements f and g of *noncommutative formula*(F, n), *evaluation*(scalarMap, T, *product gate*(f, g)) = *evaluation*(scalarMap, T, f) · *evaluation*(scalarMap, T, g).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L37) · `OAI.NCHitting.Formula.eval`

## *hitting matrices*

Let n and s be natural numbers. Let i ∈ {0, …, n − 1}. Let r and q be elements of {0, …, *matrix dimension*(n, s) − 1}.

By definition, *hitting matrices*(n, s, i, r, q) = (1 if n = 1 and s = 1, and *matrix entry*(i + 1, r, q) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L52) · `OAI.NCHitting.generator`

## *noncommutative formula*

*Setting A.* Let K = *noncommutative formula*(F, n).

All of the following hold:
- *scalar formula*(n, f) is an element of K for every element f of F.
- *variable formula*(F, f) is an element of K for every f ∈ {0, …, n − 1}.
- For all elements f and f_1 of K, *sum gate*(f, f_1) is an element of K.
- For all elements f and f_1 of K, *product gate*(f, f_1) is an element of K.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L16) · `OAI.NCHitting.Formula`

## *size*

*Setting A.*

All of the following hold:
- *size*(*scalar formula*(n, a)) = 1 for every element a of F.
- *size*(*variable formula*(F, a)) = 1 for every a ∈ {0, …, n − 1}.
- For all elements f and g of *noncommutative formula*(F, n), *size*(*sum gate*(f, g)) = *size*(f) + *size*(g) + 1.
- For all elements f and g of *noncommutative formula*(F, n), *size*(*product gate*(f, g)) = *size*(f) + *size*(g) + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L24) · `OAI.NCHitting.Formula.size`

## *word coefficient*

*Setting A.* Assume that F is a *semiring*.

All of the following hold:
- *word coefficient*(*scalar formula*(n, a)) = (w ↦ (a if w = [], and 0 otherwise)) for every element a of F.
- *word coefficient*(*variable formula*(F, a)) = (w ↦ (1 if w = [a], and 0 otherwise)) for every a ∈ {0, …, n − 1}.
- For all elements f and g of *noncommutative formula*(F, n), *word coefficient*(*sum gate*(f, g)) = (w ↦ *word coefficient*(f, w) + *word coefficient*(g, w)).
- For all elements f and g of *noncommutative formula*(F, n), *word coefficient*(*product gate*(f, g)) = *convolution*(*word coefficient*(f), *word coefficient*(g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L30) · `OAI.NCHitting.Formula.coeff`

## *sum gate*

*Setting A.* Let f and f_1 be elements of *noncommutative formula*(F, n).

Then *sum gate*(f, f_1) is an element of *noncommutative formula*(F, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L19) · `OAI.NCHitting.Formula.add` · constructor of `OAI.NCHitting.Formula`

## *product gate*

*Setting A.* Let f and f_1 be elements of *noncommutative formula*(F, n).

Then *product gate*(f, f_1) is an element of *noncommutative formula*(F, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L20) · `OAI.NCHitting.Formula.mul` · constructor of `OAI.NCHitting.Formula`

## *scalar formula*

*Setting A.* Let f be an element of F.

Then *scalar formula*(n, f) is an element of *noncommutative formula*(F, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L17) · `OAI.NCHitting.Formula.scalar` · constructor of `OAI.NCHitting.Formula`

## *variable formula*

*Setting A.* Let f ∈ {0, …, n − 1}.

Then *variable formula*(F, f) is an element of *noncommutative formula*(F, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L18) · `OAI.NCHitting.Formula.var` · constructor of `OAI.NCHitting.Formula`

## *convolution*

*Setting A.* Assume that F is a *semiring*. Let f and g be elements of *word series*(F, n).

All of the following hold:
- *convolution*(f, g, []) = f([]) · g([]).
- Let i ∈ {0, …, n − 1}. Let w be a list of elements of {0, …, n − 1}. Then *convolution*(f, g, *list with head*(i, w)) = f([]) · g(*list with head*(i, w)) + *convolution*((v ↦ f(*list with head*(i, v))), g, w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L11) · `OAI.NCHitting.convolution`

## *matrix dimension*

Let n and s be natural numbers.

By definition, *matrix dimension*(n, s) = (1 if n = 1 and s = 1, and 2 · n · s<sup>2</sup> otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L46) · `OAI.NCHitting.dimension`

## *matrix entry*

Let i, r and q be natural numbers.

By definition, *matrix entry*(i, r, q) = ((−1)<sup>((r − q)₊ − 1)₊</sup> / ((r : ℚ) · (i : ℚ)<sup>(r − q)₊</sup>) if q < r, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L48) · `OAI.NCHitting.matrixEntry`

## *word series*

*Setting A.*

By definition, elements of *word series*(F, n) are functions from *word*(n) to F.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L9) · `OAI.NCHitting.WordSeries`

## *word*

Let n ∈ ℕ.

By definition, elements of *word*(n) are lists of elements of {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FormulaHitting.lean#L8) · `OAI.NCHitting.Word`

## Labels

| Label | Lean constant |
|---|---|
| *convolution* | `OAI.NCHitting.convolution` |
| *evaluation* | `OAI.NCHitting.Formula.eval` |
| *hitting matrices* | `OAI.NCHitting.generator` |
| *list with head* | `List.cons` |
| *matrix dimension* | `OAI.NCHitting.dimension` |
| *matrix entry* | `OAI.NCHitting.matrixEntry` |
| *noncommutative formula* | `OAI.NCHitting.Formula` |
| *product gate* | `OAI.NCHitting.Formula.mul` |
| *scalar formula* | `OAI.NCHitting.Formula.scalar` |
| *semiring* | `Semiring` |
| *size* | `OAI.NCHitting.Formula.size` |
| *sum gate* | `OAI.NCHitting.Formula.add` |
| *variable formula* | `OAI.NCHitting.Formula.var` |
| *word* | `OAI.NCHitting.Word` |
| *word coefficient* | `OAI.NCHitting.Formula.coeff` |
| *word series* | `OAI.NCHitting.WordSeries` |
