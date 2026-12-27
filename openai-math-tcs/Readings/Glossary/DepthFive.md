# Glossary · Homogeneous depth-five lower bounds for iterated matrix multiplication (result 135)

Definitions of the labels in [the DepthFive readings](../DepthFive.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let K be a type that is a *commutative semiring*. Let n ∈ ℕ. Let c be an element of *homogeneous depth-five circuit*(K, n).

### Setting B

Let K be a type that is a *commutative semiring*. Let n ∈ ℕ.

## *computed polynomial*

*Setting A.*

By definition, the *computed polynomial* of c = *sum of entries*((the list of ((*constant polynomial*)((the first component of e)) · *upper product gate value*(c, (the second component of e))) for the entries e of *output gate inputs*(c))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L82) · `OAI.Problem335.circuitValue`

## *explicit gate count*

Let n ∈ ℕ. Let t = *ceiling square root*(n). Let r = *ceiling quotient*(n, t).

Then *explicit gate count*(n) = 2 · n<sup>3</sup> + r · n<sup>2</sup> + r · n<sup>t + 1</sup> + n<sup>(r − 1)₊</sup> + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L113) · `OAI.Problem335.upperGateBound`

## *homogeneous depth-five circuit*

Let K be a type that is a *commutative semiring*. Let n and leafCount be natural numbers. Let leaves be a function from {0, …, leafCount − 1} to *circuit leaf*(K, n). Let bottomCount ∈ ℕ. Let bottomInputs be a function from {0, …, bottomCount − 1} to lists of pairs in K × {0, …, leafCount − 1}. Let bottomDegree be a function from {0, …, bottomCount − 1} to ℕ.

Suppose that for every i ∈ {0, …, bottomCount − 1}, *leaf degree*(leaves((the second component of e))) = bottomDegree(i) for every e ∈ bottomInputs(i). Suppose that for every i ∈ {0, …, bottomCount − 1}, if bottomInputs(i) = [], then bottomDegree(i) = 0.

Let lowerCount ∈ ℕ. Let lowerInputs be a function from {0, …, lowerCount − 1} to lists of elements of {0, …, bottomCount − 1}. Let middleCount ∈ ℕ. Let middleInputs be a function from {0, …, middleCount − 1} to lists of pairs in K × {0, …, lowerCount − 1}. Let middleDegree be a function from {0, …, middleCount − 1} to ℕ.

Suppose that for every i ∈ {0, …, middleCount − 1}, *sum of entries*((the list of bottomDegree(x) for the entries x of lowerInputs((the second component of e)))) = middleDegree(i) for every e ∈ middleInputs(i). Suppose that for every i ∈ {0, …, middleCount − 1}, if middleInputs(i) = [], then middleDegree(i) = 0.

Let upperCount ∈ ℕ. Let upperInputs be a function from {0, …, upperCount − 1} to lists of elements of {0, …, middleCount − 1}. Let outputInputs be a list of pairs in K × {0, …, upperCount − 1}. Let outputDegree ∈ ℕ.

Suppose that *sum of entries*((the list of middleDegree(y) for the entries y of upperInputs((the second component of e)))) = outputDegree for every e ∈ outputInputs. Suppose that if outputInputs = [], then outputDegree = 0.

Together, these make the element of *homogeneous depth-five circuit*(K, n) whose *number of leaves* is leafCount, whose *leaves* are leaves, whose *number of bottom sum gates* is bottomCount, whose *bottom sum gate inputs* are bottomInputs, whose *bottom sum gate formal degree* is bottomDegree, whose *number of lower product gates* is lowerCount, whose *lower product gate inputs* are lowerInputs, whose *number of middle sum gates* is middleCount, whose *middle sum gate inputs* are middleInputs, whose *middle sum gate formal degree* is middleDegree, whose *number of upper product gates* is upperCount, whose *upper product gate inputs* are upperInputs, whose *output gate inputs* are outputInputs and whose *output gate formal degree* is outputDegree.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L20) · `OAI.Problem335.Depth5Circuit`

## *iterated matrix multiplication polynomial*

*Setting B.*

By definition, *iterated matrix multiplication polynomial*(K, n) = (*product*(*list of values*((t ↦ *variable matrix*(K, n, t))), ⟨0⟩, ⟨0⟩) if 0 < n, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L96) · `OAI.Problem335.imm`

## *number of nodes*

*Setting A.*

By definition, the *number of nodes* of c = *number of leaves*(c) + *number of bottom sum gates*(c) + *number of lower product gates*(c) + *number of middle sum gates*(c) + *number of upper product gates*(c) + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L88) · `OAI.Problem335.circuitSize`

## *circuit leaf*

Let K be a type. Let n ∈ ℕ.

All of the following hold:
- *scalar leaf*(n, k) is an element of *circuit leaf*(K, n) for every element k of K.
- *variable leaf*(K, p) is an element of *circuit leaf*(K, n) for every tuple p in {0, …, n − 1} × {0, …, n − 1} × {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L12) · `OAI.Problem335.D5Leaf`

