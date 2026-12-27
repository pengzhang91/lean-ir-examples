# Glossary · Average sensitivity of polynomial threshold functions (result 127)

Definitions of the labels in [the GotsmanLinial readings](../GotsmanLinial.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let p be an element of *multivariate polynomial ring*({0, …, n − 1}, ℝ).

## *average sensitivity*

Let n ∈ ℕ. Let f be a function from *Boolean cube*(n) to ℝ.

By definition, *average sensitivity*(f) = (the sum of ((#*sensitive vertices*(f, i) : ℝ) / 2<sup>n</sup>) over all i ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L29) · `OAI.LeanBlast.GotsmanLinial.averageSensitivity`

## *is multilinear*

*Setting A.*

By definition, p *is multilinear* if and only if the following holds.

Let m ∈ *support*(p). Let i ∈ {0, …, n − 1}.

Then m(i) ≤ 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L32) · `OAI.LeanBlast.GotsmanLinial.IsMultilinear`

## *polynomial threshold function*

*Setting A.* Let x be an element of *Boolean cube*(n).

By definition, *polynomial threshold function*(p, x) = *threshold sign*(*value at the cube point*(p, x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L39) · `OAI.LeanBlast.GotsmanLinial.polynomialThreshold`

## *Boolean cube*

Let n ∈ ℕ.

By definition, elements of *Boolean cube*(n) are functions from {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L13) · `OAI.LeanBlast.GotsmanLinial.Cube`

## *value at the cube point*

*Setting A.* Let x be an element of *Boolean cube*(n).

By definition, *value at the cube point*(p, x) = *evaluation at*(*plus-minus-one point*(x))(p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L35) · `OAI.LeanBlast.GotsmanLinial.polynomialValue`

## *sensitive vertices*

Let n ∈ ℕ. Let f be a function from *Boolean cube*(n) to ℝ. Let i ∈ {0, …, n − 1}.

By definition, *sensitive vertices*(f, i) = {x ∈ *full set* : f(x) ≠ f(*flip*(i, x))}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L24) · `OAI.LeanBlast.GotsmanLinial.sensitiveVertices`

## *threshold sign*

Let t ∈ ℝ.

By definition, *threshold sign*(t) = (1 if 0 ≤ t, and −1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L21) · `OAI.LeanBlast.GotsmanLinial.thresholdSign`

## *plus-minus-one point*

Let n ∈ ℕ. Let x be an element of *Boolean cube*(n). Let i ∈ {0, …, n − 1}.

By definition, *plus-minus-one point*(x, i) = (1 if x(i) = *true*, and −1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L15) · `OAI.LeanBlast.GotsmanLinial.cubeCoord`

## *flip*

Let n ∈ ℕ. Let i ∈ {0, …, n − 1}. Let x be an element of *Boolean cube*(n).

By definition, *flip*(i, x) = (x with i sent to ¬x(i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L18) · `OAI.LeanBlast.GotsmanLinial.flip`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean cube* | `OAI.LeanBlast.GotsmanLinial.Cube` |
| *average sensitivity* | `OAI.LeanBlast.GotsmanLinial.averageSensitivity` |
| *evaluation at* | `MvPolynomial.eval` |
| *flip* | `OAI.LeanBlast.GotsmanLinial.flip` |
| *full set* | `Finset.univ` |
| *is multilinear* | `OAI.LeanBlast.GotsmanLinial.IsMultilinear` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *plus-minus-one point* | `OAI.LeanBlast.GotsmanLinial.cubeCoord` |
| *polynomial threshold function* | `OAI.LeanBlast.GotsmanLinial.polynomialThreshold` |
| *sensitive vertices* | `OAI.LeanBlast.GotsmanLinial.sensitiveVertices` |
| *support* | `MvPolynomial.support` |
| *threshold sign* | `OAI.LeanBlast.GotsmanLinial.thresholdSign` |
| *true* | `Bool.true` |
| *value at the cube point* | `OAI.LeanBlast.GotsmanLinial.polynomialValue` |
