# Glossary · Euclidean tensor geometry and its applications to complexity and combinatorics (result 379)

Definitions of the labels in [the ArithmeticHierarchy readings](../ArithmeticHierarchy.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let F be a type in universe u_1. Assume that F is a *field*. Let σ be a sequence of types in universe 0. Assume that σ(n) is *finitely enumerated* for every n ∈ ℕ.

### Setting B

Let F be a type in universe u. Let σ be a type in universe 0.

### Setting C

Let F be a type in universe u_1. Let σ be a type in universe 0. Assume that F is a *commutative semiring*. Assume that σ is *finitely enumerated*.

### Setting D

Let F and Input be types in universes u_1 and u_2, respectively. Let e and e_1 be elements of *arithmetic expression*(F, Input).

## *VBP*

Let F be a type that is a *field*.

By definition, *VBP*(F) = (the set of elements p of *polynomial family*(F) such that *underlying polynomial sequence*(p) is *in VBP*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L190) · `OAI.Hierarchy.VBP`

## *VF*

Let F be a type that is a *field*.

By definition, *VF*(F) = (the set of elements p of *polynomial family*(F) such that *underlying polynomial sequence*(p) is *in VF*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L188) · `OAI.Hierarchy.VF`

## *VNP*

Let F be a type that is a *field*.

By definition, *VNP*(F) = (the set of elements p of *polynomial family*(F) such that *underlying polynomial sequence*(p) is *in VNP*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L205) · `OAI.Hierarchy.Valiant.VNP`

## *VP*

Let F be a type that is a *field*.

By definition, *VP*(F) = (the set of elements p of *polynomial family*(F) such that *underlying polynomial sequence*(p) is *in VP*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L201) · `OAI.Hierarchy.Valiant.VP`

## *in VNP*

*Setting A.* Let p be an element of *polynomial sequence*(F, σ).

By definition, p is *in VNP* if and only if the following holds.

All of the following hold:
- p is *a p-family*.
- There are a sequence W of types in universe 0, a function inst_2 assigning to each n ∈ ℕ an element of *finitely enumerated*(W(n)) and an element g of *polynomial sequence*(F, (n ↦ the type (σ(n) ⊕ W(n)))) with the following properties:
  - (n ↦ the number of elements of W(n)) is *polynomially bounded*.
  - g is *in VP*.
  - p(n) = (the sum of *evaluation homomorphism*(*constant polynomial*, *combined function*(*polynomial variable*, (i ↦ (*constant polynomial*)((1 if y(i) = *true*, and 0 otherwise)))))(g(n)) over all functions y from W(n) to Bool) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L38) · `OAI.Computability.VPVNP.Valiant.Project.IsVNP`

## *in VP*

*Setting A.* Let p be an element of *polynomial sequence*(F, σ).

By definition, p is *in VP* if and only if the following holds.

All of the following hold:
- p is *a p-family*.
- There is a sequence s of natural numbers with the following properties:
  - s is *polynomially bounded*.
  - p(n) is *circuit-computable* with s(n) gates for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L34) · `OAI.Computability.VPVNP.Valiant.Project.IsVP`

## *in VBP*

*Setting A.* Let p be an element of *polynomial sequence over a semiring*(F, σ).

By definition, p is *in VBP* if and only if the following holds.

All of the following hold:
- p is *of polynomially bounded arity and degree*.
- There is a function g assigning to each n ∈ ℕ an element of *algebraic branching program*(F, σ(n)) with the following properties:
  - *branching program polynomial*(g(n)) = p(n) for every n ∈ ℕ.
  - (n ↦ *branching program size*(g(n))) is *bounded by a polynomial*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L168) · `OAI.Hierarchy.IsVBP`

## *in VF*

*Setting A.* Let p be an element of *polynomial sequence over a semiring*(F, σ).

By definition, p is *in VF* if and only if the following holds.

