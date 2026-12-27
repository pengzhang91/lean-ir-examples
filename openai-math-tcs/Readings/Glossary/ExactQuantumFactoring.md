# Glossary · Exact quantum factoring over a fixed finite gate set (result 279)

Definitions of the labels in [the ExactQuantumFactoring readings](../ExactQuantumFactoring.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *main theorem*

By definition, *main theorem* holds if and only if the following holds.

There is a sequence family of *quantum circuits* with the following properties:
- family is *polynomial-time uniform*.
- family is *polynomially sized*.
- Let ℓ ∈ ℕ. Let N ≥ 2. Suppose that *bit length*(N) = ℓ. Then ℓ + *padded length*(ℓ)<sup>2</sup> ≤ *qubit count*(family(ℓ)) and *probability of correct output*(family(ℓ), ℓ, N) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L141) · `OAI.ExactQuantumFactoring.MainTheorem`

## *quantum circuit*

Let qubits ∈ ℕ. Let instructions be a list of elements of *instruction*(qubits).

Together, these make the *quantum circuit* whose *qubit count* is qubits and whose *instruction list* is instructions.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L75) · `OAI.ExactQuantumFactoring.Circuit`

## *probability of correct output*

Let c be a *quantum circuit*. Let ℓ and N be natural numbers.

By definition, *probability of correct output*(c, ℓ, N) = (the sum of ((*squared modulus*)(*output state*(c, ℓ, N, x)) if *output list*(ℓ, x) is the *padded prime factorization* of N with length *padded length*(ℓ), and 0 otherwise) over all elements x of *computational basis*(*qubit count*(c))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L108) · `OAI.ExactQuantumFactoring.Circuit.correctProbability`

## *qubit count*

*qubit count* is a field of *quantum circuit*: the entry of *quantum circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L76) · `OAI.ExactQuantumFactoring.Circuit.qubits` · field of `OAI.ExactQuantumFactoring.Circuit`

## *polynomially sized*

Let family be a sequence of *quantum circuits*.

By definition, family is *polynomially sized* if and only if the following holds.

There is a *polynomial* bound over ℕ, depending only on family, with the following property.

Let ℓ ∈ ℕ.

Then *qubit count*(family(ℓ)) ≤ (the value of bound at ℓ) and *length*(*instruction list*(family(ℓ))) ≤ (the value of bound at ℓ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L136) · `OAI.ExactQuantumFactoring.PolynomialResources`

## *polynomial-time uniform*

Let family be a sequence of *quantum circuits*.

By definition, family is *polynomial-time uniform* if and only if the following holds.

There is an element generator of *polynomial-time Turing computation*((ℓ ↦ *constant list*(ℓ, *Boolean true*)), *circuit encoding*, family), depending only on family, with the following property.

Let k be an element of *stack index*(the *underlying machine* of (the *computation data* of generator)).

Then *stack alphabet*(the *underlying machine* of (the *computation data* of generator), k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L128) · `OAI.ExactQuantumFactoring.Uniform`

## *padded length*

Let ℓ ∈ ℕ.

By definition, *padded length*(ℓ) = max(128, ℓ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L90) · `OAI.ExactQuantumFactoring.paddedLength`

## *computational basis*

Let q ∈ ℕ.

By definition, elements of *computational basis*(q) are functions from {0, …, q − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L64) · `OAI.ExactQuantumFactoring.Basis`

## *circuit encoding*

Let c be a *quantum circuit*.

By definition, *circuit encoding*(c) = (*unary word*(*qubit count*(c)) ++ *unary word*(*length*(*instruction list*(c)))) ++ *concatenated images*(*instruction encoding*, *instruction list*(c)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L124) · `OAI.ExactQuantumFactoring.Circuit.encode`

## *instruction list*

*instruction list* is a field of *quantum circuit*: the entry of *quantum circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L77) · `OAI.ExactQuantumFactoring.Circuit.instructions` · field of `OAI.ExactQuantumFactoring.Circuit`

## *quantum circuit constructor*

*quantum circuit constructor* is the constructor of *quantum circuit*: the entry of *quantum circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L75) · `OAI.ExactQuantumFactoring.Circuit.mk` · constructor of `OAI.ExactQuantumFactoring.Circuit`

## *output state*

