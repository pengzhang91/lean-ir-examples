# Glossary · Strongly polynomial-time linear programming (result 380)

Definitions of the labels in [the LinearProgramming readings](../LinearProgramming.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let K be a type that is a *field*. Assume that K is a *linear order*. Let m and d be natural numbers. Let A be an element of *matrix*({0, …, m − 1}, {0, …, d − 1}, K).

### Setting B

Let K be a type that is a *field*. Assume that K is a *linear order*. Assume that K is *a strictly ordered ring*.

### Setting C

Let K be a type. Let s be an element of *machine state*(K).

## *strongly polynomial feasibility*

By definition, *strongly polynomial feasibility* holds if and only if the following holds.

There are a *RAM program* p, c ∈ ℕ, e ∈ ℕ, bC ∈ ℕ and bE ∈ ℕ with the following property.

Let m and d be natural numbers.

Suppose that 0 < m. Suppose that 0 < d.

Let A be an element of *matrix*({0, …, m − 1}, {0, …, d − 1}, ℚ). Let b be a function from {0, …, m − 1} to ℚ.

There are k ∈ ℕ and a function t from {0, …, k} to *machine state*(ℚ) with the following properties:
- t is a *trace* of p from *initial state*([m, d], *input encoding*(A, b)) with k steps.
- k ≤ *polynomial bound*(c, e, m + d).
- *polynomial bound*(bC, bE, *total bit length*(*input encoding*(A, b))) is a *register bit bound* for t(i) for every i ∈ {0, …, k}.
- t(*last index*(k)) outputs a *correct feasibility answer* for (A, b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L146) · `OAI.Optimization.LinearProgramming.StronglyPolynomialFeasibility`

## *strongly polynomial optimization*

By definition, *strongly polynomial optimization* holds if and only if the following holds.

There are a *RAM program* p, c ∈ ℕ, e ∈ ℕ, bC ∈ ℕ and bE ∈ ℕ with the following property.

Let m and d be natural numbers.

Suppose that 0 < m. Suppose that 0 < d.

Let A be an element of *matrix*({0, …, m − 1}, {0, …, d − 1}, ℚ). Let b be a function from {0, …, m − 1} to ℚ. Let obj be a function from {0, …, d − 1} to ℚ. Let w = *input encoding*(A, b) ++ *list of values*(obj).

There are k ∈ ℕ and a function t from {0, …, k} to *machine state*(ℚ) with the following properties:
- t is a *trace* of p from *initial state*([m, d], w) with k steps.
- k ≤ *polynomial bound*(c, e, m + d).
- *polynomial bound*(bC, bE, *total bit length*(w)) is a *register bit bound* for t(i) for every i ∈ {0, …, k}.
- t(*last index*(k)) outputs a *correct maximization answer* for (A, b, obj).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L155) · `OAI.Optimization.LinearProgramming.StronglyPolynomialOptimization`

## *correct feasibility answer*

*Setting A.* Let b be a function from {0, …, m − 1} to K. Let s be an element of *machine state*(K).

By definition, s outputs a *correct feasibility answer* for (A, b) if and only if the following holds.

At least one of the following holds:
- *output*(s) = *some*(0) and *register vector*(s, 0, d) is *feasible* for (A, b).
- *output*(s) = *some*(1) and *register vector*(s, 0, m) is a *sparse Farkas certificate* for (A, b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L127) · `OAI.Optimization.LinearProgramming.FeasibilityOutput`

## *correct maximization answer*

Let m and d be natural numbers. Let A be an element of *matrix*({0, …, m − 1}, {0, …, d − 1}, ℚ). Let b be a function from {0, …, m − 1} to ℚ. Let c be a function from {0, …, d − 1} to ℚ. Let s be an element of *machine state*(ℚ). Let O = *output*(s).

By definition, s outputs a *correct maximization answer* for (A, b, c) if and only if the following holds.

Let x = *register vector*(s, 0, d). Let y = *register vector*(s, d, m). Let value = *data register*(s, d + m). Let v = *register vector*(s, d, d).