All of the following hold:
- p is *of polynomially bounded arity and degree*.
- There is a function f assigning to each n ∈ ℕ an element of *arithmetic formula*(F, σ(n)) with the following properties:
  - *formula polynomial*(f(n)) = p(n) for every n ∈ ℕ.
  - (n ↦ *operation count*(f(n))) is *bounded by a polynomial*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L163) · `OAI.Hierarchy.IsVF`

## *polynomial family*

Let F be a type in universe u_1. Assume that F is a *field*. Let varsAt be a sequence of types in universe 0. Let finiteVariables be a function assigning to each n ∈ ℕ an element of *finitely enumerated*(varsAt(n)). Let polynomials be an element of *polynomial sequence over a semiring*(F, varsAt).

Together, these make the element of *polynomial family*(F) whose *sequence of variable sets* is varsAt, whose *finiteness of the variables* is finiteVariables and whose *underlying polynomial sequence* is polynomials.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L179) · `OAI.Hierarchy.PolynomialFamily`

## *underlying polynomial sequence*

*underlying polynomial sequence* is a field of *polynomial family*: the entry of *polynomial family* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L184) · `OAI.Hierarchy.PolynomialFamily.polynomials` · field of `OAI.Hierarchy.PolynomialFamily`

## *polynomial sequence over a semiring*

Let F be a type in universe u_2. Assume that F is a *commutative semiring*. Let σ be a sequence of types in universe 0.

By definition, elements of *polynomial sequence over a semiring*(F, σ) are functions assigning to each n ∈ ℕ an element of *multivariate polynomial ring*(σ(n), F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L54) · `OAI.Computability.VPVNP.Family`

## *of polynomially bounded arity and degree*

*Setting A.* Let p be an element of *polynomial sequence over a semiring*(F, σ).

By definition, p is *of polynomially bounded arity and degree* if and only if the following holds.

(n ↦ the number of elements of σ(n)) is *bounded by a polynomial* and (n ↦ *total degree*(p(n))) is *bounded by a polynomial*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L59) · `OAI.Computability.VPVNP.PFamily`

## *bounded by a polynomial*

Let f be a sequence of natural numbers.

By definition, f is *bounded by a polynomial* if and only if the following holds.

There are A, d, N ∈ ℕ, depending only on f, with the following property.

Let n ∈ ℕ.

Suppose that n ≥ N.

Then f(n) ≤ A · n<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L49) · `OAI.Computability.VPVNP.PolynomiallyBounded`

## *circuit-computable*

Let F and σ be types in universes u_1 and u_2, respectively. Assume that F is a *field*. Let s ∈ ℕ. Let p be an element of *multivariate polynomial ring*(σ, F).

By definition, p is *circuit-computable* with s gates if and only if the following holds.

There is a function v from {0, …, s − 1} to *multivariate polynomial ring*(σ, F) with the following property.

Let available = (k ↦ the property x ↦ (there is an element j of σ such that *polynomial variable*(j) = x) or (there is an element a of F such that (*constant polynomial*)(a) = x) or there is j ∈ {0, …, s − 1} such that (j : ℕ) < k and v(j) = x).

All of the following hold:
- available(s, p).
- Let i ∈ {0, …, s − 1}. There are elements a and b of *multivariate polynomial ring*(σ, F) with the following properties:
  - available((i : ℕ), a).
  - available((i : ℕ), b).
  - At least one of the following holds:
    - v(i) = a + b.
    - v(i) = a − b or v(i) = a · b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L11) · `OAI.Computability.VPVNP.Valiant.Project.Computes`

## *polynomial sequence*

Let F be a type in universe u_1. Assume that F is a *field*. Let σ be a sequence of types in universe 0.

By definition, elements of *polynomial sequence*(F, σ) are functions assigning to each n ∈ ℕ an element of *multivariate polynomial ring*(σ(n), F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L24) · `OAI.Computability.VPVNP.Valiant.Project.Family`

## *a p-family*

*Setting A.* Let p be an element of *polynomial sequence*(F, σ).

By definition, p is *a p-family* if and only if the following holds.

(n ↦ the number of elements of σ(n)) is *polynomially bounded* and (n ↦ *total degree*(p(n))) is *polynomially bounded*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L29) · `OAI.Computability.VPVNP.Valiant.Project.PFamily`