Let c be a *quantum circuit*. Let ℓ and N be natural numbers.

By definition, *output state*(c, ℓ, N) = *circuit action*(c, (x ↦ (1 if x = *input basis string*(*qubit count*(c), ℓ, N), and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L86) · `OAI.ExactQuantumFactoring.Circuit.outputState`

## *padded prime factorization*

Let N and n be natural numbers. Let xs be a list of natural numbers.

By definition, xs is the *padded prime factorization* of N with length n if and only if the following holds.

There is a list ps of natural numbers with the following properties:
- p is *prime* for every p ∈ ps.
- the entries of ps are *pairwise related in order* by (x ↦ the property x_1 ↦ x ≤ x_1).
- *product*(ps) = N.
- *length*(ps) ≤ n.
- xs = ps ++ *constant list*((n − *length*(ps))₊, 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L102) · `OAI.ExactQuantumFactoring.CorrectEncoding`

## *instruction*

Let q ∈ ℕ. Let gate be an *elementary gate*. Let wire be a function from {0, …, *gate arity*(gate) − 1} to {0, …, q − 1}.

Suppose that wire is injective.

Together, these make the element of *instruction*(q) whose *gate* is gate and whose *wiring* is wire.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L57) · `OAI.ExactQuantumFactoring.Instruction`

## *output list*

Let q and ℓ be natural numbers. Let x be an element of *computational basis*(q). Let n = *padded length*(ℓ).

Then *output list*(ℓ, x) = *list of values*((a ∈ {0, …, n − 1} ↦ the sum of (2<sup>j</sup> if *basis bit*(x, ℓ + a · n + j) = *Boolean true*, and 0 otherwise) over all j ∈ {0, 1, …, n − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L96) · `OAI.ExactQuantumFactoring.outputList`

## *circuit action*

Let c be a *quantum circuit*. Let ψ be an element of *state vector*(*qubit count*(c)).

By definition, *circuit action*(c, ψ) = *left fold*((v ↦ (o ↦ *matrix-vector product*(*instruction matrix*(o), v))), ψ, *instruction list*(c)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L79) · `OAI.ExactQuantumFactoring.Circuit.apply`

## *elementary gate*

Let primitive be a *primitive gate*. Let inverse and controlled be Booleans.

Together, these make the *elementary gate* whose *underlying primitive* is primitive, whose *inverse flag* is inverse and whose *controlled flag* is controlled.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L24) · `OAI.ExactQuantumFactoring.Gate`

## *gate arity*

Let g be an *elementary gate*.

By definition, *gate arity*(g) = *primitive arity*(*underlying primitive*(g)) + (1 if *controlled flag*(g) = *Boolean true*, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L32) · `OAI.ExactQuantumFactoring.Gate.arity`

## *instruction encoding*

Let q ∈ ℕ. Let o be an element of *instruction*(q).

By definition, *instruction encoding*(o) = (*unary word*(*primitive code*(*underlying primitive*(*gate*(o)))) ++ [*inverse flag*(*gate*(o)), *controlled flag*(*gate*(o))]) ++ *concatenated images*(*unary word*, *list of values*((i ∈ {0, …, *gate arity*(*gate*(o)) − 1} ↦ *wiring*(o, i)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L120) · `OAI.ExactQuantumFactoring.Instruction.encode`

## *gate*

*gate* is a field of *instruction*: the entry of *instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L60) · `OAI.ExactQuantumFactoring.Instruction.gate` · field of `OAI.ExactQuantumFactoring.Instruction`

## *instruction constructor*

*instruction constructor* is the constructor of *instruction*: the entry of *instruction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L59) · `OAI.ExactQuantumFactoring.Instruction.mk` · constructor of `OAI.ExactQuantumFactoring.Instruction`

## *wiring*

*wiring* is a field of *instruction*: the entry of *instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L61) · `OAI.ExactQuantumFactoring.Instruction.wire` · field of `OAI.ExactQuantumFactoring.Instruction`

## *input basis string*

Let q, ℓ and N be natural numbers. Let i ∈ {0, …, q − 1}.

By definition, *input basis string*(q, ℓ, N, i) = (*binary digit of*(N, i) if i < ℓ, and *Boolean false* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L82) · `OAI.ExactQuantumFactoring.inputBasis`

## *unary word*

Let k ∈ ℕ.

By definition, *unary word*(k) = *constant list*(k, *Boolean true*) ++ [*Boolean false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L116) · `OAI.ExactQuantumFactoring.natWord`

## *basis bit*

Let q ∈ ℕ. Let x be an element of *computational basis*(q). Let i ∈ ℕ.

By definition, *basis bit*(x, i) = (x(⟨i⟩) if i < q, and *Boolean false* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L93) · `OAI.ExactQuantumFactoring.readBit`

## *controlled flag*

*controlled flag* is a field of *elementary gate*: the entry of *elementary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L29) · `OAI.ExactQuantumFactoring.Gate.controlled` · field of `OAI.ExactQuantumFactoring.Gate`