At least one of the following holds:
- O = *some*(0) and *register vector*(s, 0, m) is a *sparse Farkas certificate* for (A, b).
- At least one of the following holds:
  - All of the following hold:
    - O = *some*(1).
    - x is *feasible* for (A, b).
    - 0 ≤ y.
    - *matrix-vector product*(*transpose*(A), y) = c.
    - *dot product*(c, x) = value.
    - *dot product*(b, y) = value.
    - Let z be a function from {0, …, d − 1} to ℚ. Suppose that z is *feasible* for (A, b). Then *dot product*(c, z) ≤ value.
  - O = *some*(2) and x is *feasible* for (A, b) and *matrix-vector product*(A, v) ≤ 0 and *dot product*(c, v) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L133) · `OAI.Optimization.LinearProgramming.OptimizationOutput`

## *RAM program*

By definition, *RAM programs* are lists of *instructions*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L32) · `OAI.Optimization.LinearProgramming.RAM.Program`

## *machine state*

Let K be a type. Let pc ∈ ℕ. Let data be a sequence of elements of K. Let index be a sequence of natural numbers. Let output be an optional element of ℕ.

Together, these make the element of *machine state*(K) whose *program counter* is pc, whose *data register* is data, whose *index register* is index and whose *output* is output.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L34) · `OAI.Optimization.LinearProgramming.RAM.State`

## *trace*

*Setting B.* Let p be a *RAM program*. Let s be an element of *machine state*(K). Let k ∈ ℕ. Let t be a function from {0, …, k} to *machine state*(K).

By definition, t is a *trace* of p from s with k steps if and only if the following holds.

All of the following hold:
- t(0) = s.
- *step*(p, t(*cast succ*(i))) = *some*(t(*successor*(i))) for every i ∈ {0, …, k − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L83) · `OAI.Optimization.LinearProgramming.RAM.Trace`

## *polynomial bound*

Let c, e and n be natural numbers.

By definition, *polynomial bound*(c, e, n) = c · (n + 1)<sup>e</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L88) · `OAI.Optimization.LinearProgramming.RAM.polyBound`

## *register bit bound*

Let B ∈ ℕ. Let s be an element of *machine state*(ℚ).

By definition, B is a *register bit bound* for s if and only if the following holds.

Let j ∈ ℕ.

Then *rational bit length*(*data register*(s, j)) ≤ B.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L97) · `OAI.Optimization.LinearProgramming.RAM.scalarBound`

## *initial state*

Let K be a type that is a *type with zero*. Let dims be a list of natural numbers. Let w be a word over K.

By definition, *initial state*(dims, w) = (the *machine state* whose *program counter* is 0, whose *data register* is (i ↦ (x if x is the entry of w at position i, and 0 if w has no entry at position i)), whose *index register* is (i ↦ (y if y is the entry of dims at position i, and 0 if dims has no entry at position i)) and whose *output* is *none*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L40) · `OAI.Optimization.LinearProgramming.RAM.start`

## *total bit length*

Let xs be a list of rational numbers.

By definition, *total bit length*(xs) = *sum of entries*((the list of *rational bit length*(x) for the entries x of xs)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L95) · `OAI.Optimization.LinearProgramming.RAM.totalBits`

## *input encoding*

Let K be a type. Let m and d be natural numbers. Let A be an element of *matrix*({0, …, m − 1}, {0, …, d − 1}, K). Let b be a function from {0, …, m − 1} to K.

By definition, *input encoding*(A, b) = *concatenation*(*list of values*((i ↦ *list of values*(A(i))))) ++ *list of values*(b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L112) · `OAI.Optimization.LinearProgramming.lpInput`

## *sparse Farkas certificate*

*Setting A.* Let b and y be functions from {0, …, m − 1} to K.

By definition, y is a *sparse Farkas certificate* for (A, b) if and only if the following holds.

0 ≤ y and *matrix-vector product*(*transpose*(A), y) = 0 and *dot product*(b, y) < 0 and (the number of i ∈ {0, …, m − 1} such that y(i) ≠ 0) ≤ *rank*(A) + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L122) · `OAI.Optimization.LinearProgramming.Certificate`