## *polynomially bounded*

Let f be a sequence of natural numbers.

By definition, f is *polynomially bounded* if and only if the following holds.

There are A, d, N ∈ ℕ, depending only on f, with the following property.

Let n ∈ ℕ.

Suppose that n ≥ N.

Then f(n) ≤ A · n<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L21) · `OAI.Computability.VPVNP.Valiant.Project.PolynomiallyBounded`

## *algebraic branching program*

*Setting B.* Let vertices ∈ ℕ. Let rows be an element of *affine-labelled graph*(F, σ, vertices). Let sink ∈ {0, …, vertices − 1}.

Together, these make the element of *algebraic branching program*(F, σ) whose *number of vertices* is vertices, whose *labelled graph* is rows and whose *sink* is sink.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L150) · `OAI.Hierarchy.ABP`

## *branching program polynomial*

*Setting C.* Let g be an element of *algebraic branching program*(F, σ).

By definition, *branching program polynomial*(g) = *vertex polynomial*(*labelled graph*(g), *sink*(g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L158) · `OAI.Hierarchy.ABP.polynomial`

## *branching program size*

Let F be a type in universe u_1. Let σ be a type in universe 0. Let g be an element of *algebraic branching program*(F, σ).

By definition, *branching program size*(g) = *number of vertices*(g) + *edge count*(*labelled graph*(g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L156) · `OAI.Hierarchy.ABP.size`

## *arithmetic formula*

*Setting B.*

By definition, elements of *arithmetic formula*(F, σ) are elements of *arithmetic expression*(F, σ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L112) · `OAI.Hierarchy.Formula`

## *formula polynomial*

Let F be a type in universe u_1. Let σ be a type in universe 0. Assume that F is a *field*. Let f be an element of *arithmetic formula*(F, σ).

By definition, *formula polynomial*(f) = *expression polynomial*(f).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L114) · `OAI.Hierarchy.Formula.polynomial`

## *finiteness of the variables*

*finiteness of the variables* is a field of *polynomial family*: the entry of *polynomial family* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L183) · `OAI.Hierarchy.PolynomialFamily.finiteVariables` · field of `OAI.Hierarchy.PolynomialFamily`

## *polynomial family constructor*

*polynomial family constructor* is the constructor of *polynomial family*: the entry of *polynomial family* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L181) · `OAI.Hierarchy.PolynomialFamily.mk` · constructor of `OAI.Hierarchy.PolynomialFamily`

## *sequence of variable sets*

*sequence of variable sets* is a field of *polynomial family*: the entry of *polynomial family* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L182) · `OAI.Hierarchy.PolynomialFamily.varsAt` · field of `OAI.Hierarchy.PolynomialFamily`

## *operation count*

Let F and Input be types in universes u_1 and u_2, respectively.

All of the following hold:
- *operation count*(*constant expression*(Input, a)) = 0 for every element a of F.
- *operation count*(*input expression*(F, a)) = 0 for every element a of Input.
- For all elements e and f of *arithmetic expression*(F, Input), *operation count*(*sum expression*(e, f)) = *operation count*(e) + *operation count*(f) + 1.
- For all elements e and f of *arithmetic expression*(F, Input), *operation count*(*difference expression*(e, f)) = *operation count*(e) + *operation count*(f) + 1.
- For all elements e and f of *arithmetic expression*(F, Input), *operation count*(*product expression*(e, f)) = *operation count*(e) + *operation count*(f) + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L80) · `OAI.MatrixMultiplication.Arithmetic.Expression.cost`

## *algebraic branching program constructor*

*algebraic branching program constructor* is the constructor of *algebraic branching program*: the entry of *algebraic branching program* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L151) · `OAI.Hierarchy.ABP.mk` · constructor of `OAI.Hierarchy.ABP`

## *labelled graph*

*labelled graph* is a field of *algebraic branching program*: the entry of *algebraic branching program* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L153) · `OAI.Hierarchy.ABP.rows` · field of `OAI.Hierarchy.ABP`

## *sink*