## *inverse flag*

*inverse flag* is a field of *elementary gate*: the entry of *elementary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L28) · `OAI.ExactQuantumFactoring.Gate.inverse` · field of `OAI.ExactQuantumFactoring.Gate`

## *elementary gate constructor*

*elementary gate constructor* is the constructor of *elementary gate*: the entry of *elementary gate* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L26) · `OAI.ExactQuantumFactoring.Gate.mk` · constructor of `OAI.ExactQuantumFactoring.Gate`

## *underlying primitive*

*underlying primitive* is a field of *elementary gate*: the entry of *elementary gate* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L27) · `OAI.ExactQuantumFactoring.Gate.primitive` · field of `OAI.ExactQuantumFactoring.Gate`

## *instruction matrix*

Let q ∈ ℕ. Let o be an element of *instruction*(q). Let a and b be elements of *computational basis*(q).

By definition, *instruction matrix*(o, a, b) = (*gate matrix*(*gate*(o), *list of values*(a ∘ *wiring*(o)), *list of values*(b ∘ *wiring*(o))) if (for every i ∈ {0, …, q − 1}, if (*wiring*(o, j) ≠ i for every j ∈ {0, …, *gate arity*(*gate*(o)) − 1}), then a(i) = b(i)), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L67) · `OAI.ExactQuantumFactoring.Instruction.matrix`

## *primitive gate*

All of the following hold:
- x ∈ [*NOT*, *CNOT*, *Toffoli*, *Hadamard*, *phase*] for every *primitive gate* x.
- *NOT* ≠ *CNOT*.
- *NOT* ≠ *Toffoli*.
- *NOT* ≠ *Hadamard*.
- *NOT* ≠ *phase*.
- *CNOT* ≠ *Toffoli*.
- *CNOT* ≠ *Hadamard*.
- *CNOT* ≠ *phase*.
- *Toffoli* ≠ *Hadamard*.
- *Toffoli* ≠ *phase*.
- *Hadamard* ≠ *phase*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L11) · `OAI.ExactQuantumFactoring.Primitive`

## *primitive arity*

*primitive arity*(*NOT*) = 1 and *primitive arity*(*Hadamard*) = 1 and *primitive arity*(*phase*) = 1 and *primitive arity*(*CNOT*) = 2 and *primitive arity*(*Toffoli*) = 3.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L16) · `OAI.ExactQuantumFactoring.Primitive.arity`

## *primitive code*

*primitive code*(*NOT*) = 0 and *primitive code*(*CNOT*) = 1 and *primitive code*(*Toffoli*) = 2 and *primitive code*(*Hadamard*) = 3 and *primitive code*(*phase*) = 4.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L21) · `OAI.ExactQuantumFactoring.Primitive.code`

## *state vector*

Let q ∈ ℕ.

By definition, elements of *state vector*(q) are functions from *computational basis*(q) to ℂ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L65) · `OAI.ExactQuantumFactoring.State`

## *gate matrix*

Let g be an *elementary gate*. Let C = *controlled flag*(g).