## *feasible*

*Setting A.* Let b be a function from {0, …, m − 1} to K. Let x be a function from {0, …, d − 1} to K.

By definition, x is *feasible* for (A, b) if and only if *matrix-vector product*(A, x) ≤ b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L119) · `OAI.Optimization.LinearProgramming.Feasible`

## *instruction*

All of the following hold:
- Let dst ∈ ℕ. Let q ∈ ℚ. Then *constant instruction*(dst, q) is an *instruction*.
- For all natural numbers dst and src, *copy instruction*(dst, src) is an *instruction*.
- For all natural numbers dst, left and right, *add instruction*(dst, left, right) is an *instruction*.
- For all natural numbers dst, left and right, *subtract instruction*(dst, left, right) is an *instruction*.
- For all natural numbers dst, left and right, *multiply instruction*(dst, left, right) is an *instruction*.
- For all natural numbers dst, left and right, *divide instruction*(dst, left, right) is an *instruction*.
- For all natural numbers dst and addr, *load instruction*(dst, addr) is an *instruction*.
- For all natural numbers addr and src, *store instruction*(addr, src) is an *instruction*.
- For all natural numbers dst and n, *index constant instruction*(dst, n) is an *instruction*.
- For all natural numbers dst and src, *index copy instruction*(dst, src) is an *instruction*.
- For all natural numbers dst and src, *index increment instruction*(dst, src) is an *instruction*.
- For all natural numbers dst and src, *index decrement instruction*(dst, src) is an *instruction*.
- For all natural numbers dst and addr, *index load instruction*(dst, addr) is an *instruction*.
- For all natural numbers addr and src, *index store instruction*(addr, src) is an *instruction*.
- For all natural numbers left, right, yes and no, *branch instruction*(left, right, yes, no) is an *instruction*.
- For all natural numbers left, right, yes and no, *index branch instruction*(left, right, yes, no) is an *instruction*.
- *jump instruction*(target) is an *instruction* for every target ∈ ℕ.
- *halt instruction*(tag) is an *instruction* for every tag ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L12) · `OAI.Optimization.LinearProgramming.RAM.Instr`

## *data register*

*data register* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L36) · `OAI.Optimization.LinearProgramming.RAM.State.data` · field of `OAI.Optimization.LinearProgramming.RAM.State`

## *index register*

*index register* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L37) · `OAI.Optimization.LinearProgramming.RAM.State.index` · field of `OAI.Optimization.LinearProgramming.RAM.State`

## *mk*

*mk* is the constructor of *machine state*: the entry of *machine state* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L34) · `OAI.Optimization.LinearProgramming.RAM.State.mk` · constructor of `OAI.Optimization.LinearProgramming.RAM.State`

## *output*

*output* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L38) · `OAI.Optimization.LinearProgramming.RAM.State.output` · field of `OAI.Optimization.LinearProgramming.RAM.State`

## *program counter*

*program counter* is a field of *machine state*: the entry of *machine state* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L35) · `OAI.Optimization.LinearProgramming.RAM.State.pc` · field of `OAI.Optimization.LinearProgramming.RAM.State`

## *rational bit length*

Let q ∈ ℚ.

By definition, *rational bit length*(q) = 3 + *integer binary logarithm*(*absolute value*(the *numerator* of q)) + *integer binary logarithm*(the *denominator* of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L91) · `OAI.Optimization.LinearProgramming.RAM.ratBits`

## *step*

*Setting B.* Let p be a *RAM program*. Let s be an element of *machine state*(K).

Then *step*(p, s) = *match 1*((the constant function (the constant function (the type (Option *machine state*(K))))), *output*(s), *optional entry*(p, *program counter*(s)), (i ↦ *execution result*(i, s)), (the constant function (the constant function *none*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L76) · `OAI.Optimization.LinearProgramming.RAM.step`

## *register vector*

*Setting C.* Let offset and n be natural numbers. Let i ∈ {0, …, n − 1}.

By definition, *register vector*(s, offset, n, i) = *data register*(s, offset + i).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L117) · `OAI.Optimization.LinearProgramming.readVector`

## *add instruction*

Let dst, left and right be natural numbers.

Then *add instruction*(dst, left, right) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L15) · `OAI.Optimization.LinearProgramming.RAM.Instr.add` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index constant instruction*

