# Glossary · Approximate counting of common integer polymatroid bases (result 114)

Definitions of the labels in [the CommonBasesFPRAS readings](../CommonBasesFPRAS.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let k, s and n be natural numbers. Let P be an element of *program*(k, s). Let O be an element of *independence oracle*(n).

## *FPRAS for common bases*

By definition, *FPRAS for common bases* holds if and only if the following holds.

There are k, s ∈ ℕ, an element P of *program*(k, s), C ∈ ℕ and d ∈ ℕ with the following properties:
- 0 < C.
- Let n and r be natural numbers. Let M₁ and M₂ be elements of *matroid*({0, …, n − 1}). Let O be an element of *independence oracle*(n). Let ε and δ be rational numbers. Let I = *initial configuration*(k, s, n, r, ε, δ). Suppose that the *ground set* of M₁ = the universal set. Suppose that the *ground set* of M₂ = the universal set. Suppose that *rank*(M₁) = r. Suppose that *rank*(M₂) = r. Suppose that O is an *exact independence oracle* for M₁ and M₂. Suppose that 0 < ε. Suppose that ε < 1. Suppose that 0 < δ. Suppose that δ < 1. Let B = *resource bound*(C, d, n, r, ε, δ). Let Z = *number of common bases*(M₁, M₂). All of the following hold:
  - Let bits be a sequence of Booleans. Let out = *execution*(P, O, I, bits, B). All of the following hold:
    - *has a value*(*output*(out)) = *true*.
    - *oracle calls*(out) ≤ B.
    - *bit operations*(out) ≤ B.
    - Let z ∈ ℚ. Suppose that *output*(out) = *some*(z). All of the following hold:
      - 0 ≤ z.
      - Suppose that Z = 0. Then z = 0.
  - (1 − δ) · 2<sup>B</sup> ≤ *cardinality*(the type ↥(the set of functions bits from {0, …, B − 1} to Bool such that there is z ∈ ℚ such that *output*(*execution*(P, O, I, *zero-padded bits*(bits), B)) = *some*(z) and z is *within relative error* ε of Z)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L108) · `OAI.CommonBasesFPRAS.MainTheorem`

## *exact independence oracle*

Let n ∈ ℕ. Let M₁ and M₂ be elements of *matroid*({0, …, n − 1}). Let O be an element of *independence oracle*(n).

By definition, O is an *exact independence oracle* for M₁ and M₂ if and only if the following holds.

Let which be a Boolean. Let A be a function from {0, …, n − 1} to Bool.

Then O(which, A) = *true* if and only if {i ∈ {0, …, n − 1} : A(i) = *true*} is *independent* in (M₂ if which = *true*, and M₁ otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L9) · `OAI.CommonBasesFPRAS.ExactOracles`

## *independence oracle*

Let n ∈ ℕ.

By definition, elements of *independence oracle*(n) are functions from Bool and ({0, …, n − 1} → Bool) to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L7) · `OAI.CommonBasesFPRAS.IndependenceOracle`

## *bit operations*

*bit operations* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L36) · `OAI.CommonBasesFPRAS.MachineConfig.bitOperations` · field of `OAI.CommonBasesFPRAS.MachineConfig`

## *oracle calls*

*oracle calls* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L35) · `OAI.CommonBasesFPRAS.MachineConfig.oracleCalls` · field of `OAI.CommonBasesFPRAS.MachineConfig`

## *output*

*output* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L34) · `OAI.CommonBasesFPRAS.MachineConfig.output` · field of `OAI.CommonBasesFPRAS.MachineConfig`

## *program*

Let k and s be natural numbers.

By definition, elements of *program*(k, s) are functions from {0, …, s} to *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L25) · `OAI.CommonBasesFPRAS.Program`

## *number of common bases*

Let n ∈ ℕ. Let M₁ and M₂ be elements of *matroid*({0, …, n − 1}).

By definition, *number of common bases*(M₁, M₂) = *cardinality*(the type ↥(the set of finite sets A of elements of {0, …, n − 1} such that *underlying set*(A) is a *base* of M₁ and *underlying set*(A) is a *base* of M₂)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L14) · `OAI.CommonBasesFPRAS.commonBaseCount`

## *execution*