All of the following hold:
- For all lists a' and b' of Booleans, *gate matrix*(g, *list with head*(*Boolean false*, a'), *list with head*(*Boolean false*, b')) = ((1 if a' = b', and 0 otherwise) if C = *Boolean true*, and *uncontrolled matrix*(g, *list with head*(*Boolean false*, a'), *list with head*(*Boolean false*, b')) otherwise).
- For all lists a' and b' of Booleans, *gate matrix*(g, *list with head*(*Boolean true*, a'), *list with head*(*Boolean true*, b')) = (*uncontrolled matrix*(g, a', b') if C = *Boolean true*, and *uncontrolled matrix*(g, *list with head*(*Boolean true*, a'), *list with head*(*Boolean true*, b')) otherwise).
- Let a and b be lists of Booleans. Suppose that for all lists l and l_1 of Booleans, if a = *list with head*(*Boolean false*, l), then if b = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for all lists l and l_1 of Booleans, if a = *list with head*(*Boolean true*, l), then if b = *list with head*(*Boolean true*, l_1), then *false* holds. Then *gate matrix*(g, a, b) = (0 if C = *Boolean true*, and *uncontrolled matrix*(g, a, b) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L49) · `OAI.ExactQuantumFactoring.Gate.matrix`

## *CNOT*

*CNOT* is a *primitive gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L13) · `OAI.ExactQuantumFactoring.Primitive.cnot` · constructor of `OAI.ExactQuantumFactoring.Primitive`

## *Hadamard*

*Hadamard* is a *primitive gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L13) · `OAI.ExactQuantumFactoring.Primitive.hadamard` · constructor of `OAI.ExactQuantumFactoring.Primitive`

## *NOT*

*NOT* is a *primitive gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L13) · `OAI.ExactQuantumFactoring.Primitive.not` · constructor of `OAI.ExactQuantumFactoring.Primitive`

## *phase*

*phase* is a *primitive gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L13) · `OAI.ExactQuantumFactoring.Primitive.phase` · constructor of `OAI.ExactQuantumFactoring.Primitive`

## *Toffoli*

*Toffoli* is a *primitive gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L13) · `OAI.ExactQuantumFactoring.Primitive.toffoli` · constructor of `OAI.ExactQuantumFactoring.Primitive`

## *uncontrolled matrix*

Let g be an *elementary gate*. Let a and b be lists of Booleans.

By definition, *uncontrolled matrix*(g, a, b) = (*conjugate*(*primitive matrix*(*underlying primitive*(g), b, a)) if *inverse flag*(g) = *Boolean true*, and *primitive matrix*(*underlying primitive*(g), a, b) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L46) · `OAI.ExactQuantumFactoring.Gate.baseMatrix`

## *primitive matrix*

