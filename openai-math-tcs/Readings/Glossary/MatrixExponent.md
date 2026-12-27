# Glossary · Exact square and rectangular matrix multiplication exponents over every field (result 107)

Definitions of the labels in [the MatrixExponent readings](../MatrixExponent.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let F, Input and Register be types in universes u_1, u_2 and u_3, respectively. Let r and r_1 be elements of Register.

## *dual matrix multiplication exponent*

Let F be a type that is a *field*.

By definition, *dual matrix multiplication exponent*(F) = *dual exponent*(*matrix multiplication exponent*(F, 1, 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L114) · `OAI.LinearAlgebra.SpectralBooks.formalAlpha`

## *matrix multiplication exponent*

Let F be a type that is a *field*. Let w12, w23 and w31 be real numbers.

By definition, *matrix multiplication exponent*(F, w12, w23, w31) = the *infimum* of {τ ∈ ℝ : τ is an *admissible exponent* over F for the weights (w12, w23, w31)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L102) · `OAI.LinearAlgebra.SpectralBooks.formalOmega`

## *admissible exponent*

Let F be a type that is a *field*. Let w12, w23, w31 and τ be real numbers.

By definition, τ is an *admissible exponent* over F for the weights (w12, w23, w31) if and only if the following holds.

Let ε ∈ ℝ.

Suppose that 0 < ε.

Then there is C ∈ ℝ with the following properties:
- 0 < C.
- Let N ≥ 1. Then there is an element P of *matrix multiplication algorithm*(F, *rounded-up power*(N, w31), *rounded-up power*(N, w12), *rounded-up power*(N, w23)) such that P is *formally correct* and *arithmetic cost*(P) ≤ C · N<sup>τ + ε</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L96) · `OAI.LinearAlgebra.SpectralBooks.FormalAdmissibleExponent`

## *dual exponent*

Let ω be a function from ℝ to ℝ.

By definition, *dual exponent*(ω) = *supremum*((the set of t ∈ the closed interval [0, 1] such that ω(t) = 2)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L110) · `OAI.LinearAlgebra.SpectralBooks.dualExponent`

## *formally correct*

Let F be a type that is a *commutative ring*. Let a, b and c be natural numbers. Let P be an element of *matrix multiplication algorithm*(F, a, b, c).

By definition, P is *formally correct* if and only if the following holds.

Let i ∈ {0, …, a − 1}. Let k ∈ {0, …, c − 1}.

Then *register polynomial*(*underlying program*(P), *output register*(P, i, k)) = (the sum of (*polynomial variable*(*left injection*((i, j))) · *polynomial variable*(*right injection*((j, k)))) over all j ∈ {0, …, b − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L86) · `OAI.LinearAlgebra.SpectralBooks.FormalCorrect`

## *rounded-up power*

Let N ∈ ℕ. Let w ∈ ℝ.

By definition, *rounded-up power*(N, w) = *natural ceiling*((N : ℝ)<sup>w</sup>).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L93) · `OAI.LinearAlgebra.SpectralBooks.wireDimension`

## *matrix multiplication algorithm*

Let F be a type. Let a, b, c and registers be natural numbers. Let program be an element of *straight-line program*(F, *matrix entry index*(a, b, c), registers). Let output be a function from {0, …, a − 1} and {0, …, c − 1} to {0, …, registers − 1}.

Together, these make the element of *matrix multiplication algorithm*(F, a, b, c) whose *number of registers* is registers, whose *underlying program* is program and whose *output register* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L49) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm`

## *arithmetic cost*

Let F be a type. Let a, b and c be natural numbers. Let P be an element of *matrix multiplication algorithm*(F, a, b, c).

By definition, *arithmetic cost*(P) = *program cost*(*underlying program*(P)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L58) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.cost`

## *register polynomial*

Let F and I be types in universes u_1 and u_2, respectively. Assume that F is a *commutative ring*.

All of the following hold:
- *register polynomial*(*empty program*(F, I)) = *empty function*.
- Let r ∈ ℕ. Let p be an element of *straight-line program*(F, I, r). Let K = *register polynomial*(p). Let g be an element of *gate*(F, I, {0, …, r − 1}). Then *register polynomial*(*program extension*(p, g)) = (i ↦ *extension at zero*(*gate polynomial*(g, K), K, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L81) · `OAI.LinearAlgebra.SpectralBooks.registerPolynomial`

## *mk*

*mk* is the constructor of *matrix multiplication algorithm*: the entry of *matrix multiplication algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L49) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.mk` · constructor of `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm`

## *output register*

*output register* is a field of *matrix multiplication algorithm*: the entry of *matrix multiplication algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L52) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.output` · field of `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm`