## *number of bottom sum gates*

*number of bottom sum gates* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L23) · `OAI.Problem335.Depth5Circuit.bottomCount` · field of `OAI.Problem335.Depth5Circuit`

## *bottom sum gate formal degree*

*bottom sum gate formal degree* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L25) · `OAI.Problem335.Depth5Circuit.bottomDegree` · field of `OAI.Problem335.Depth5Circuit`

## *bottom sum gate inputs*

*bottom sum gate inputs* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L24) · `OAI.Problem335.Depth5Circuit.bottomInputs` · field of `OAI.Problem335.Depth5Circuit`

## *number of leaves*

*number of leaves* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L21) · `OAI.Problem335.Depth5Circuit.leafCount` · field of `OAI.Problem335.Depth5Circuit`

## *leaves*

*leaves* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L22) · `OAI.Problem335.Depth5Circuit.leaves` · field of `OAI.Problem335.Depth5Circuit`

## *number of lower product gates*

*number of lower product gates* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L30) · `OAI.Problem335.Depth5Circuit.lowerCount` · field of `OAI.Problem335.Depth5Circuit`

## *lower product gate inputs*

*lower product gate inputs* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L31) · `OAI.Problem335.Depth5Circuit.lowerInputs` · field of `OAI.Problem335.Depth5Circuit`

## *number of middle sum gates*

*number of middle sum gates* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L32) · `OAI.Problem335.Depth5Circuit.middleCount` · field of `OAI.Problem335.Depth5Circuit`

## *middle sum gate formal degree*

*middle sum gate formal degree* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L34) · `OAI.Problem335.Depth5Circuit.middleDegree` · field of `OAI.Problem335.Depth5Circuit`

## *middle sum gate inputs*

*middle sum gate inputs* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L33) · `OAI.Problem335.Depth5Circuit.middleInputs` · field of `OAI.Problem335.Depth5Circuit`

## *mk*

*mk* is the constructor of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L20) · `OAI.Problem335.Depth5Circuit.mk` · constructor of `OAI.Problem335.Depth5Circuit`

## *output gate formal degree*

*output gate formal degree* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L43) · `OAI.Problem335.Depth5Circuit.outputDegree` · field of `OAI.Problem335.Depth5Circuit`

## *output gate inputs*

*output gate inputs* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L42) · `OAI.Problem335.Depth5Circuit.outputInputs` · field of `OAI.Problem335.Depth5Circuit`

## *number of upper product gates*

*number of upper product gates* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L40) · `OAI.Problem335.Depth5Circuit.upperCount` · field of `OAI.Problem335.Depth5Circuit`

## *upper product gate inputs*

*upper product gate inputs* is a field of *homogeneous depth-five circuit*: the entry of *homogeneous depth-five circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L41) · `OAI.Problem335.Depth5Circuit.upperInputs` · field of `OAI.Problem335.Depth5Circuit`

## *ceiling quotient*

Let n and t be natural numbers.

By definition, *ceiling quotient*(n, t) = ⌊(n + t − 1)₊ / t⌋.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L110) · `OAI.Problem335.ceilDiv`

## *ceiling square root*

Let n ∈ ℕ.

By definition, *ceiling square root*(n) = *integer square root*(n) + (0 if *integer square root*(n)<sup>2</sup> = n, and 1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L107) · `OAI.Problem335.ceilSqrt`

## *leaf degree*

Let K be a type. Let n ∈ ℕ.

All of the following hold:
- *leaf degree*(*scalar leaf*(n, a)) = 0 for every element a of K.
- *leaf degree*(*variable leaf*(K, a)) = 1 for every tuple a in {0, …, n − 1} × {0, …, n − 1} × {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L16) · `OAI.Problem335.d5LeafDegree`

## *variable matrix*

*Setting B.* Let t, i and j be elements of {0, …, n − 1}.