All of the following hold:
- For all Booleans a and b, *primitive matrix*(*NOT*, [a], [b]) = (1 if a = ¬b, and 0 otherwise).
- For all Booleans a, b, c and d, *primitive matrix*(*CNOT*, [a, b], [c, d]) = (1 if a = c and b = *exclusive or*(c, d), and 0 otherwise).
- For all Booleans a, b, c, d, e and f, *primitive matrix*(*Toffoli*, [a, b, c], [d, e, f]) = (1 if a = d and b = e and c = *exclusive or*(f, d ∧ e), and 0 otherwise).
- For all Booleans a and b, *primitive matrix*(*Hadamard*, [a], [b]) = (−1 if a ∧ b = *Boolean true*, and 1 otherwise) / √2.
- For all Booleans a and b, *primitive matrix*(*phase*, [a], [b]) = ((*imaginary unit* if b = *Boolean true*, and 1 otherwise) if a = b, and 0 otherwise).
- Let p be a *primitive gate*. Let l and l_1 be lists of Booleans. Suppose that for all Booleans b and b_1, if p = *NOT*, then if l = [b], then if l_1 = [b_1], then *false* holds. Suppose that for all Booleans b, b_1, b_2 and b_3, if p = *CNOT*, then if l = [b, b_1], then if l_1 = [b_2, b_3], then *false* holds. Suppose that for all Booleans b, b_1, b_2, b_3, b_4 and b_5, if p = *Toffoli*, then if l = [b, b_1, b_2], then if l_1 = [b_3, b_4, b_5], then *false* holds. Suppose that for all Booleans b and b_1, if p = *Hadamard*, then if l = [b], then if l_1 = [b_1], then *false* holds. Suppose that for all Booleans b and b_1, if p = *phase*, then if l = [b], then if l_1 = [b_1], then *false* holds. Then *primitive matrix*(p, l, l_1) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ExactQuantumFactoring.lean#L34) · `OAI.ExactQuantumFactoring.Primitive.matrix`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *CNOT* | `OAI.ExactQuantumFactoring.Primitive.cnot` |
| *Hadamard* | `OAI.ExactQuantumFactoring.Primitive.hadamard` |
| *NOT* | `OAI.ExactQuantumFactoring.Primitive.not` |
| *Toffoli* | `OAI.ExactQuantumFactoring.Primitive.toffoli` |
| *basis bit* | `OAI.ExactQuantumFactoring.readBit` |
| *binary digit of* | `Nat.testBit` |
| *bit length* | `Nat.size` |
| *circuit action* | `OAI.ExactQuantumFactoring.Circuit.apply` |
| *circuit encoding* | `OAI.ExactQuantumFactoring.Circuit.encode` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *computational basis* | `OAI.ExactQuantumFactoring.Basis` |
| *concatenated images* | `List.flatMap` |
| *conjugate* | `Star.star` |
| *constant list* | `List.replicate` |
| *controlled flag* | `OAI.ExactQuantumFactoring.Gate.controlled` |
| *elementary gate* | `OAI.ExactQuantumFactoring.Gate` |
| *elementary gate constructor* | `OAI.ExactQuantumFactoring.Gate.mk` |
| *exclusive or* | `Bool.xor` |
| *false* | `False` |
| *finite* | `Finite` |
| *gate* | `OAI.ExactQuantumFactoring.Instruction.gate` |
| *gate arity* | `OAI.ExactQuantumFactoring.Gate.arity` |
| *gate matrix* | `OAI.ExactQuantumFactoring.Gate.matrix` |
| *imaginary unit* | `Complex.I` |
| *input basis string* | `OAI.ExactQuantumFactoring.inputBasis` |
| *instruction* | `OAI.ExactQuantumFactoring.Instruction` |
| *instruction constructor* | `OAI.ExactQuantumFactoring.Instruction.mk` |
| *instruction encoding* | `OAI.ExactQuantumFactoring.Instruction.encode` |
| *instruction list* | `OAI.ExactQuantumFactoring.Circuit.instructions` |
| *instruction matrix* | `OAI.ExactQuantumFactoring.Instruction.matrix` |
| *inverse flag* | `OAI.ExactQuantumFactoring.Gate.inverse` |
| *left fold* | `List.foldl` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *main theorem* | `OAI.ExactQuantumFactoring.MainTheorem` |
| *matrix-vector product* | `Matrix.mulVec` |
| *output list* | `OAI.ExactQuantumFactoring.outputList` |
| *output state* | `OAI.ExactQuantumFactoring.Circuit.outputState` |
| *padded length* | `OAI.ExactQuantumFactoring.paddedLength` |
| *padded prime factorization* | `OAI.ExactQuantumFactoring.CorrectEncoding` |
| *pairwise related in order* | `List.Pairwise` |
| *phase* | `OAI.ExactQuantumFactoring.Primitive.phase` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time uniform* | `OAI.ExactQuantumFactoring.Uniform` |
| *polynomially sized* | `OAI.ExactQuantumFactoring.PolynomialResources` |
| *prime* | `Nat.Prime` |
| *primitive arity* | `OAI.ExactQuantumFactoring.Primitive.arity` |
| *primitive code* | `OAI.ExactQuantumFactoring.Primitive.code` |
| *primitive gate* | `OAI.ExactQuantumFactoring.Primitive` |
| *primitive matrix* | `OAI.ExactQuantumFactoring.Primitive.matrix` |
| *probability of correct output* | `OAI.ExactQuantumFactoring.Circuit.correctProbability` |
| *product* | `List.prod` |
| *quantum circuit* | `OAI.ExactQuantumFactoring.Circuit` |
| *quantum circuit constructor* | `OAI.ExactQuantumFactoring.Circuit.mk` |
| *qubit count* | `OAI.ExactQuantumFactoring.Circuit.qubits` |
| *squared modulus* | `Complex.normSq` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *state vector* | `OAI.ExactQuantumFactoring.State` |
| *unary word* | `OAI.ExactQuantumFactoring.natWord` |
| *uncontrolled matrix* | `OAI.ExactQuantumFactoring.Gate.baseMatrix` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *underlying primitive* | `OAI.ExactQuantumFactoring.Gate.primitive` |
| *wiring* | `OAI.ExactQuantumFactoring.Instruction.wire` |