Let dst and n be natural numbers.

Then *index constant instruction*(dst, n) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L21) · `OAI.Optimization.LinearProgramming.RAM.Instr.addrConst` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index copy instruction*

Let dst and src be natural numbers.

Then *index copy instruction*(dst, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L22) · `OAI.Optimization.LinearProgramming.RAM.Instr.addrCopy` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index load instruction*

Let dst and addr be natural numbers.

Then *index load instruction*(dst, addr) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L25) · `OAI.Optimization.LinearProgramming.RAM.Instr.addrLoad` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index store instruction*

Let addr and src be natural numbers.

Then *index store instruction*(addr, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L26) · `OAI.Optimization.LinearProgramming.RAM.Instr.addrStore` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index branch instruction*

Let left, right, yes and no be natural numbers.

Then *index branch instruction*(left, right, yes, no) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L28) · `OAI.Optimization.LinearProgramming.RAM.Instr.branchAddrLT` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *branch instruction*

Let left, right, yes and no be natural numbers.

Then *branch instruction*(left, right, yes, no) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L27) · `OAI.Optimization.LinearProgramming.RAM.Instr.branchLT` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *constant instruction*

Let dst ∈ ℕ. Let q ∈ ℚ.

Then *constant instruction*(dst, q) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L13) · `OAI.Optimization.LinearProgramming.RAM.Instr.const` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *copy instruction*

Let dst and src be natural numbers.

Then *copy instruction*(dst, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L14) · `OAI.Optimization.LinearProgramming.RAM.Instr.copy` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index decrement instruction*

Let dst and src be natural numbers.

Then *index decrement instruction*(dst, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L24) · `OAI.Optimization.LinearProgramming.RAM.Instr.decr` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *divide instruction*

Let dst, left and right be natural numbers.

Then *divide instruction*(dst, left, right) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L18) · `OAI.Optimization.LinearProgramming.RAM.Instr.div` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *halt instruction*

Let tag ∈ ℕ.

Then *halt instruction*(tag) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L30) · `OAI.Optimization.LinearProgramming.RAM.Instr.halt` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *index increment instruction*

Let dst and src be natural numbers.

Then *index increment instruction*(dst, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L23) · `OAI.Optimization.LinearProgramming.RAM.Instr.incr` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *jump instruction*

Let target ∈ ℕ.

Then *jump instruction*(target) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L29) · `OAI.Optimization.LinearProgramming.RAM.Instr.jump` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *load instruction*

Let dst and addr be natural numbers.

Then *load instruction*(dst, addr) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L19) · `OAI.Optimization.LinearProgramming.RAM.Instr.load` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *multiply instruction*

Let dst, left and right be natural numbers.

Then *multiply instruction*(dst, left, right) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L17) · `OAI.Optimization.LinearProgramming.RAM.Instr.mul` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *store instruction*

Let addr and src be natural numbers.

Then *store instruction*(addr, src) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L20) · `OAI.Optimization.LinearProgramming.RAM.Instr.store` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *subtract instruction*

Let dst, left and right be natural numbers.

Then *subtract instruction*(dst, left, right) is an *instruction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L16) · `OAI.Optimization.LinearProgramming.RAM.Instr.sub` · constructor of `OAI.Optimization.LinearProgramming.RAM.Instr`

## *execution result*

*Setting B.* Let s be an element of *machine state*(K). Let O = *output*(s). Let I = *index register*(s). Let D = *data register*(s).

