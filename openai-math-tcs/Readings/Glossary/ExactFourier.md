# Glossary · Exact Fourier transforms, batched circuits, and uniform algorithms (result 130)

Definitions of the labels in [the ExactFourier readings](../ExactFourier.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let G and K be types in universes u_1 and u_2, respectively. Assume that G is an *additive commutative group*. Assume that K is a *field*.

### Setting B

Let K, I and O be types in universes u_1, u_3 and u_4, respectively. Assume that K is a *field*. Let M be an element of *matrix*(O, I, K). Let S ∈ ℕ.

### Setting C

Let K, I and O be types in universes u_1, u_2 and u_3, respectively. Assume that K is a *semiring*.

### Setting D

Let K, I and O be types in universes u_1, u_2 and u_3, respectively. Assume that K is a *field*. Let s ∈ ℕ. Let F be an element of *feedback circuit*(K, I, O, s).

## *subsequential savings for exact DFT circuits*

By definition, *subsequential savings for exact DFT circuits* holds if and only if the following holds.

Let c ∈ ℝ.

Suppose that 0 < c.

Let N₀ ≥ 2.

There is n ∈ ℕ with the following properties:
- N₀ ≤ n.
- There is an element C of *scalar-gate circuit*(n) such that C *computes* *DFT matrix*(n) and *size*(C) < c · n · log_2(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L51) · `OAI.ExactFourier.MainStatement`

## *two-sided batched Fourier complexity bound*

By definition, *two-sided batched Fourier complexity bound* holds if and only if the following holds.

There are c, β, η ∈ ℝ with the following properties:
- 0 < c.
- 0 < β.
- 0 < η.
- Let ε ∈ ℝ. Suppose that 0 < ε. Then there is C ∈ ℝ with the following properties:
  - C > 0.
  - Let J and n be natural numbers. Let K be a type that is a *field*. Let B be a function from {0, …, J − 1} to *Fourier block*(K, n). Suppose that 1 ≤ J. Suppose that 2 ≤ n. Let h_3 = (J : ℝ) · (n : ℝ). Let l = √log_(2 : ℝ)((n : ℝ)). Let T = *batch matrix*(B). All of the following hold:
    - c · h_3 · l ≤ (*binary-gate complexity*(T) : ℝ) ≤ C · h_3 · (1 + log_(2 : ℝ)((n : ℝ)))<sup>1 / (2 : ℝ) + ε</sup>.
    - Let S ∈ ℕ. Suppose that T is a *Zariski limit with joint errors* for at most S feedback states, rank budget β · h_3 and support budget η · h_3 · (2 : ℝ)<sup>l / (8 : ℝ)</sup>. Then in ℝ, c · h_3 · l ≤ S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L294) · `OAI.LinearAlgebra.FiniteFourier.BatchedFourierComplexityTheorem`

## *two-sided Fourier complexity bound*

By definition, *two-sided Fourier complexity bound* holds if and only if the following holds.

There is c ∈ ℝ with the following properties:
- 0 < c.
- Let ε ∈ ℝ. Suppose that 0 < ε. Then there is C ∈ ℝ with the following properties:
  - 0 < C.
  - Let G and K be types in universes u and v, respectively. Assume that G is an *additive commutative group* and *finite*. Assume that K is a *field*. Let U = *normalized inverse Fourier matrix*(G, K). Let Q = *binary-gate complexity*(U). Let V = *Fourier matrix*(G, K). Let R = *binary-gate complexity*(V). Suppose that K is *admissible* for G. Suppose that 2 ≤ (the number of elements of G). Let N be the number of elements of G. Let lower = c · N · √log_2(N). Let upper = C · N · (1 + log_2(N))<sup>1 / 2 + ε</sup>. All of the following hold:
    - lower ≤ R ≤ upper.
    - lower ≤ Q ≤ upper.
    - Let S ∈ ℕ. Suppose that V is in the *Zariski closure of matrices of feedback systems* with at most S states or U is in the *Zariski closure of matrices of feedback systems* with at most S states. Then lower ≤ S.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L229) · `OAI.LinearAlgebra.FiniteFourier.FourierComplexityTheorem`

## *scalar-gate circuit*

Let n and size be natural numbers. Let program be an element of *scalar-gate program*(n, size). Let outputs be a function from {0, …, n − 1} to {0, …, (n + 1 + size) − 1}.

Together, these make the element of *scalar-gate circuit*(n) whose *size* is size, whose *underlying scalar-gate program* is program and whose *outputs* are outputs.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L35) · `OAI.ExactFourier.Circuit`

## *computes*

Let n ∈ ℕ. Let C be an element of *scalar-gate circuit*(n). Let A be an element of *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ).