*sink* is a field of *algebraic branching program*: the entry of *algebraic branching program* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L154) · `OAI.Hierarchy.ABP.sink` · field of `OAI.Hierarchy.ABP`

## *number of vertices*

*number of vertices* is a field of *algebraic branching program*: the entry of *algebraic branching program* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L152) · `OAI.Hierarchy.ABP.vertices` · field of `OAI.Hierarchy.ABP`

## *affine-labelled graph*

*Setting B.*

All of the following hold:
- *single-vertex graph*(F, σ) is an element of *affine-labelled graph*(F, σ, 1).
- Let n ∈ ℕ. Let prev be an element of *affine-labelled graph*(F, σ, n). Let edges be a list of pairs in {0, …, n − 1} × *affine-linear form*(F, σ). Then *graph with a new vertex*(prev, edges) is an element of *affine-labelled graph*(F, σ, n + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L131) · `OAI.Hierarchy.Rows`

## *edge count*

Let F be a type in universe u_1. Let σ be a type in universe 0.

All of the following hold:
- *edge count*(*single-vertex graph*(F, σ)) = 0.
- Let n ∈ ℕ. Let prev be an element of *affine-labelled graph*(F, σ, n). Let edges be a list of pairs in {0, …, n − 1} × *affine-linear form*(F, σ). Then *edge count*(*graph with a new vertex*(prev, edges)) = *edge count*(prev) + *length*(edges).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L139) · `OAI.Hierarchy.Rows.edgeCount`

## *vertex polynomial*

*Setting C.*

All of the following hold:
- *vertex polynomial*(*single-vertex graph*(F, σ)) = (the constant function 1).
- Let n ∈ ℕ. Let prev be an element of *affine-labelled graph*(F, σ, n). Let edges be a list of pairs in {0, …, n − 1} × *affine-linear form*(F, σ). Then *vertex polynomial*(*graph with a new vertex*(prev, edges)) = (i ↦ *extension by last entry*(*sum of entries*((the list of (*vertex polynomial*(prev, (the first component of e)) · *affine-linear polynomial*((the second component of e))) for the entries e of edges)), *vertex polynomial*(prev), i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L143) · `OAI.Hierarchy.Rows.values`

## *expression polynomial*

Let F and I be types in universes u_1 and u_2, respectively. Assume that F is a *field*.

All of the following hold:
- *expression polynomial*(*constant expression*(I, a)) = (*constant polynomial*)(a) for every element a of F.
- *expression polynomial*(*input expression*(F, a)) = *polynomial variable*(a) for every element a of I.
- For all elements e and f of *arithmetic expression*(F, I), *expression polynomial*(*sum expression*(e, f)) = *expression polynomial*(e) + *expression polynomial*(f).
- For all elements e and f of *arithmetic expression*(F, I), *expression polynomial*(*difference expression*(e, f)) = *expression polynomial*(e) − *expression polynomial*(f).
- For all elements e and f of *arithmetic expression*(F, I), *expression polynomial*(*product expression*(e, f)) = *expression polynomial*(e) · *expression polynomial*(f).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L97) · `OAI.LinearAlgebra.SpectralBooks.expressionPolynomial`

## *arithmetic expression*

Let F and Input be types in universes u_1 and u_2, respectively. Let E = *arithmetic expression*(F, Input).

All of the following hold:
- *constant expression*(Input, f) is an element of E for every element f of F.
- *input expression*(F, x) is an element of E for every element x of Input.
- For all elements e and e_1 of E, *sum expression*(e, e_1) is an element of E.
- For all elements e and e_1 of E, *difference expression*(e, e_1) is an element of E.
- For all elements e and e_1 of E, *product expression*(e, e_1) is an element of E.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L69) · `OAI.MatrixMultiplication.Arithmetic.Expression`

## *sum expression*

*Setting D.*

Then *sum expression*(e, e_1) is an element of *arithmetic expression*(F, Input).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L72) · `OAI.MatrixMultiplication.Arithmetic.Expression.add` · constructor of `OAI.MatrixMultiplication.Arithmetic.Expression`