*Setting A.* Let c be an element of *machine configuration*(k, s). Let bits be a sequence of Booleans.

All of the following hold:
- *execution*(P, O, c, bits, 0) = c.
- *execution*(P, O, c, bits, t + 1) = *machine step*(P, O, bits(t), *execution*(P, O, c, bits, t)) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L94) · `OAI.CommonBasesFPRAS.execution`

## *zero-padded bits*

Let B ∈ ℕ. Let bits be a function from {0, …, B − 1} to Bool. Let t ∈ ℕ.

By definition, *zero-padded bits*(bits, t) = (bits(⟨t⟩) if t < B, and *false* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L99) · `OAI.CommonBasesFPRAS.finiteBits`

## *initial configuration*

Let k, s, n and r be natural numbers. Let ε and δ be rational numbers.

Then *initial configuration*(k, s, n, r, ε, δ) = (the *machine configuration* whose *registers* are (i ∈ {0, …, (k + 7)} ↦ *match 1*((the constant function (the type (List Bool))), i, (the constant function (the *binary digits* of n)), (the constant function (the *binary digits* of r)), (the constant function (the *binary digits* of *absolute value*(the *numerator* of ε))), (the constant function (the *binary digits* of (the *denominator* of ε))), (the constant function (the *binary digits* of *absolute value*(the *numerator* of δ))), (the constant function (the *binary digits* of (the *denominator* of δ))), (the constant function []))), whose *current line* is 0, whose *output* is *none*, whose *oracle calls* are 0 and whose *bit operations* are 0).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L42) · `OAI.CommonBasesFPRAS.initialConfig`

## *within relative error*

Let ε ∈ ℚ. Let Z ∈ ℕ. Let z ∈ ℚ.

By definition, z is *within relative error* ε of Z if and only if the following holds.

(1 − ε) · Z ≤ z ≤ (1 + ε) · Z.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L102) · `OAI.CommonBasesFPRAS.relativeAccuracy`

## *resource bound*

Let C, d, n and r be natural numbers. Let ε and δ be rational numbers.

By definition, *resource bound*(C, d, n, r, ε, δ) = C · (1 + n + *input size*(n, r, ε, δ) + *natural ceiling*(ε⁻¹) + *ceiling logarithm*(2, *natural ceiling*(δ⁻¹)))<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L105) · `OAI.CommonBasesFPRAS.resourceBound`

## *instruction*

Let k and s be natural numbers. Let I = *instruction*(k, s).

All of the following hold:
- Let register ∈ {0, …, (k + 7)}. Let bit be a Boolean. Let next ∈ {0, …, s}. Then *push*(register, bit, next) is an element of I.
- Let register ∈ {0, …, (k + 7)}. Let empty, zero and one be elements of {0, …, s}. Then *pop*(register, empty, zero, one) is an element of I.
- For all elements of {0, …, s} zero and one, *coin flip*(k, zero, one) is an element of I.
- Let which be a Boolean. Let register ∈ {0, …, (k + 7)}. Let no and yes be elements of {0, …, s}. Then *oracle query*(which, register, no, yes) is an element of I.
- *halt*(k, s) is an element of I.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L18) · `OAI.CommonBasesFPRAS.Instruction`

## *machine configuration*

Let k and s be natural numbers. Let registers be a function from {0, …, (k + 7)} to lists of Booleans. Let control ∈ {0, …, s}. Let output be an optional element of ℚ. Let oracleCalls and bitOperations be natural numbers.

Together, these make the element of *machine configuration*(k, s) whose *registers* are registers, whose *current line* is control, whose *output* is output, whose *oracle calls* are oracleCalls and whose *bit operations* are bitOperations.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L31) · `OAI.CommonBasesFPRAS.MachineConfig`

## *current line*

*current line* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L33) · `OAI.CommonBasesFPRAS.MachineConfig.control` · field of `OAI.CommonBasesFPRAS.MachineConfig`

## *registers*

*registers* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L32) · `OAI.CommonBasesFPRAS.MachineConfig.registers` · field of `OAI.CommonBasesFPRAS.MachineConfig`

## *input size*

Let n and r be natural numbers. Let ε and δ be rational numbers.