By definition, C *computes* A if and only if the following holds.

Let x be a function from {0, …, n − 1} to ℂ.

Then *scalar-gate circuit value*(C, x) = *matrix-vector product*(A, x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L48) · `OAI.ExactFourier.Circuit.Computes`

## *size*

*size* is a field of *scalar-gate circuit*: the entry of *scalar-gate circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L37) · `OAI.ExactFourier.Circuit.size` · field of `OAI.ExactFourier.Circuit`

## *DFT matrix*

Let n ∈ ℕ. Let j and k be elements of {0, …, n − 1}.

By definition, *DFT matrix*(n, j, k) = *principal root of unity*(n)<sup>(j : ℕ) · (k : ℕ)</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L45) · `OAI.ExactFourier.fourierMatrix`

## *admissible*

*Setting A.* Assume that G is *finite*.

By definition, K is *admissible* for G if and only if the following holds.

All of the following hold:
- (the number of elements of G : K) ≠ 0.
- There is an element ζ of K such that ζ is a *primitive root of unity* of order *exponent*(G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L214) · `OAI.LinearAlgebra.FiniteFourier.Admissible`

## *Fourier block*

Let K be a type in universe v. Assume that K is a *field*. Let n ∈ ℕ. Let G be a type in universe u. Assume that G is an *additive commutative group* and *finite*.

Suppose that K is *admissible* for G.

Let points be a bijection from elements of {0, …, n − 1} to elements of G. Let frequencies be a bijection from elements of {0, …, n − 1} to elements of *character*(G, K). Let inverse be a Boolean.

Together, these make the element of *Fourier block*(K, n) whose *block group* is G, whose *point labelling* is points, whose *frequency labelling* is frequencies and whose *inverse flag* is inverse.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L250) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *Zariski closure of matrices of feedback systems*

*Setting B.*

By definition, M is in the *Zariski closure of matrices of feedback systems* with at most S states if and only if the following holds.

Let p be an element of *multivariate polynomial ring*(the type (O × I), *algebraic closure*(K)).

Suppose that for every element A of *matrix*(O, I, *algebraic closure*(K)), if A is *feedback-realizable* with at most S states, then *evaluation at*(((ij₁, ij₂) ↦ A(ij₁, ij₂)))(p) = 0.

Then *evaluation at*((ij ↦ *canonical map*(K, *algebraic closure*(K))(M((the first component of ij), (the second component of ij)))))(p) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L192) · `OAI.LinearAlgebra.FiniteFourier.GeometricBorderAtMost`

## *Zariski limit with joint errors*

Let K be a type in universe v. Assume that K is a *field*. Let I and O be types in universes u_1 and u_2, respectively. Assume that I and O are *finite*. Let M be an element of *matrix*(O, I, K). Let S ∈ ℕ. Let rankBudget and supportBudget be real numbers.

By definition, M is a *Zariski limit with joint errors* for at most S feedback states, rank budget rankBudget and support budget supportBudget if and only if the following holds.

Let p be an element of *multivariate polynomial ring*(the type (O × I), *algebraic closure*(K)).

Suppose that for all elements A, B and Z of *matrix*(O, I, *algebraic closure*(K)), if A is *feedback-realizable* with at most S states, then if *rank*(B) ≤ rankBudget, then if the *number of nonzero entries* of Z ≤ supportBudget, then *evaluation at*(((ij₁, ij₂) ↦ *addition*(A + B, Z, ij₁, ij₂)))(p) = 0.

Then *evaluation at*((ij ↦ *canonical map*(K, *algebraic closure*(K))(M((the first component of ij), (the second component of ij)))))(p) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L280) · `OAI.LinearAlgebra.FiniteFourier.JointErrorBorderAtMost`

## *batch matrix*

Let K be a type that is a *field*. Let n and J be natural numbers. Let B be a function from {0, …, J − 1} to *Fourier block*(K, n).