## *constant expression*

Let F and Input be types in universes u_1 and u_2, respectively. Let f be an element of F.

Then *constant expression*(Input, f) is an element of *arithmetic expression*(F, Input).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L70) · `OAI.MatrixMultiplication.Arithmetic.Expression.constant` · constructor of `OAI.MatrixMultiplication.Arithmetic.Expression`

## *input expression*

Let F and Input be types in universes u_1 and u_2, respectively. Let x be an element of Input.

Then *input expression*(F, x) is an element of *arithmetic expression*(F, Input).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L71) · `OAI.MatrixMultiplication.Arithmetic.Expression.input` · constructor of `OAI.MatrixMultiplication.Arithmetic.Expression`

## *product expression*

*Setting D.*

Then *product expression*(e, e_1) is an element of *arithmetic expression*(F, Input).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L74) · `OAI.MatrixMultiplication.Arithmetic.Expression.mul` · constructor of `OAI.MatrixMultiplication.Arithmetic.Expression`

## *difference expression*

*Setting D.*

Then *difference expression*(e, e_1) is an element of *arithmetic expression*(F, Input).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L73) · `OAI.MatrixMultiplication.Arithmetic.Expression.sub` · constructor of `OAI.MatrixMultiplication.Arithmetic.Expression`

## *affine-linear form*

*Setting B.* Let constant be an element of F. Let coeff be a function from σ to F.

Together, these make the element of *affine-linear form*(F, σ) whose *constant term* is constant and whose *linear coefficient* is coeff.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L118) · `OAI.Hierarchy.Affine`

## *affine-linear polynomial*

*Setting C.* Let l be an element of *affine-linear form*(F, σ).

By definition, *affine-linear polynomial*(l) = (*constant polynomial*)(*constant term*(l)) + (the sum of ((*constant polynomial*)(*linear coefficient*(l, i)) · *polynomial variable*(i)) over all elements i of σ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L126) · `OAI.Hierarchy.Affine.polynomial`

## *graph with a new vertex*

*Setting B.* Let n ∈ ℕ. Let prev be an element of *affine-labelled graph*(F, σ, n). Let edges be a list of pairs in {0, …, n − 1} × *affine-linear form*(F, σ).

Then *graph with a new vertex*(prev, edges) is an element of *affine-labelled graph*(F, σ, n + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L134) · `OAI.Hierarchy.Rows.snoc` · constructor of `OAI.Hierarchy.Rows`

## *single-vertex graph*

*Setting B.*

Then *single-vertex graph*(F, σ) is an element of *affine-labelled graph*(F, σ, 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L133) · `OAI.Hierarchy.Rows.source` · constructor of `OAI.Hierarchy.Rows`

## *linear coefficient*

*linear coefficient* is a field of *affine-linear form*: the entry of *affine-linear form* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L121) · `OAI.Hierarchy.Affine.coeff` · field of `OAI.Hierarchy.Affine`

## *constant term*

*constant term* is a field of *affine-linear form*: the entry of *affine-linear form* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L120) · `OAI.Hierarchy.Affine.constant` · field of `OAI.Hierarchy.Affine`

## *affine-linear form constructor*

*affine-linear form constructor* is the constructor of *affine-linear form*: the entry of *affine-linear form* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ArithmeticHierarchy.lean#L119) · `OAI.Hierarchy.Affine.mk` · constructor of `OAI.Hierarchy.Affine`

## Labels