All of the following hold:
- Let d ∈ ℕ. Let q ∈ ℚ. Then *execution result*(*constant instruction*(d, q), s) = *some*(*data register update*(s, d, *image in the field*(q))).
- For all natural numbers d and a, *execution result*(*copy instruction*(d, a), s) = *some*(*data register update*(s, d, D(a))).
- For all natural numbers d, a and b, *execution result*(*add instruction*(d, a, b), s) = *some*(*data register update*(s, d, D(a) + D(b))).
- For all natural numbers d, a and b, *execution result*(*subtract instruction*(d, a, b), s) = *some*(*data register update*(s, d, D(a) − D(b))).
- For all natural numbers d, a and b, *execution result*(*multiply instruction*(d, a, b), s) = *some*(*data register update*(s, d, D(a) · D(b))).
- For all natural numbers d, a and b, *execution result*(*divide instruction*(d, a, b), s) = (*none* if D(b) = 0, and *some*(*data register update*(s, d, D(a) / D(b))) otherwise).
- For all natural numbers d and a, *execution result*(*load instruction*(d, a), s) = *some*(*data register update*(s, d, D(I(a)))).
- For all natural numbers a and d, *execution result*(*store instruction*(a, d), s) = *some*(*data register update*(s, I(a), D(d))).
- For all natural numbers d and n, *execution result*(*index constant instruction*(d, n), s) = *some*(*index register update*(s, d, n)).
- For all natural numbers d and a, *execution result*(*index copy instruction*(d, a), s) = *some*(*index register update*(s, d, I(a))).
- For all natural numbers d and a, *execution result*(*index increment instruction*(d, a), s) = *some*(*index register update*(s, d, I(a) + 1)).
- For all natural numbers d and a, *execution result*(*index decrement instruction*(d, a), s) = *some*(*index register update*(s, d, (I(a) − 1)₊)).
- For all natural numbers d and a, *execution result*(*index load instruction*(d, a), s) = *some*(*index register update*(s, d, I(I(a)))).
- For all natural numbers a and d, *execution result*(*index store instruction*(a, d), s) = *some*(*index register update*(s, I(a), I(d))).
- For all natural numbers a, b, yes and no, *execution result*(*branch instruction*(a, b, yes, no), s) = *some*((the *machine state* whose *program counter* is (yes if D(a) < D(b), and no otherwise), whose *data register* is D, whose *index register* is I and whose *output* is O)).
- For all natural numbers a, b, yes and no, *execution result*(*index branch instruction*(a, b, yes, no), s) = *some*((the *machine state* whose *program counter* is (yes if I(a) < I(b), and no otherwise), whose *data register* is D, whose *index register* is I and whose *output* is O)).
- *execution result*(*jump instruction*(target), s) = *some*((the *machine state* whose *program counter* is target, whose *data register* is D, whose *index register* is I and whose *output* is O)) for every target ∈ ℕ.
- *execution result*(*halt instruction*(tag), s) = *some*((the *machine state* whose *program counter* is *program counter*(s), whose *data register* is D, whose *index register* is I and whose *output* is *some*(tag))) for every tag ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L52) · `OAI.Optimization.LinearProgramming.RAM.execInstr`

## *data register update*

*Setting C.* Let dst ∈ ℕ. Let x be an element of K.

By definition, *data register update*(s, dst, x) = (the *machine state* whose *program counter* is *program counter*(s) + 1, whose *data register* is (*data register*(s) with dst sent to x), whose *index register* is *index register*(s) and whose *output* is *output*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L46) · `OAI.Optimization.LinearProgramming.RAM.State.putData`

## *index register update*

*Setting C.* Let dst and x be natural numbers.