By definition, *batch matrix*(B) = *block diagonal*((j ↦ *Fourier block matrix*(B(j)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L271) · `OAI.LinearAlgebra.FiniteFourier.batchMatrix`

## *binary-gate complexity*

*Setting C.* Assume that I and O are *finite*. Let M be an element of *matrix*(O, I, K).

By definition, *binary-gate complexity*(M) = the *infimum* of {n ∈ ℕ : M is *circuit-realizable* with at most n gates}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L125) · `OAI.LinearAlgebra.FiniteFourier.complexity`

## *Fourier matrix*

*Setting A.*

By definition, *Fourier matrix*(G, K) = (*matrix with entries*)((χ ↦ (g ↦ *underlying ring element*(χ((*to multiplicative*)(g)))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L208) · `OAI.LinearAlgebra.FiniteFourier.fourierMatrix`

## *normalized inverse Fourier matrix*

*Setting A.* Assume that G is *finite*.

By definition, *normalized inverse Fourier matrix*(G, K) = (*matrix with entries*)((g ↦ (χ ↦ ((the number of elements of G : K)⁻¹) · *underlying ring element*(χ((*to multiplicative*)(−g)))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L221) · `OAI.LinearAlgebra.FiniteFourier.inverseFourierMatrix`

## *scalar-gate circuit value*

Let n ∈ ℕ. Let C be an element of *scalar-gate circuit*(n). Let x be a function from {0, …, n − 1} to ℂ. Let i ∈ {0, …, n − 1}.

By definition, *scalar-gate circuit value*(C, x, i) = *scalar-gate wire values*(*underlying scalar-gate program*(C), x, *outputs*(C, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L41) · `OAI.ExactFourier.Circuit.eval`

## *exact fourier circuit mk*

*exact fourier circuit mk* is the constructor of *scalar-gate circuit*: the entry of *scalar-gate circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L36) · `OAI.ExactFourier.Circuit.mk` · constructor of `OAI.ExactFourier.Circuit`

## *outputs*

*outputs* is a field of *scalar-gate circuit*: the entry of *scalar-gate circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L39) · `OAI.ExactFourier.Circuit.outputs` · field of `OAI.ExactFourier.Circuit`

## *underlying scalar-gate program*

*underlying scalar-gate program* is a field of *scalar-gate circuit*: the entry of *scalar-gate circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L38) · `OAI.ExactFourier.Circuit.program` · field of `OAI.ExactFourier.Circuit`

## *scalar-gate program*

Let n ∈ ℕ.

All of the following hold:
- *empty scalar-gate program*(n) is an element of *scalar-gate program*(n, 0).
- Let k ∈ ℕ. Let p be an element of *scalar-gate program*(n, k). Let g be an element of *scalar gate*(n + 1 + k). Then *scalar-gate program extension*(p, g) is an element of *scalar-gate program*(n, k + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L23) · `OAI.ExactFourier.Program`

## *principal root of unity*

Let n ∈ ℕ.

By definition, *principal root of unity*(n) = *exp*(2 · *π* · *imaginary unit* / n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L44) · `OAI.ExactFourier.zeta`

## *character*

*Setting A.*

By definition, elements of *character*(G, K) are elements of *monoid homomorphism*(*multiplicative copy*(G), *group of units*(K)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L203) · `OAI.LinearAlgebra.FiniteFourier.Character`

## *feedback-realizable*

*Setting B.*

By definition, M is *feedback-realizable* with at most S states if and only if the following holds.

There is s ∈ ℕ with the following properties:
- s ≤ S.
- There is an element F of *feedback circuit*(K, I, O, s) such that F *realizes* M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L188) · `OAI.LinearAlgebra.FiniteFourier.FeedbackAtMost`

## *block group*

*block group* is a field of *Fourier block*: the entry of *Fourier block* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L252) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.G` · field of `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *frequency labelling*

*frequency labelling* is a field of *Fourier block*: the entry of *Fourier block* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L257) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.frequencies` · field of `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *inverse flag*

*inverse flag* is a field of *Fourier block*: the entry of *Fourier block* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L258) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.inverse` · field of `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *Fourier block matrix*

Let K be a type that is a *field*. Let n ∈ ℕ. Let B be an element of *Fourier block*(K, n). Let Q = *inverse*(*frequency labelling*(B)).

