# Glossary · Parity is not in QAC⁰ (result 274)

Definitions of the labels in [the QACParity readings](../QACParity.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *parity lower bound for QAC0*

By definition, *parity lower bound for QAC0* holds if and only if the following holds.

Let d ∈ ℕ. Let c and ε be real numbers.

Suppose that 1 ≤ c. Suppose that 0 < ε. Suppose that ε ≤ 1 / 2.

Then there is n₀ ∈ ℕ, depending only on d, c and ε, with the following property.

Let n ∈ ℕ.

Suppose that n ≥ n₀.

Let N ≥ n with (in ℝ, N ≤ n<sup>c</sup>). Let layers be a list of elements of *circuit layer*(N) with *length*(layers) ≤ d. Let out ∈ {0, …, N − 1}.

Then it is not the case that 1 / 2 + ε ≤ *success probability*(*circuit matrix*(layers), out, x) for every element x of *word*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L61) · `OAI.QAC.ParityStatement`

## *circuit layer*

Let N ∈ ℕ. Let gates be a list of elements of *gate*(N).

Suppose that the entries of gates are *pairwise related in order* by (A ↦ the property B ↦ *support*(A) and *support*(B) are *disjoint*).

Together, these make the element of *circuit layer*(N) whose *gates* are gates.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L40) · `OAI.QAC.PhysicalLayer`

## *word*

Let N ∈ ℕ.

By definition, elements of *word*(N) are functions from {0, …, N − 1} to *bit*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L11) · `OAI.QAC.Word`

## *circuit matrix*

Let N ∈ ℕ. Let layers be a list of elements of *circuit layer*(N).

By definition, *circuit matrix*(layers) = *product*(*reverse*((the list of *layer matrix*(x) for the entries x of layers))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L47) · `OAI.QAC.physicalCircuitMatrix`

## *success probability*

Let n and N be natural numbers. Let W be an element of *operator*(N). Let out ∈ {0, …, N − 1}. Let x be an element of *word*(n).

By definition, *success probability*(W, out, x) = (the sum of ((*squared modulus*)(W(y, *padded input*(N, x))) if y(out) = *parity*(x), and 0 otherwise) over all elements y of *word*(N)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L57) · `OAI.QAC.successProbability`

## *bit*

By definition, *bits* are elements of {0, …, 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L10) · `OAI.QAC.Bit`

## *gate*

Let N ∈ ℕ.

All of the following hold:
- Let q ∈ {0, …, N − 1}. Let u be a member of *unitary group*(*bit*, ℂ). Then *single-qubit gate*(q, u) is an element of *gate*(N).
- Let controls be a finite set of elements of {0, …, N − 1}. Let target ∈ {0, …, N − 1}. Suppose that target ∉ controls. Then *Toffoli gate*(controls, target) is an element of *gate*(N).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L19) · `OAI.QAC.Gate`

## *support*

Let N ∈ ℕ.

All of the following hold:
- Let q ∈ {0, …, N − 1}. Let u be a member of *unitary group*(*bit*, ℂ). Then *support*(*single-qubit gate*(q, u)) = {q}.
- Let c be a finite set of elements of {0, …, N − 1}. Let t ∈ {0, …, N − 1}. Suppose that t ∉ c. Then *support*(*Toffoli gate*(c, t)) = *insert*(t, c).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L26) · `OAI.QAC.Gate.support`

## *operator*

Let N ∈ ℕ.

By definition, elements of *operator*(N) are elements of *matrix*(*word*(N), *word*(N), ℂ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L12) · `OAI.QAC.Operator`

## *gates*

*gates* is a field of *circuit layer*: the entry of *circuit layer* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L41) · `OAI.QAC.PhysicalLayer.gates` · field of `OAI.QAC.PhysicalLayer`

## *circuit layer with*

*circuit layer with* is the constructor of *circuit layer*: the entry of *circuit layer* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L40) · `OAI.QAC.PhysicalLayer.mk` · constructor of `OAI.QAC.PhysicalLayer`

## *padded input*

Let n and N be natural numbers. Let x be an element of *word*(n). Let i ∈ {0, …, N − 1}.

By definition, *padded input*(N, x, i) = (x(⟨i⟩) if i < n, and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L51) · `OAI.QAC.inputWord`