By definition, *index register update*(s, dst, x) = (the *machine state* whose *program counter* is *program counter*(s) + 1, whose *data register* is *data register*(s), whose *index register* is (*index register*(s) with dst sent to x) and whose *output* is *output*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LinearProgramming.lean#L49) · `OAI.Optimization.LinearProgramming.RAM.State.putIndex`

## Labels without a checked definition

- *match 1* `OAI.Optimization.LinearProgramming.RAM.step.match_1`: OAI.Optimization.LinearProgramming.RAM.step.match_1 uses the internal constant OAI.Optimization.LinearProgramming.RAM.step._sparseCasesOn_1

## Labels

| Label | Lean constant |
|---|---|
| *RAM program* | `OAI.Optimization.LinearProgramming.RAM.Program` |
| *a strictly ordered ring* | `IsStrictOrderedRing` |
| *absolute value* | `Int.natAbs` |
| *add instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.add` |
| *branch instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.branchLT` |
| *cast succ* | `Fin.castSucc` |
| *concatenation* | `List.flatten` |
| *constant instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.const` |
| *copy instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.copy` |
| *correct feasibility answer* | `OAI.Optimization.LinearProgramming.FeasibilityOutput` |
| *correct maximization answer* | `OAI.Optimization.LinearProgramming.OptimizationOutput` |
| *data register* | `OAI.Optimization.LinearProgramming.RAM.State.data` |
| *data register update* | `OAI.Optimization.LinearProgramming.RAM.State.putData` |
| *denominator* | `Rat.den` |
| *divide instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.div` |
| *dot product* | `dotProduct` |
| *execution result* | `OAI.Optimization.LinearProgramming.RAM.execInstr` |
| *feasible* | `OAI.Optimization.LinearProgramming.Feasible` |
| *field* | `Field` |
| *halt instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.halt` |
| *image in the field* | `Rat.cast` |
| *index branch instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.branchAddrLT` |
| *index constant instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.addrConst` |
| *index copy instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.addrCopy` |
| *index decrement instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.decr` |
| *index increment instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.incr` |
| *index load instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.addrLoad` |
| *index register* | `OAI.Optimization.LinearProgramming.RAM.State.index` |
| *index register update* | `OAI.Optimization.LinearProgramming.RAM.State.putIndex` |
| *index store instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.addrStore` |
| *initial state* | `OAI.Optimization.LinearProgramming.RAM.start` |
| *input encoding* | `OAI.Optimization.LinearProgramming.lpInput` |
| *instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr` |
| *integer binary logarithm* | `Nat.log2` |
| *jump instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.jump` |
| *last index* | `Fin.last` |
| *linear order* | `LinearOrder` |
| *list of values* | `List.ofFn` |
| *load instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.load` |
| *machine state* | `OAI.Optimization.LinearProgramming.RAM.State` |
| *match 1* | `OAI.Optimization.LinearProgramming.RAM.step.match_1` |
| *matrix* | `Matrix` |
| *matrix-vector product* | `Matrix.mulVec` |
| *mk* | `OAI.Optimization.LinearProgramming.RAM.State.mk` |
| *multiply instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.mul` |
| *none* | `Option.none` |
| *numerator* | `Rat.num` |
| *optional entry* | `GetElem?.getElem?` |
| *output* | `OAI.Optimization.LinearProgramming.RAM.State.output` |
| *polynomial bound* | `OAI.Optimization.LinearProgramming.RAM.polyBound` |
| *program counter* | `OAI.Optimization.LinearProgramming.RAM.State.pc` |
| *rank* | `Matrix.rank` |
| *rational bit length* | `OAI.Optimization.LinearProgramming.RAM.ratBits` |
| *register bit bound* | `OAI.Optimization.LinearProgramming.RAM.scalarBound` |
| *register vector* | `OAI.Optimization.LinearProgramming.readVector` |
| *some* | `Option.some` |
| *sparse Farkas certificate* | `OAI.Optimization.LinearProgramming.Certificate` |
| *step* | `OAI.Optimization.LinearProgramming.RAM.step` |
| *store instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.store` |
| *strongly polynomial feasibility* | `OAI.Optimization.LinearProgramming.StronglyPolynomialFeasibility` |
| *strongly polynomial optimization* | `OAI.Optimization.LinearProgramming.StronglyPolynomialOptimization` |
| *subtract instruction* | `OAI.Optimization.LinearProgramming.RAM.Instr.sub` |
| *successor* | `Fin.succ` |
| *sum of entries* | `List.sum` |
| *total bit length* | `OAI.Optimization.LinearProgramming.RAM.totalBits` |
| *trace* | `OAI.Optimization.LinearProgramming.RAM.Trace` |
| *transpose* | `Matrix.transpose` |
| *type with zero* | `Zero` |