| Label | Lean constant |
|---|---|
| *VBP* | `OAI.Hierarchy.VBP` |
| *VF* | `OAI.Hierarchy.VF` |
| *VNP* | `OAI.Hierarchy.Valiant.VNP` |
| *VP* | `OAI.Hierarchy.Valiant.VP` |
| *a p-family* | `OAI.Computability.VPVNP.Valiant.Project.PFamily` |
| *affine-labelled graph* | `OAI.Hierarchy.Rows` |
| *affine-linear form* | `OAI.Hierarchy.Affine` |
| *affine-linear form constructor* | `OAI.Hierarchy.Affine.mk` |
| *affine-linear polynomial* | `OAI.Hierarchy.Affine.polynomial` |
| *algebraic branching program* | `OAI.Hierarchy.ABP` |
| *algebraic branching program constructor* | `OAI.Hierarchy.ABP.mk` |
| *arithmetic expression* | `OAI.MatrixMultiplication.Arithmetic.Expression` |
| *arithmetic formula* | `OAI.Hierarchy.Formula` |
| *bounded by a polynomial* | `OAI.Computability.VPVNP.PolynomiallyBounded` |
| *branching program polynomial* | `OAI.Hierarchy.ABP.polynomial` |
| *branching program size* | `OAI.Hierarchy.ABP.size` |
| *circuit-computable* | `OAI.Computability.VPVNP.Valiant.Project.Computes` |
| *combined function* | `Sum.elim` |
| *commutative semiring* | `CommSemiring` |
| *constant expression* | `OAI.MatrixMultiplication.Arithmetic.Expression.constant` |
| *constant polynomial* | `MvPolynomial.C` |
| *constant term* | `OAI.Hierarchy.Affine.constant` |
| *difference expression* | `OAI.MatrixMultiplication.Arithmetic.Expression.sub` |
| *edge count* | `OAI.Hierarchy.Rows.edgeCount` |
| *evaluation homomorphism* | `MvPolynomial.eval₂Hom` |
| *expression polynomial* | `OAI.LinearAlgebra.SpectralBooks.expressionPolynomial` |
| *extension by last entry* | `Fin.lastCases` |
| *field* | `Field` |
| *finitely enumerated* | `Fintype` |
| *finiteness of the variables* | `OAI.Hierarchy.PolynomialFamily.finiteVariables` |
| *formula polynomial* | `OAI.Hierarchy.Formula.polynomial` |
| *graph with a new vertex* | `OAI.Hierarchy.Rows.snoc` |
| *in VBP* | `OAI.Hierarchy.IsVBP` |
| *in VF* | `OAI.Hierarchy.IsVF` |
| *in VNP* | `OAI.Computability.VPVNP.Valiant.Project.IsVNP` |
| *in VP* | `OAI.Computability.VPVNP.Valiant.Project.IsVP` |
| *input expression* | `OAI.MatrixMultiplication.Arithmetic.Expression.input` |
| *labelled graph* | `OAI.Hierarchy.ABP.rows` |
| *length* | `List.length` |
| *linear coefficient* | `OAI.Hierarchy.Affine.coeff` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *number of vertices* | `OAI.Hierarchy.ABP.vertices` |
| *of polynomially bounded arity and degree* | `OAI.Computability.VPVNP.PFamily` |
| *operation count* | `OAI.MatrixMultiplication.Arithmetic.Expression.cost` |
| *polynomial family* | `OAI.Hierarchy.PolynomialFamily` |
| *polynomial family constructor* | `OAI.Hierarchy.PolynomialFamily.mk` |
| *polynomial sequence* | `OAI.Computability.VPVNP.Valiant.Project.Family` |
| *polynomial sequence over a semiring* | `OAI.Computability.VPVNP.Family` |
| *polynomial variable* | `MvPolynomial.X` |
| *polynomially bounded* | `OAI.Computability.VPVNP.Valiant.Project.PolynomiallyBounded` |
| *product expression* | `OAI.MatrixMultiplication.Arithmetic.Expression.mul` |
| *sequence of variable sets* | `OAI.Hierarchy.PolynomialFamily.varsAt` |
| *single-vertex graph* | `OAI.Hierarchy.Rows.source` |
| *sink* | `OAI.Hierarchy.ABP.sink` |
| *sum expression* | `OAI.MatrixMultiplication.Arithmetic.Expression.add` |
| *sum of entries* | `List.sum` |
| *total degree* | `MvPolynomial.totalDegree` |
| *true* | `Bool.true` |
| *underlying polynomial sequence* | `OAI.Hierarchy.PolynomialFamily.polynomials` |
| *vertex polynomial* | `OAI.Hierarchy.Rows.values` |