By definition, *input size*(n, r, ε, δ) = 6 + *length*(the *binary digits* of n) + *length*(the *binary digits* of r) + *length*(the *binary digits* of *absolute value*(the *numerator* of ε)) + *length*(the *binary digits* of (the *denominator* of ε)) + *length*(the *binary digits* of *absolute value*(the *numerator* of δ)) + *length*(the *binary digits* of (the *denominator* of δ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L38) · `OAI.CommonBasesFPRAS.inputLength`

## *machine step*

*Setting A.* Let randomBit be a Boolean. Let c be an element of *machine configuration*(k, s). Let Q = *bit operations*(c). Let U = *oracle calls*(c). Let V = *registers*(c). Let R = V(⟨6⟩). Let K = *little-endian binary value*(R). Let N = V(⟨7⟩). Let M = *little-endian binary value*(N). Let W = *current line*(c). Let Y = *output*(c).

Then *machine step*(P, O, randomBit, c) = (c if *has a value*(Y) = *true*, and otherwise ((the *machine configuration* whose *registers* are (V with i sent to *list with head*(b, V(i))), whose *current line* is next, whose *output* is Y, whose *oracle calls* are U and whose *bit operations* are Q + 1) if P(W) = *push*(i, b, next), ((the *machine configuration* whose *registers* are V, whose *current line* is empty, whose *output* is Y, whose *oracle calls* are U and whose *bit operations* are Q + 1) if V(i) = [], and (the *machine configuration* whose *registers* are (V with i sent to l), whose *current line* is (one if b = *true*, and zero otherwise), whose *output* is Y, whose *oracle calls* are U and whose *bit operations* are Q + 1) if V(i) = *list with head*(b, l)) if P(W) = *pop*(i, empty, zero, one), (the *machine configuration* whose *registers* are V, whose *current line* is (one if randomBit = *true*, and zero otherwise), whose *output* is Y, whose *oracle calls* are U and whose *bit operations* are Q + 1) if P(W) = *coin flip*(k, zero, one), ((the *machine configuration* whose *registers* are V, whose *current line* is (yes if O(which, (j ∈ {0, …, n − 1} ↦ (x if x is the entry of V(i) at position j, and *false* if V(i) has no entry at position j))) = *true*, and no otherwise), whose *output* is Y, whose *oracle calls* are U + 1 and whose *bit operations* are Q + *length*(V(i)) + n + 1) if V(i) has length n, and (the *machine configuration* whose *registers* are V, whose *current line* is W, whose *output* is *some*(0), whose *oracle calls* are U and whose *bit operations* are Q + *length*(V(i)) + n + 1) otherwise) if P(W) = *oracle query*(which, i, no, yes), and (the *machine configuration* whose *registers* are V, whose *current line* is W, whose *output* is *some*(K / M), whose *oracle calls* are U and whose *bit operations* are Q + *length*(R) + *length*(N) + 1) if P(W) = *halt*(k, s))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L53) · `OAI.CommonBasesFPRAS.machineStep`

## *coin flip*

Let k and s be natural numbers. Let zero and one be elements of {0, …, s}.

Then *coin flip*(k, zero, one) is an element of *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L21) · `OAI.CommonBasesFPRAS.Instruction.coin` · constructor of `OAI.CommonBasesFPRAS.Instruction`

## *halt*

Let k and s be natural numbers.

Then *halt*(k, s) is an element of *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L23) · `OAI.CommonBasesFPRAS.Instruction.halt` · constructor of `OAI.CommonBasesFPRAS.Instruction`

## *pop*

Let k and s be natural numbers. Let register ∈ {0, …, (k + 7)}. Let empty, zero and one be elements of {0, …, s}.

Then *pop*(register, empty, zero, one) is an element of *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L20) · `OAI.CommonBasesFPRAS.Instruction.pop` · constructor of `OAI.CommonBasesFPRAS.Instruction`

## *push*

Let k and s be natural numbers. Let register ∈ {0, …, (k + 7)}. Let bit be a Boolean. Let next ∈ {0, …, s}.

Then *push*(register, bit, next) is an element of *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L19) · `OAI.CommonBasesFPRAS.Instruction.push` · constructor of `OAI.CommonBasesFPRAS.Instruction`

## *oracle query*

Let k and s be natural numbers. Let which be a Boolean. Let register ∈ {0, …, (k + 7)}. Let no and yes be elements of {0, …, s}.