By definition, *variable matrix*(K, n, t, i, j) = *polynomial variable*((t, i, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L92) · `OAI.Problem335.immLayer`

## *upper product gate value*

*Setting A.* Let i ∈ {0, …, *number of upper product gates*(c) − 1}.

By definition, *upper product gate value*(c, i) = *product*((the list of *middle sum gate value*(c, j) for the entries j of *upper product gate inputs*(c, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L76) · `OAI.Problem335.upperValue`

## *scalar leaf*

Let K be a type. Let n ∈ ℕ. Let k be an element of K.

Then *scalar leaf*(n, k) is an element of *circuit leaf*(K, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L13) · `OAI.Problem335.D5Leaf.scalar` · constructor of `OAI.Problem335.D5Leaf`

## *variable leaf*

Let K be a type. Let n ∈ ℕ. Let p be a tuple in {0, …, n − 1} × {0, …, n − 1} × {0, …, n − 1}.

Then *variable leaf*(K, p) is an element of *circuit leaf*(K, n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L14) · `OAI.Problem335.D5Leaf.variable` · constructor of `OAI.Problem335.D5Leaf`

## *middle sum gate value*

*Setting A.* Let i ∈ {0, …, *number of middle sum gates*(c) − 1}.

By definition, *middle sum gate value*(c, i) = *sum of entries*((the list of ((*constant polynomial*)((the first component of e)) · *lower product gate value*(c, (the second component of e))) for the entries e of *middle sum gate inputs*(c, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L69) · `OAI.Problem335.middleValue`

## *lower product gate value*

*Setting A.* Let i ∈ {0, …, *number of lower product gates*(c) − 1}.

By definition, *lower product gate value*(c, i) = *product*((the list of *bottom sum gate value*(c, j) for the entries j of *lower product gate inputs*(c, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L63) · `OAI.Problem335.lowerValue`

## *bottom sum gate value*

*Setting A.* Let i ∈ {0, …, *number of bottom sum gates*(c) − 1}.

By definition, *bottom sum gate value*(c, i) = *sum of entries*((the list of ((*constant polynomial*)((the first component of e)) · *leaf value*(*leaves*(c, (the second component of e)))) for the entries e of *bottom sum gate inputs*(c, i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L56) · `OAI.Problem335.bottomValue`

## *leaf value*

*Setting B.*

All of the following hold:
- *leaf value*(*scalar leaf*(n, a)) = (*constant polynomial*)(a) for every element a of K.
- *leaf value*(*variable leaf*(K, a)) = *polynomial variable*(a) for every tuple a in {0, …, n − 1} × {0, …, n − 1} × {0, …, n − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L50) · `OAI.Problem335.d5LeafValue`

## Labels

| Label | Lean constant |
|---|---|
| *bottom sum gate formal degree* | `OAI.Problem335.Depth5Circuit.bottomDegree` |
| *bottom sum gate inputs* | `OAI.Problem335.Depth5Circuit.bottomInputs` |
| *bottom sum gate value* | `OAI.Problem335.bottomValue` |
| *ceiling quotient* | `OAI.Problem335.ceilDiv` |
| *ceiling square root* | `OAI.Problem335.ceilSqrt` |
| *circuit leaf* | `OAI.Problem335.D5Leaf` |
| *commutative semiring* | `CommSemiring` |
| *computed polynomial* | `OAI.Problem335.circuitValue` |
| *constant polynomial* | `MvPolynomial.C` |
| *explicit gate count* | `OAI.Problem335.upperGateBound` |
| *homogeneous depth-five circuit* | `OAI.Problem335.Depth5Circuit` |
| *integer square root* | `Nat.sqrt` |
| *iterated matrix multiplication polynomial* | `OAI.Problem335.imm` |
| *leaf degree* | `OAI.Problem335.d5LeafDegree` |
| *leaf value* | `OAI.Problem335.d5LeafValue` |
| *leaves* | `OAI.Problem335.Depth5Circuit.leaves` |
| *list of values* | `List.ofFn` |
| *lower product gate inputs* | `OAI.Problem335.Depth5Circuit.lowerInputs` |
| *lower product gate value* | `OAI.Problem335.lowerValue` |
| *middle sum gate formal degree* | `OAI.Problem335.Depth5Circuit.middleDegree` |
| *middle sum gate inputs* | `OAI.Problem335.Depth5Circuit.middleInputs` |
| *middle sum gate value* | `OAI.Problem335.middleValue` |
| *mk* | `OAI.Problem335.Depth5Circuit.mk` |
| *number of bottom sum gates* | `OAI.Problem335.Depth5Circuit.bottomCount` |
| *number of leaves* | `OAI.Problem335.Depth5Circuit.leafCount` |
| *number of lower product gates* | `OAI.Problem335.Depth5Circuit.lowerCount` |
| *number of middle sum gates* | `OAI.Problem335.Depth5Circuit.middleCount` |
| *number of nodes* | `OAI.Problem335.circuitSize` |
| *number of upper product gates* | `OAI.Problem335.Depth5Circuit.upperCount` |
| *output gate formal degree* | `OAI.Problem335.Depth5Circuit.outputDegree` |
| *output gate inputs* | `OAI.Problem335.Depth5Circuit.outputInputs` |
| *polynomial variable* | `MvPolynomial.X` |
| *product* | `List.prod` |
| *scalar leaf* | `OAI.Problem335.D5Leaf.scalar` |
| *sum of entries* | `List.sum` |
| *upper product gate inputs* | `OAI.Problem335.Depth5Circuit.upperInputs` |
| *upper product gate value* | `OAI.Problem335.upperValue` |
| *variable leaf* | `OAI.Problem335.D5Leaf.variable` |
| *variable matrix* | `OAI.Problem335.immLayer` |