## *layer matrix*

Let N ∈ ℕ. Let L be an element of *circuit layer*(N).

By definition, *layer matrix*(L) = *product*((the list of *gate matrix*(x) for the entries x of *gates*(L))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L44) · `OAI.QAC.physicalLayerMatrix`

## *single-qubit gate*

Let N ∈ ℕ. Let q ∈ {0, …, N − 1}. Let u be a member of *unitary group*(*bit*, ℂ).

Then *single-qubit gate*(q, u) is an element of *gate*(N).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L21) · `OAI.QAC.Gate.local` · constructor of `OAI.QAC.Gate`

## *gate matrix*

Let N ∈ ℕ.

All of the following hold:
- Let q ∈ {0, …, N − 1}. Let u be a member of *unitary group*(*bit*, ℂ). Then *gate matrix*(*single-qubit gate*(q, u)) = *tensor product matrix*((i ↦ (u if i = q, and 1 otherwise))).
- Let c be a finite set of elements of {0, …, N − 1}. Let t ∈ {0, …, N − 1}. Suppose that t ∉ c. Then *gate matrix*(*Toffoli gate*(c, t)) = (x ↦ (y ↦ (1 if x = *Toffoli image*(c, t, y), and 0 otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L34) · `OAI.QAC.Gate.matrix`

## *Toffoli gate*

Let N ∈ ℕ. Let controls be a finite set of elements of {0, …, N − 1}. Let target ∈ {0, …, N − 1}.

Suppose that target ∉ controls.

Then *Toffoli gate*(controls, target) is an element of *gate*(N).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L22) · `OAI.QAC.Gate.toffoli` · constructor of `OAI.QAC.Gate`

## *tensor product matrix*

Let N ∈ ℕ. Let a be a function from {0, …, N − 1} to *single-qubit operator*. Let x and y be elements of *word*(N).

By definition, *tensor product matrix*(a, x, y) = (the product of a(i, x(i), y(i)) over all i ∈ {0, …, N − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L15) · `OAI.QAC.tensorMatrix`

## *single-qubit operator*

By definition, *single-qubit operators* are elements of *matrix*(*bit*, *bit*, ℂ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/QACParity.lean#L13) · `OAI.QAC.QubitOperator`

## Labels without a checked definition

- *Toffoli image* `OAI.QAC.Gate.toffoliWord`: no reading yet (ValueError: the numeral 1 of a type that wraps around may be another number, which a reading does not write yet)
- *parity* `OAI.QAC.parity`: no reading yet (ValueError: ∑ on Fin is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Toffoli gate* | `OAI.QAC.Gate.toffoli` |
| *Toffoli image* | `OAI.QAC.Gate.toffoliWord` |
| *bit* | `OAI.QAC.Bit` |
| *circuit layer* | `OAI.QAC.PhysicalLayer` |
| *circuit layer with* | `OAI.QAC.PhysicalLayer.mk` |
| *circuit matrix* | `OAI.QAC.physicalCircuitMatrix` |
| *disjoint* | `Disjoint` |
| *gate* | `OAI.QAC.Gate` |
| *gate matrix* | `OAI.QAC.Gate.matrix` |
| *gates* | `OAI.QAC.PhysicalLayer.gates` |
| *insert* | `Insert.insert` |
| *layer matrix* | `OAI.QAC.physicalLayerMatrix` |
| *length* | `List.length` |
| *matrix* | `Matrix` |
| *operator* | `OAI.QAC.Operator` |
| *padded input* | `OAI.QAC.inputWord` |
| *pairwise related in order* | `List.Pairwise` |
| *parity* | `OAI.QAC.parity` |
| *parity lower bound for QAC0* | `OAI.QAC.ParityStatement` |
| *product* | `List.prod` |
| *reverse* | `List.reverse` |
| *single-qubit gate* | `OAI.QAC.Gate.local` |
| *single-qubit operator* | `OAI.QAC.QubitOperator` |
| *squared modulus* | `Complex.normSq` |
| *success probability* | `OAI.QAC.successProbability` |
| *support* | `OAI.QAC.Gate.support` |
| *tensor product matrix* | `OAI.QAC.tensorMatrix` |
| *unitary group* | `Matrix.unitaryGroup` |
| *word* | `OAI.QAC.Word` |