Then *oracle query*(which, register, no, yes) is an element of *instruction*(k, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L22) · `OAI.CommonBasesFPRAS.Instruction.query` · constructor of `OAI.CommonBasesFPRAS.Instruction`

## *mk*

*mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L31) · `OAI.CommonBasesFPRAS.MachineConfig.mk` · constructor of `OAI.CommonBasesFPRAS.MachineConfig`

## *little-endian binary value*

All of the following hold:
- *little-endian binary value*([]) = 0.
- Let b be a Boolean. Let l be a list of Booleans. Then *little-endian binary value*(*list with head*(b, l)) = (1 if b = *true*, and 0 otherwise) + 2 · *little-endian binary value*(l).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CommonBasesFPRAS.lean#L27) · `OAI.CommonBasesFPRAS.binaryValue`

## Labels without a checked definition

- *match 1* `OAI.CommonBasesFPRAS.initialConfig.match_1`: no reading yet (ValueError: Not a definition statement of OAI.CommonBasesFPRAS.initialConfig.match_1)

## Labels

| Label | Lean constant |
|---|---|
| *FPRAS for common bases* | `OAI.CommonBasesFPRAS.MainTheorem` |
| *absolute value* | `Int.natAbs` |
| *base* | `Matroid.IsBase` |
| *binary digits* | `Nat.bits` |
| *bit operations* | `OAI.CommonBasesFPRAS.MachineConfig.bitOperations` |
| *cardinality* | `Nat.card` |
| *ceiling logarithm* | `Nat.clog` |
| *coin flip* | `OAI.CommonBasesFPRAS.Instruction.coin` |
| *current line* | `OAI.CommonBasesFPRAS.MachineConfig.control` |
| *denominator* | `Rat.den` |
| *exact independence oracle* | `OAI.CommonBasesFPRAS.ExactOracles` |
| *execution* | `OAI.CommonBasesFPRAS.execution` |
| *false* | `Bool.false` |
| *ground set* | `Matroid.E` |
| *halt* | `OAI.CommonBasesFPRAS.Instruction.halt` |
| *has a value* | `Option.isSome` |
| *independence oracle* | `OAI.CommonBasesFPRAS.IndependenceOracle` |
| *independent* | `Matroid.Indep` |
| *initial configuration* | `OAI.CommonBasesFPRAS.initialConfig` |
| *input size* | `OAI.CommonBasesFPRAS.inputLength` |
| *instruction* | `OAI.CommonBasesFPRAS.Instruction` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *little-endian binary value* | `OAI.CommonBasesFPRAS.binaryValue` |
| *machine configuration* | `OAI.CommonBasesFPRAS.MachineConfig` |
| *machine step* | `OAI.CommonBasesFPRAS.machineStep` |
| *match 1* | `OAI.CommonBasesFPRAS.initialConfig.match_1` |
| *matroid* | `Matroid` |
| *mk* | `OAI.CommonBasesFPRAS.MachineConfig.mk` |
| *natural ceiling* | `Nat.ceil` |
| *none* | `Option.none` |
| *number of common bases* | `OAI.CommonBasesFPRAS.commonBaseCount` |
| *numerator* | `Rat.num` |
| *oracle calls* | `OAI.CommonBasesFPRAS.MachineConfig.oracleCalls` |
| *oracle query* | `OAI.CommonBasesFPRAS.Instruction.query` |
| *output* | `OAI.CommonBasesFPRAS.MachineConfig.output` |
| *pop* | `OAI.CommonBasesFPRAS.Instruction.pop` |
| *program* | `OAI.CommonBasesFPRAS.Program` |
| *push* | `OAI.CommonBasesFPRAS.Instruction.push` |
| *rank* | `Matroid.eRank` |
| *registers* | `OAI.CommonBasesFPRAS.MachineConfig.registers` |
| *resource bound* | `OAI.CommonBasesFPRAS.resourceBound` |
| *some* | `Option.some` |
| *true* | `Bool.true` |
| *underlying set* | `SetLike.coe` |
| *within relative error* | `OAI.CommonBasesFPRAS.relativeAccuracy` |
| *zero-padded bits* | `OAI.CommonBasesFPRAS.finiteBits` |