## *underlying program*

*underlying program* is a field of *matrix multiplication algorithm*: the entry of *matrix multiplication algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L51) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.program` · field of `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm`

## *number of registers*

*number of registers* is a field of *matrix multiplication algorithm*: the entry of *matrix multiplication algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L50) · `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.registers` · field of `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm`

## *matrix entry index*

Let a, b and c be natural numbers.

By definition, elements of *matrix entry index*(a, b, c) are elements of ({0, …, a − 1} × {0, …, b − 1}) ⊕ ({0, …, b − 1} × {0, …, c − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L47) · `OAI.MatrixMultiplication.Arithmetic.MatrixInput`

## *straight-line program*

Let F and Input be types in universes u_1 and u_2, respectively.

All of the following hold:
- *empty program*(F, Input) is an element of *straight-line program*(F, Input, 0).
- Let r ∈ ℕ. Let p be an element of *straight-line program*(F, Input, r). Let g be an element of *gate*(F, Input, {0, …, r − 1}). Then *program extension*(p, g) is an element of *straight-line program*(F, Input, r + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L33) · `OAI.MatrixMultiplication.Arithmetic.Program`

## *program cost*

Let F and Input be types in universes u_1 and u_2, respectively.

All of the following hold:
- *program cost*(*empty program*(F, Input)) = 0.
- Let n ∈ ℕ. Let p be an element of *straight-line program*(F, Input, n). Let g be an element of *gate*(F, Input, {0, …, n − 1}). Then *program cost*(*program extension*(p, g)) = *program cost*(p) + *gate cost*(g).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L41) · `OAI.MatrixMultiplication.Arithmetic.Program.cost`

## *gate polynomial*

Let F, I and R be types in universes u_1, u_2 and u_3, respectively. Assume that F is a *commutative ring*. Let g be an element of *gate*(F, I, R). Let v be a function from R to *multivariate polynomial ring*(I, F).

Then *gate polynomial*(g, v) = ((*constant polynomial*)(c) if g = *constant gate*(I, R, c), *polynomial variable*(i) if g = *input gate*(F, R, i), v(i) + v(j) if g = *addition gate*(F, I, i, j), v(i) − v(j) if g = *subtraction gate*(F, I, i, j), and v(i) · v(j) if g = *multiplication gate*(F, I, i, j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L76) · `OAI.LinearAlgebra.SpectralBooks.gatePolynomial`

## *gate*

Let F, Input and Register be types in universes u_1, u_2 and u_3, respectively. Let G = *gate*(F, Input, Register).

All of the following hold:
- *constant gate*(Input, Register, f) is an element of G for every element f of F.
- *input gate*(F, Register, x) is an element of G for every element x of Input.
- For all elements r and r_1 of Register, *addition gate*(F, Input, r, r_1) is an element of G.
- For all elements r and r_1 of Register, *subtraction gate*(F, Input, r, r_1) is an element of G.
- For all elements r and r_1 of Register, *multiplication gate*(F, Input, r, r_1) is an element of G.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L13) · `OAI.MatrixMultiplication.Arithmetic.Gate`

## *gate cost*

Let F, Input and Register be types in universes u_1, u_2 and u_3, respectively.

All of the following hold:
- *gate cost*(*constant gate*(Input, Register, a)) = 0 for every element a of F.
- *gate cost*(*input gate*(F, Register, a)) = 0 for every element a of Input.
- For all elements a and a_1 of Register, *gate cost*(*addition gate*(F, Input, a, a_1)) = 1.
- For all elements a and a_1 of Register, *gate cost*(*subtraction gate*(F, Input, a, a_1)) = 1.
- For all elements a and a_1 of Register, *gate cost*(*multiplication gate*(F, Input, a, a_1)) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L24) · `OAI.MatrixMultiplication.Arithmetic.Gate.cost`

## *empty program*

Let F and Input be types in universes u_1 and u_2, respectively.

Then *empty program*(F, Input) is an element of *straight-line program*(F, Input, 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L34) · `OAI.MatrixMultiplication.Arithmetic.Program.nil` · constructor of `OAI.MatrixMultiplication.Arithmetic.Program`

## *program extension*

Let F and Input be types in universes u_1 and u_2, respectively. Let r ∈ ℕ. Let p be an element of *straight-line program*(F, Input, r). Let g be an element of *gate*(F, Input, {0, …, r − 1}).

Then *program extension*(p, g) is an element of *straight-line program*(F, Input, r + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L35) · `OAI.MatrixMultiplication.Arithmetic.Program.step` · constructor of `OAI.MatrixMultiplication.Arithmetic.Program`

## *addition gate*

*Setting A.*

Then *addition gate*(F, Input, r, r_1) is an element of *gate*(F, Input, Register).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L16) · `OAI.MatrixMultiplication.Arithmetic.Gate.add` · constructor of `OAI.MatrixMultiplication.Arithmetic.Gate`

## *constant gate*

Let F, Input and Register be types in universes u_1, u_2 and u_3, respectively. Let f be an element of F.

Then *constant gate*(Input, Register, f) is an element of *gate*(F, Input, Register).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L14) · `OAI.MatrixMultiplication.Arithmetic.Gate.constant` · constructor of `OAI.MatrixMultiplication.Arithmetic.Gate`

## *input gate*

Let F, Input and Register be types in universes u_1, u_2 and u_3, respectively. Let x be an element of Input.

Then *input gate*(F, Register, x) is an element of *gate*(F, Input, Register).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L15) · `OAI.MatrixMultiplication.Arithmetic.Gate.input` · constructor of `OAI.MatrixMultiplication.Arithmetic.Gate`

## *multiplication gate*

*Setting A.*

Then *multiplication gate*(F, Input, r, r_1) is an element of *gate*(F, Input, Register).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L18) · `OAI.MatrixMultiplication.Arithmetic.Gate.mul` · constructor of `OAI.MatrixMultiplication.Arithmetic.Gate`

## *subtraction gate*

*Setting A.*

Then *subtraction gate*(F, Input, r, r_1) is an element of *gate*(F, Input, Register).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixExponent.lean#L17) · `OAI.MatrixMultiplication.Arithmetic.Gate.sub` · constructor of `OAI.MatrixMultiplication.Arithmetic.Gate`

## Labels

| Label | Lean constant |
|---|---|
| *addition gate* | `OAI.MatrixMultiplication.Arithmetic.Gate.add` |
| *admissible exponent* | `OAI.LinearAlgebra.SpectralBooks.FormalAdmissibleExponent` |
| *arithmetic cost* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.cost` |
| *commutative ring* | `CommRing` |
| *constant gate* | `OAI.MatrixMultiplication.Arithmetic.Gate.constant` |
| *constant polynomial* | `MvPolynomial.C` |
| *dual exponent* | `OAI.LinearAlgebra.SpectralBooks.dualExponent` |
| *dual matrix multiplication exponent* | `OAI.LinearAlgebra.SpectralBooks.formalAlpha` |
| *empty function* | `Fin.elim0` |
| *empty program* | `OAI.MatrixMultiplication.Arithmetic.Program.nil` |
| *extension at zero* | `Fin.cases` |
| *field* | `Field` |
| *formally correct* | `OAI.LinearAlgebra.SpectralBooks.FormalCorrect` |
| *gate* | `OAI.MatrixMultiplication.Arithmetic.Gate` |
| *gate cost* | `OAI.MatrixMultiplication.Arithmetic.Gate.cost` |
| *gate polynomial* | `OAI.LinearAlgebra.SpectralBooks.gatePolynomial` |
| *infimum* | `InfSet.sInf` |
| *input gate* | `OAI.MatrixMultiplication.Arithmetic.Gate.input` |
| *left injection* | `Sum.inl` |
| *matrix entry index* | `OAI.MatrixMultiplication.Arithmetic.MatrixInput` |
| *matrix multiplication algorithm* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm` |
| *matrix multiplication exponent* | `OAI.LinearAlgebra.SpectralBooks.formalOmega` |
| *mk* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.mk` |
| *multiplication gate* | `OAI.MatrixMultiplication.Arithmetic.Gate.mul` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *natural ceiling* | `Nat.ceil` |
| *number of registers* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.registers` |
| *output register* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.output` |
| *polynomial variable* | `MvPolynomial.X` |
| *program cost* | `OAI.MatrixMultiplication.Arithmetic.Program.cost` |
| *program extension* | `OAI.MatrixMultiplication.Arithmetic.Program.step` |
| *register polynomial* | `OAI.LinearAlgebra.SpectralBooks.registerPolynomial` |
| *right injection* | `Sum.inr` |
| *rounded-up power* | `OAI.LinearAlgebra.SpectralBooks.wireDimension` |
| *straight-line program* | `OAI.MatrixMultiplication.Arithmetic.Program` |
| *subtraction gate* | `OAI.MatrixMultiplication.Arithmetic.Gate.sub` |
| *supremum* | `SupSet.sSup` |
| *underlying program* | `OAI.MatrixMultiplication.Arithmetic.MatrixAlgorithm.program` |