By definition, *Fourier block matrix*(B) = (*reindexing*(*inverse*(*point labelling*(B)), Q)(*normalized inverse Fourier matrix*(*block group*(B), K)) if *inverse flag*(B) = *true*, and *reindexing*(Q, *inverse*(*point labelling*(B)))(*Fourier matrix*(*block group*(B), K)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L264) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.matrix`

## *fourier block mk*

*fourier block mk* is the constructor of *Fourier block*: the entry of *Fourier block* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L251) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.mk` · constructor of `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *point labelling*

*point labelling* is a field of *Fourier block*: the entry of *Fourier block* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L256) · `OAI.LinearAlgebra.FiniteFourier.FourierBlock.points` · field of `OAI.LinearAlgebra.FiniteFourier.FourierBlock`

## *circuit-realizable*

*Setting C.* Let M be an element of *matrix*(O, I, K). Let S ∈ ℕ.

By definition, M is *circuit-realizable* with at most S gates if and only if the following holds.

There is s ∈ ℕ with the following properties:
- s ≤ S.
- There is an element p of *binary-gate circuit*(K, I, O, s) such that *circuit matrix*(p) = M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L118) · `OAI.LinearAlgebra.FiniteFourier.RealizableAtMost`

## *number of nonzero entries*

Let I, O and F be types in universes u_1, u_2 and u_3, respectively. Assume that I and O are *finite*. Assume that F is a *type with zero*. Let Z be an element of *matrix*(O, I, F).

By definition, the *number of nonzero entries* of Z = (the number of pairs ij in O × I such that Z((the first component of ij), (the second component of ij)) ≠ 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L275) · `OAI.LinearAlgebra.FiniteFourier.matrixEntryCount`

## *scalar gate*

Let w ∈ ℕ.

All of the following hold:
- For all elements of {0, …, w − 1} i and j, *sum gate*(i, j) is an element of *scalar gate*(w).
- For all elements of {0, …, w − 1} i and j, *difference gate*(i, j) is an element of *scalar gate*(w).
- Let c ∈ ℂ. Let i ∈ {0, …, w − 1}. Then *scaling gate*(c, i) is an element of *scalar gate*(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L12) · `OAI.ExactFourier.Gate`

## *scalar-gate wire values*

Let n ∈ ℕ. Let x be a function from {0, …, n − 1} to ℂ.

All of the following hold:
- *scalar-gate wire values*(*empty scalar-gate program*(n), x) = *appended tuple*(x, 0).
- Let n_1 ∈ ℕ. Let p be an element of *scalar-gate program*(n, n_1). Let g be an element of *scalar gate*(n + 1 + n_1). Then *scalar-gate wire values*(*scalar-gate program extension*(p, g), x) = *appended tuple*(*scalar-gate wire values*(p, x), *scalar gate value*(*scalar-gate wire values*(p, x), g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L28) · `OAI.ExactFourier.Program.eval`

## *empty scalar-gate program*

Let n ∈ ℕ.

Then *empty scalar-gate program*(n) is an element of *scalar-gate program*(n, 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L25) · `OAI.ExactFourier.Program.nil` · constructor of `OAI.ExactFourier.Program`

## *scalar-gate program extension*

Let n and k be natural numbers. Let p be an element of *scalar-gate program*(n, k). Let g be an element of *scalar gate*(n + 1 + k).

Then *scalar-gate program extension*(p, g) is an element of *scalar-gate program*(n, k + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L26) · `OAI.ExactFourier.Program.step` · constructor of `OAI.ExactFourier.Program`

## *binary-gate circuit*

Let K, I and O be types in universes u_1, u_2 and u_3, respectively. Let s ∈ ℕ. Let program be an element of *binary-gate program*(K, I, s). Let output be a function from O to *readout*(K, the type (I ⊕ {0, …, s − 1})).

Together, these make the element of *binary-gate circuit*(K, I, O, s) whose *underlying binary-gate program* is program and whose *circuit output* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L100) · `OAI.LinearAlgebra.FiniteFourier.Circuit`

## *circuit matrix*

*Setting C.* Let s ∈ ℕ. Let p be an element of *binary-gate circuit*(K, I, O, s). Let o be an element of O. Let i be an element of I.

By definition, *circuit matrix*(p, o, i) = *binary-gate circuit value*(p, *single-entry function*(i, 1), o).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L112) · `OAI.LinearAlgebra.FiniteFourier.Circuit.matrix`

## *feedback circuit*

Let K, I and O be types in universes u_1, u_2 and u_3, respectively. Let s ∈ ℕ. Let equation be a function from {0, …, s − 1} to *binary gate*(K, the type (I ⊕ {0, …, s − 1})). Let output be a function from O to *readout*(K, the type (I ⊕ {0, …, s − 1})).

Together, these make the element of *feedback circuit*(K, I, O, s) whose *state equation* is equation and whose *feedback output* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L135) · `OAI.LinearAlgebra.FiniteFourier.Feedback`

## *realizes*

*Setting D.* Let M be an element of *matrix*(O, I, K).

By definition, F *realizes* M if and only if the following holds.

F is *regular* and *feedback matrix*(F) = M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L178) · `OAI.LinearAlgebra.FiniteFourier.Feedback.Realizes`

## *sum gate*

Let w ∈ ℕ. Let i and j be elements of {0, …, w − 1}.

Then *sum gate*(i, j) is an element of *scalar gate*(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L14) · `OAI.ExactFourier.Gate.add` · constructor of `OAI.ExactFourier.Gate`

## *scalar gate value*

Let w ∈ ℕ. Let v be a function from {0, …, w − 1} to ℂ.

All of the following hold:
- For all elements of {0, …, w − 1} i and j, *scalar gate value*(v, *sum gate*(i, j)) = v(i) + v(j).
- For all elements of {0, …, w − 1} i and j, *scalar gate value*(v, *difference gate*(i, j)) = v(i) − v(j).
- Let c ∈ ℂ. Let i ∈ {0, …, w − 1}. Then *scalar gate value*(v, *scaling gate*(c, i)) = c · v(i).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L18) · `OAI.ExactFourier.Gate.eval`

## *scaling gate*

Let w ∈ ℕ. Let c ∈ ℂ. Let i ∈ {0, …, w − 1}.

Then *scaling gate*(c, i) is an element of *scalar gate*(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L16) · `OAI.ExactFourier.Gate.scale` · constructor of `OAI.ExactFourier.Gate`

## *difference gate*

Let w ∈ ℕ. Let i and j be elements of {0, …, w − 1}.

Then *difference gate*(i, j) is an element of *scalar gate*(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L15) · `OAI.ExactFourier.Gate.sub` · constructor of `OAI.ExactFourier.Gate`

## *binary gate*

Let K and W be types in universes u_1 and u_2, respectively. Let left and right be elements of W. Let leftCoeff and rightCoeff be elements of K.

Together, these make the element of *binary gate*(K, W) whose *left wire* is left, whose *right wire* is right, whose *left coefficient* is leftCoeff and whose *right coefficient* is rightCoeff.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L64) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *binary-gate circuit value*

*Setting C.* Let s ∈ ℕ. Let p be an element of *binary-gate circuit*(K, I, O, s). Let x be a function from I to K. Let o be an element of O.

By definition, *binary-gate circuit value*(p, x, o) = *readout value*(*circuit output*(p, o), *combined function*(x, *binary-gate wire values*(*underlying binary-gate program*(p), x))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L109) · `OAI.LinearAlgebra.FiniteFourier.Circuit.eval`

## *finite fourier circuit mk*

*finite fourier circuit mk* is the constructor of *binary-gate circuit*: the entry of *binary-gate circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L101) · `OAI.LinearAlgebra.FiniteFourier.Circuit.mk` · constructor of `OAI.LinearAlgebra.FiniteFourier.Circuit`

## *circuit output*

*circuit output* is a field of *binary-gate circuit*: the entry of *binary-gate circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L103) · `OAI.LinearAlgebra.FiniteFourier.Circuit.output` · field of `OAI.LinearAlgebra.FiniteFourier.Circuit`

## *underlying binary-gate program*

*underlying binary-gate program* is a field of *binary-gate circuit*: the entry of *binary-gate circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L102) · `OAI.LinearAlgebra.FiniteFourier.Circuit.program` · field of `OAI.LinearAlgebra.FiniteFourier.Circuit`

## *regular*

*Setting D.*

By definition, F is *regular* if and only if *determinant*(1 − *state coefficient matrix*(F)) ≠ 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L170) · `OAI.LinearAlgebra.FiniteFourier.Feedback.Regular`

## *state equation*

*state equation* is a field of *feedback circuit*: the entry of *feedback circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L138) · `OAI.LinearAlgebra.FiniteFourier.Feedback.equation` · field of `OAI.LinearAlgebra.FiniteFourier.Feedback`

## *feedback mk*

*feedback mk* is the constructor of *feedback circuit*: the entry of *feedback circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L137) · `OAI.LinearAlgebra.FiniteFourier.Feedback.mk` · constructor of `OAI.LinearAlgebra.FiniteFourier.Feedback`

## *feedback output*

*feedback output* is a field of *feedback circuit*: the entry of *feedback circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L139) · `OAI.LinearAlgebra.FiniteFourier.Feedback.output` · field of `OAI.LinearAlgebra.FiniteFourier.Feedback`

## *binary-gate program*

Let K and I be types in universes u_1 and u_2, respectively.

All of the following hold:
- *empty binary-gate program*(K, I) is an element of *binary-gate program*(K, I, 0).
- Let r ∈ ℕ. Let p be an element of *binary-gate program*(K, I, r). Let g be an element of *binary gate*(K, the type (I ⊕ {0, …, r − 1})). Then *binary-gate program extension*(p, g) is an element of *binary-gate program*(K, I, r + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L84) · `OAI.LinearAlgebra.FiniteFourier.Program`

## *readout*

Let K and W be types in universes u_1 and u_2, respectively.

All of the following hold:
- *zero readout*(K, W) is an element of *readout*(K, W).
- Let coeff be an element of K. Let wire be an element of W. Then *scaled wire readout*(coeff, wire) is an element of *readout*(K, W).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L74) · `OAI.LinearAlgebra.FiniteFourier.Readout`

## *left wire*

*left wire* is a field of *binary gate*: the entry of *binary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L66) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.left` · field of `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *left coefficient*

*left coefficient* is a field of *binary gate*: the entry of *binary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L68) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.leftCoeff` · field of `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *binary gate mk*

*binary gate mk* is the constructor of *binary gate*: the entry of *binary gate* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L65) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.mk` · constructor of `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *right wire*

*right wire* is a field of *binary gate*: the entry of *binary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L67) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.right` · field of `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *right coefficient*

*right coefficient* is a field of *binary gate*: the entry of *binary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L69) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.rightCoeff` · field of `OAI.LinearAlgebra.FiniteFourier.BinaryGate`

## *input coefficient matrix*

*Setting D.* Let i ∈ {0, …, s − 1}. Let j be an element of I.

By definition, *input coefficient matrix*(F, i, j) = *gate row*(*state equation*(F, i), *left injection*(j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L161) · `OAI.LinearAlgebra.FiniteFourier.Feedback.inputMatrix`

## *input readout coefficient*

*Setting D.* Let o be an element of O. Let j be an element of I.

By definition, *input readout coefficient*(F, o, j) = *readout row*(*feedback output*(F, o), *left injection*(j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L167) · `OAI.LinearAlgebra.FiniteFourier.Feedback.readInput`

## *state readout coefficient*

*Setting D.* Let o be an element of O. Let j ∈ {0, …, s − 1}.

By definition, *state readout coefficient*(F, o, j) = *readout row*(*feedback output*(F, o), *right injection*(j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L164) · `OAI.LinearAlgebra.FiniteFourier.Feedback.readState`

## *state coefficient matrix*

*Setting D.* Let i and j be elements of {0, …, s − 1}.

By definition, *state coefficient matrix*(F, i, j) = *gate row*(*state equation*(F, i), *right injection*(j)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L158) · `OAI.LinearAlgebra.FiniteFourier.Feedback.stateMatrix`

## *empty binary-gate program*

Let K and I be types in universes u_1 and u_2, respectively.

Then *empty binary-gate program*(K, I) is an element of *binary-gate program*(K, I, 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L86) · `OAI.LinearAlgebra.FiniteFourier.Program.nil` · constructor of `OAI.LinearAlgebra.FiniteFourier.Program`

## *binary-gate program extension*

Let K and I be types in universes u_1 and u_2, respectively. Let r ∈ ℕ. Let p be an element of *binary-gate program*(K, I, r). Let g be an element of *binary gate*(K, the type (I ⊕ {0, …, r − 1})).

Then *binary-gate program extension*(p, g) is an element of *binary-gate program*(K, I, r + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L87) · `OAI.LinearAlgebra.FiniteFourier.Program.step` · constructor of `OAI.LinearAlgebra.FiniteFourier.Program`

## *binary-gate wire values*

Let K and I be types in universes u_1 and u_2, respectively. Assume that K is a *semiring*. Let x be a function from I to K.

All of the following hold:
- *binary-gate wire values*(*empty binary-gate program*(K, I), x) = *empty function*.
- Let r ∈ ℕ. Let p be an element of *binary-gate program*(K, I, r). Let g be an element of *binary gate*(K, the type (I ⊕ {0, …, r − 1})). Then *binary-gate wire values*(*binary-gate program extension*(p, g), x) = (i ↦ *extension at zero*(*binary gate value*(g, *combined function*(x, *binary-gate wire values*(p, x))), *binary-gate wire values*(p, x), i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L93) · `OAI.LinearAlgebra.FiniteFourier.Program.value`

## *readout value*

Let K and W be types in universes u_1 and u_2, respectively. Assume that K is a *semiring*. Let v be a function from W to K.

All of the following hold:
- *readout value*(*zero readout*(K, W), v) = 0.
- Let c be an element of K. Let w be an element of W. Then *readout value*(*scaled wire readout*(c, w), v) = c · v(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L79) · `OAI.LinearAlgebra.FiniteFourier.Readout.eval`

## *scaled wire readout*

Let K and W be types in universes u_1 and u_2, respectively. Let coeff be an element of K. Let wire be an element of W.

Then *scaled wire readout*(coeff, wire) is an element of *readout*(K, W).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L77) · `OAI.LinearAlgebra.FiniteFourier.Readout.scaled` · constructor of `OAI.LinearAlgebra.FiniteFourier.Readout`

## *zero readout*

Let K and W be types in universes u_1 and u_2, respectively.

Then *zero readout*(K, W) is an element of *readout*(K, W).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L76) · `OAI.LinearAlgebra.FiniteFourier.Readout.zero` · constructor of `OAI.LinearAlgebra.FiniteFourier.Readout`

## *binary gate value*

Let K and W be types in universes u_1 and u_2, respectively. Assume that K is a *semiring*. Let g be an element of *binary gate*(K, W). Let v be a function from W to K.

By definition, *binary gate value*(g, v) = *left coefficient*(g) · v(*left wire*(g)) + *right coefficient*(g) · v(*right wire*(g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L71) · `OAI.LinearAlgebra.FiniteFourier.BinaryGate.eval`

## *gate row*

Let K be a type in universe u_1. Assume that K is a *field*. Let W be a type in universe u_4. Let g be an element of *binary gate*(K, W).

By definition, *gate row*(g) = *single-entry function*(*left wire*(g), *left coefficient*(g)) + *single-entry function*(*right wire*(g), *right coefficient*(g)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L145) · `OAI.LinearAlgebra.FiniteFourier.Feedback.gateRow`

## *readout row*

Let K be a type in universe u_1. Assume that K is a *field*. Let W be a type in universe u_4. Let g be an element of *readout*(K, W).

Then *readout row*(g) = (0 if g = *zero readout*(K, W), and *single-entry function*(w, c) if g = *scaled wire readout*(c, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactFourier.lean#L151) · `OAI.LinearAlgebra.FiniteFourier.Feedback.readRow`

## Labels without a checked definition

- *feedback matrix* `OAI.LinearAlgebra.FiniteFourier.Feedback.matrix`: no reading yet (ValueError: ⁻¹ on Matrix is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *DFT matrix* | `OAI.ExactFourier.fourierMatrix` |
| *Fourier block* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock` |
| *Fourier block matrix* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.matrix` |
| *Fourier matrix* | `OAI.LinearAlgebra.FiniteFourier.fourierMatrix` |
| *Zariski closure of matrices of feedback systems* | `OAI.LinearAlgebra.FiniteFourier.GeometricBorderAtMost` |
| *Zariski limit with joint errors* | `OAI.LinearAlgebra.FiniteFourier.JointErrorBorderAtMost` |
| *addition* | `HAdd.hAdd` |
| *additive commutative group* | `AddCommGroup` |
| *admissible* | `OAI.LinearAlgebra.FiniteFourier.Admissible` |
| *algebraic closure* | `AlgebraicClosure` |
| *appended tuple* | `Fin.snoc` |
| *batch matrix* | `OAI.LinearAlgebra.FiniteFourier.batchMatrix` |
| *binary gate* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate` |
| *binary gate mk* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.mk` |
| *binary gate value* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.eval` |
| *binary-gate circuit* | `OAI.LinearAlgebra.FiniteFourier.Circuit` |
| *binary-gate circuit value* | `OAI.LinearAlgebra.FiniteFourier.Circuit.eval` |
| *binary-gate complexity* | `OAI.LinearAlgebra.FiniteFourier.complexity` |
| *binary-gate program* | `OAI.LinearAlgebra.FiniteFourier.Program` |
| *binary-gate program extension* | `OAI.LinearAlgebra.FiniteFourier.Program.step` |
| *binary-gate wire values* | `OAI.LinearAlgebra.FiniteFourier.Program.value` |
| *block diagonal* | `Matrix.blockDiagonal` |
| *block group* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.G` |
| *canonical map* | `Algebra.algebraMap` |
| *character* | `OAI.LinearAlgebra.FiniteFourier.Character` |
| *circuit matrix* | `OAI.LinearAlgebra.FiniteFourier.Circuit.matrix` |
| *circuit output* | `OAI.LinearAlgebra.FiniteFourier.Circuit.output` |
| *circuit-realizable* | `OAI.LinearAlgebra.FiniteFourier.RealizableAtMost` |
| *combined function* | `Sum.elim` |
| *computes* | `OAI.ExactFourier.Circuit.Computes` |
| *determinant* | `Matrix.det` |
| *difference gate* | `OAI.ExactFourier.Gate.sub` |
| *empty binary-gate program* | `OAI.LinearAlgebra.FiniteFourier.Program.nil` |
| *empty function* | `Fin.elim0` |
| *empty scalar-gate program* | `OAI.ExactFourier.Program.nil` |
| *evaluation at* | `MvPolynomial.eval` |
| *exact fourier circuit mk* | `OAI.ExactFourier.Circuit.mk` |
| *exp* | `Complex.exp` |
| *exponent* | `AddMonoid.exponent` |
| *extension at zero* | `Fin.cases` |
| *feedback circuit* | `OAI.LinearAlgebra.FiniteFourier.Feedback` |
| *feedback matrix* | `OAI.LinearAlgebra.FiniteFourier.Feedback.matrix` |
| *feedback mk* | `OAI.LinearAlgebra.FiniteFourier.Feedback.mk` |
| *feedback output* | `OAI.LinearAlgebra.FiniteFourier.Feedback.output` |
| *feedback-realizable* | `OAI.LinearAlgebra.FiniteFourier.FeedbackAtMost` |
| *field* | `Field` |
| *finite* | `Fintype` |
| *finite fourier circuit mk* | `OAI.LinearAlgebra.FiniteFourier.Circuit.mk` |
| *fourier block mk* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.mk` |
| *frequency labelling* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.frequencies` |
| *gate row* | `OAI.LinearAlgebra.FiniteFourier.Feedback.gateRow` |
| *group of units* | `Units` |
| *imaginary unit* | `Complex.I` |
| *infimum* | `InfSet.sInf` |
| *input coefficient matrix* | `OAI.LinearAlgebra.FiniteFourier.Feedback.inputMatrix` |
| *input readout coefficient* | `OAI.LinearAlgebra.FiniteFourier.Feedback.readInput` |
| *inverse* | `Equiv.symm` |
| *inverse flag* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.inverse` |
| *left coefficient* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.leftCoeff` |
| *left injection* | `Sum.inl` |
| *left wire* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.left` |
| *matrix* | `Matrix` |
| *matrix with entries* | `Matrix.of` |
| *matrix-vector product* | `Matrix.mulVec` |
| *monoid homomorphism* | `MonoidHom` |
| *multiplicative copy* | `Multiplicative` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *normalized inverse Fourier matrix* | `OAI.LinearAlgebra.FiniteFourier.inverseFourierMatrix` |
| *number of nonzero entries* | `OAI.LinearAlgebra.FiniteFourier.matrixEntryCount` |
| *outputs* | `OAI.ExactFourier.Circuit.outputs` |
| *point labelling* | `OAI.LinearAlgebra.FiniteFourier.FourierBlock.points` |
| *primitive root of unity* | `IsPrimitiveRoot` |
| *principal root of unity* | `OAI.ExactFourier.zeta` |
| *rank* | `Matrix.rank` |
| *readout* | `OAI.LinearAlgebra.FiniteFourier.Readout` |
| *readout row* | `OAI.LinearAlgebra.FiniteFourier.Feedback.readRow` |
| *readout value* | `OAI.LinearAlgebra.FiniteFourier.Readout.eval` |
| *realizes* | `OAI.LinearAlgebra.FiniteFourier.Feedback.Realizes` |
| *regular* | `OAI.LinearAlgebra.FiniteFourier.Feedback.Regular` |
| *reindexing* | `Matrix.reindex` |
| *right coefficient* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.rightCoeff` |
| *right injection* | `Sum.inr` |
| *right wire* | `OAI.LinearAlgebra.FiniteFourier.BinaryGate.right` |
| *scalar gate* | `OAI.ExactFourier.Gate` |
| *scalar gate value* | `OAI.ExactFourier.Gate.eval` |
| *scalar-gate circuit* | `OAI.ExactFourier.Circuit` |
| *scalar-gate circuit value* | `OAI.ExactFourier.Circuit.eval` |
| *scalar-gate program* | `OAI.ExactFourier.Program` |
| *scalar-gate program extension* | `OAI.ExactFourier.Program.step` |
| *scalar-gate wire values* | `OAI.ExactFourier.Program.eval` |
| *scaled wire readout* | `OAI.LinearAlgebra.FiniteFourier.Readout.scaled` |
| *scaling gate* | `OAI.ExactFourier.Gate.scale` |
| *semiring* | `Semiring` |
| *single-entry function* | `Pi.single` |
| *size* | `OAI.ExactFourier.Circuit.size` |
| *state coefficient matrix* | `OAI.LinearAlgebra.FiniteFourier.Feedback.stateMatrix` |
| *state equation* | `OAI.LinearAlgebra.FiniteFourier.Feedback.equation` |
| *state readout coefficient* | `OAI.LinearAlgebra.FiniteFourier.Feedback.readState` |
| *subsequential savings for exact DFT circuits* | `OAI.ExactFourier.MainStatement` |
| *sum gate* | `OAI.ExactFourier.Gate.add` |
| *to multiplicative* | `Multiplicative.ofAdd` |
| *true* | `Bool.true` |
| *two-sided Fourier complexity bound* | `OAI.LinearAlgebra.FiniteFourier.FourierComplexityTheorem` |
| *two-sided batched Fourier complexity bound* | `OAI.LinearAlgebra.FiniteFourier.BatchedFourierComplexityTheorem` |
| *type with zero* | `Zero` |
| *underlying binary-gate program* | `OAI.LinearAlgebra.FiniteFourier.Circuit.program` |
| *underlying ring element* | `Units.val` |
| *underlying scalar-gate program* | `OAI.ExactFourier.Circuit.program` |
| *zero readout* | `OAI.LinearAlgebra.FiniteFourier.Readout.zero` |
| *π* | `Real.pi` |
