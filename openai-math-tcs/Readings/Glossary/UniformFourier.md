# Glossary · Exact Fourier transforms, batched circuits, and uniform algorithms (result 130)

Definitions of the labels in [the UniformFourier readings](../UniformFourier.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let allow be a Boolean. Let s and t be *type codes*.

### Setting B

Let allow be a Boolean. Let r be a *call signature*. Let s and t be *type codes*.

### Setting C

Let allow be a Boolean. Let r be a *call signature*. Let s, t and u be *type codes*. Let f be an element of *code*(allow, r, s, t).

### Setting D

Let allow be a Boolean. Let t be a *color*.

## *uniform power-saving convolution*

By definition, *uniform power-saving convolution* holds if and only if the following holds.

There are an element order of *program*(*Boolean false*, *word type*, *word type*), an element solve of *program*(*Boolean true*, *convolution input type*, *convolution output type*) and a sequence W of natural numbers with the following property. order and solve form a *convolution algorithm* within time W and W is *within the three time bounds*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L323) · `OAI.PowerSaving.ConvGoal`

## *uniform power-saving DFT*

By definition, *uniform power-saving DFT* holds if and only if the following holds.

There are an element order of *program*(*Boolean false*, *word type*, *word type*), an element solve of *program*(*Boolean false*, *DFT input type*, *DFT output type*) and a sequence W of natural numbers with the following property. order and solve form a *DFT algorithm* within time W and W is *within the three time bounds*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L321) · `OAI.PowerSaving.DFTGoal`

## *convolution algorithm*

Let order be an element of *program*(*Boolean false*, *word type*, *word type*). Let solve be an element of *program*(*Boolean true*, *convolution input type*, *convolution output type*). Let W be a sequence of natural numbers.

By definition, order and solve form a *convolution algorithm* within time W if and only if the following holds.

There is C ∈ ℕ, depending only on order, solve and W, with the following property.

Let n ∈ ℕ.

Suppose that 0 < n.

Let cap = (n + 2)<sup>C</sup>. Let d = *program run*(order, n). Let V = *result value*(d).

All of the following hold:
- W(n) + 10 · (n + 2) ≤ cap.
- *peak*(d) ≤ cap.
- d is *valid*.
- 0 < V.
- V < 1024 · (2 · n − 1)₊<sup>3</sup>.
- V ≤ cap.
- Let x and y be elements of *complex vector*(n). Let result = *program run*(solve, (n, *DFT root of unity*(V), (the *tape* whose *tape length* is n and whose *tape entries* are x), (the *tape* whose *tape length* is n and whose *tape entries* are y))). Then result is *valid*, *peak*(result) ≤ cap, *work*(d) + 1 + *work*(result) ≤ W(n) and *result value*(result) = (the *tape* whose *tape length* is (2 · n − 1)₊ and whose *tape entries* are *linear convolution*(n, x, y)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L305) · `OAI.PowerSaving.ConvProgram`

## *DFT algorithm*

Let order be an element of *program*(*Boolean false*, *word type*, *word type*). Let solve be an element of *program*(*Boolean false*, *DFT input type*, *DFT output type*). Let W be a sequence of natural numbers.

By definition, order and solve form a *DFT algorithm* within time W if and only if the following holds.

There is C ∈ ℕ, depending only on order, solve and W, with the following property.

Let n ∈ ℕ.

Suppose that 0 < n.

Let cap = (n + 2)<sup>C</sup>. Let d = *program run*(order, n). Let V = *result value*(d).

All of the following hold:
- W(n) + 10 · (n + 2) ≤ cap.
- *peak*(d) ≤ cap.
- d is *valid*.
- 0 < V.
- V < 1024 · n<sup>3</sup>.
- V ≤ cap.
- Let x be an element of *complex vector*(n). Let result = *program run*(solve, (n, *DFT root of unity*(V), (the *tape* whose *tape length* is n and whose *tape entries* are x))). Then result is *valid*, *peak*(result) ≤ cap, *work*(d) + 1 + *work*(result) ≤ W(n) and *result value*(result) = (the *tape* whose *tape length* is n and whose *tape entries* are *discrete Fourier transform*(n, x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L293) · `OAI.PowerSaving.DFTProgram`

## *program*

*Setting A.*

By definition, elements of *program*(allow, s, t) are elements of *code*(allow, *none*, s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L251) · `OAI.PowerSaving.RAM.Prog`

## *word type*

*word type* is a *type code*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L97) · `OAI.PowerSaving.RAM.Ty.w` · constructor of `OAI.PowerSaving.RAM.Ty`

## *within the three time bounds*

Let W be a sequence of natural numbers.

By definition, W is *within the three time bounds* if and only if the following holds.

Let W' = (n ∈ ℕ ↦ (W(n) : ℝ)).

Then W' is *big-O of* (*theta time bound*) along the *filter at infinity*, W' is *big-O of* (*decimal time bound*) along the *filter at infinity* and W' is *little-o of* (*n-log-n function*) along the *filter at infinity*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L317) · `OAI.PowerSaving.TimeBounds`

## *convolution input type*

By definition, *convolution input type* = *pair type*(*word type*, *pair type*(*scalar type*, *pair type*(*array type*(*complex type*(*left color*)), *array type*(*complex type*(*right color*))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L290) · `OAI.PowerSaving.convInKind`

## *convolution output type*

By definition, *convolution output type* = *array type*(*complex type*(*product color*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L291) · `OAI.PowerSaving.convOutKind`

## *DFT input type*

By definition, *DFT input type* = *pair type*(*word type*, *pair type*(*scalar type*, *array type*(*complex type*(*left color*)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L288) · `OAI.PowerSaving.dftInKind`

## *DFT output type*

By definition, *DFT output type* = *array type*(*complex type*(*left color*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L289) · `OAI.PowerSaving.dftOutKind`

## *peak*

*peak* is a field of *costed result*: the entry of *costed result* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L124) · `OAI.PowerSaving.RAM.Bill.peak` · field of `OAI.PowerSaving.RAM.Bill`

## *result value*

*result value* is a field of *costed result*: the entry of *costed result* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L122) · `OAI.PowerSaving.RAM.Bill.val` · field of `OAI.PowerSaving.RAM.Bill`

## *valid*

*valid* is a field of *costed result*: the entry of *costed result* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L125) · `OAI.PowerSaving.RAM.Bill.valid` · field of `OAI.PowerSaving.RAM.Bill`

## *work*

*work* is a field of *costed result*: the entry of *costed result* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L123) · `OAI.PowerSaving.RAM.Bill.work` · field of `OAI.PowerSaving.RAM.Bill`

## *code*

Let allow be a Boolean.

All of the following hold:
- Let r be a *call signature*. Let s and t be *type codes*. Let op be an element of *atomic instruction*(allow, s, t). Then *atomic code*(r, op) is an element of *code*(allow, r, s, t).
- Let r be a *call signature*. Let s, t and u be *type codes*. Let f be an element of *code*(allow, r, s, t). Let g be an element of *code*(allow, r, t, u). Then *sequential composition*(f, g) is an element of *code*(allow, r, s, u).
- Let r be a *call signature*. Let s, t and u be *type codes*. Let f be an element of *code*(allow, r, s, t). Let g be an element of *code*(allow, r, s, u). Then *pairing*(f, g) is an element of *code*(allow, r, s, *pair type*(t, u)).
- Let r be a *call signature*. Let s and t be *type codes*. Let q be an element of *code*(allow, r, s, *word type*). Let f and g be elements of *code*(allow, r, s, t). Then *zero test*(q, f, g) is an element of *code*(allow, r, s, t).
- Let r be a *call signature*. Let s and t be *type codes*. Let n be an element of *code*(allow, r, s, *word type*). Let init be an element of *code*(allow, r, s, t). Let body be an element of *code*(allow, r, *pair type*(s, *pair type*(*word type*, t)), t). Then *loop*(n, init, body) is an element of *code*(allow, r, s, t).
- Let r be a *call signature*. Let s and t be *type codes*. Let n be an element of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), t). Then *tabulation*(n, body) is an element of *code*(allow, r, s, *array type*(t)).
- Let r be a *call signature*. Let s and t be *type codes*. Let n and count be elements of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), *pair type*(*word type*, t)). Then *scattering*(n, count, body) is an element of *code*(allow, r, s, *array type*(t)).
- Let r be a *call signature*. Let s and t be *type codes*. Let f be an element of *code*(allow, *none*, s, t). Then *closed import*(r, f) is an element of *code*(allow, r, s, t).
- For all *type codes* s and t, *recursive call*(allow, s, t) is an element of *code*(allow, *some*((s, t)), s, t).
- Let r be a *call signature*. Let s and t be *type codes*. Let base be an element of *code*(allow, *none*, s, t). Let body be an element of *code*(allow, *some*((s, t)), s, t). Then *depth recursion*(r, base, body) is an element of *code*(allow, r, *pair type*(*word type*, s), t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L203) · `OAI.PowerSaving.RAM.Code`

## *product color*

*product color* is a *color*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L94) · `OAI.PowerSaving.RAM.Paint.both` · constructor of `OAI.PowerSaving.RAM.Paint`

## *left color*

*left color* is a *color*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L92) · `OAI.PowerSaving.RAM.Paint.left` · constructor of `OAI.PowerSaving.RAM.Paint`

## *right color*

*right color* is a *color*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L93) · `OAI.PowerSaving.RAM.Paint.right` · constructor of `OAI.PowerSaving.RAM.Paint`

## *type code*

All of the following hold:
- *word type* is a *type code*.
- *complex type*(p) is a *type code* for every *color* p.
- For all *type codes* t and t_1, *pair type*(t, t_1) is a *type code*.
- *array type*(t) is a *type code* for every *type code* t.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L96) · `OAI.PowerSaving.RAM.Ty`

## *array type*

Let t be a *type code*.

Then *array type*(t) is a *type code*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L100) · `OAI.PowerSaving.RAM.Ty.a` · constructor of `OAI.PowerSaving.RAM.Ty`

## *complex type*

Let p be a *color*.

Then *complex type*(p) is a *type code*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L98) · `OAI.PowerSaving.RAM.Ty.c` · constructor of `OAI.PowerSaving.RAM.Ty`

## *pair type*

Let t and t_1 be *type codes*.

Then *pair type*(t, t_1) is a *type code*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L99) · `OAI.PowerSaving.RAM.Ty.p` · constructor of `OAI.PowerSaving.RAM.Ty`

## *program run*

*Setting A.* Let f be an element of *program*(allow, s, t). Let x be an element of *value set*(s).

By definition, *program run*(f, x) = *run with handler*(f, (), x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L253) · `OAI.PowerSaving.RAM.run`

## *scalar type*

By definition, *scalar type* = *complex type*(*scalar color*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L104) · `OAI.PowerSaving.RAM.sc`

## *tape*

Let α be a type. Let len ∈ ℕ. Let pos be a function from {0, …, len − 1} to α.

Together, these make the element of *tape*(α) whose *tape length* is len and whose *tape entries* are pos.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L50) · `OAI.PowerSaving.Tape`

## *tape length*

*tape length* is a field of *tape*: the entry of *tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L52) · `OAI.PowerSaving.Tape.len` · field of `OAI.PowerSaving.Tape`

## *tape entries*

*tape entries* is a field of *tape*: the entry of *tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L53) · `OAI.PowerSaving.Tape.pos` · field of `OAI.PowerSaving.Tape`

## *complex vector*

Let n ∈ ℕ.

By definition, elements of *complex vector*(n) are functions from {0, …, n − 1} to ℂ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L280) · `OAI.PowerSaving.Vec`

## *linear convolution*

Let n ∈ ℕ. Let x and y be elements of *complex vector*(n). Let k ∈ {0, …, (2 · n − 1)₊ − 1}.

By definition, *linear convolution*(n, x, y, k) = (the sum of (the sum of (x(r) · y(s) if (r : ℕ) + (s : ℕ) = (k : ℕ), and 0 otherwise) over all s ∈ {0, …, n − 1}) over all r ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L285) · `OAI.PowerSaving.conv`

## *decimal time bound*

Let n ∈ ℕ.

By definition, *decimal time bound*(n) = n · *natural logarithm*(n)<sup>*decimal exponent*</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L274) · `OAI.PowerSaving.decimalTime`

## *discrete Fourier transform*

Let n ∈ ℕ. Let x be an element of *complex vector*(n). Let j ∈ {0, …, n − 1}.

By definition, *discrete Fourier transform*(n, x, j) = (the sum of (*DFT root of unity*(n)<sup>(j : ℕ) · (k : ℕ)</sup> · x(k)) over all k ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L282) · `OAI.PowerSaving.dft`

## *n-log-n function*

Let n ∈ ℕ.

By definition, *n-log-n function*(n) = n · *natural logarithm*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L276) · `OAI.PowerSaving.nlogn`

## *theta time bound*

Let n ∈ ℕ.

By definition, *theta time bound*(n) = n · *natural logarithm*(n)<sup>*theta exponent*</sup> · *natural logarithm*(*natural logarithm*(n))<sup>4 − *theta exponent*</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L271) · `OAI.PowerSaving.paperTime`

## *DFT root of unity*

By definition, *DFT root of unity* = *principal root of unity*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L278) · `OAI.PowerSaving.root`

## *principal root of unity*

Let n ∈ ℕ.

By definition, *principal root of unity*(n) = *exp*(2 · *π* · *imaginary unit* / n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L6) · `OAI.ExactFourier.zeta`

## *atomic instruction*

Let allow be a Boolean.

All of the following hold:
- Let a be a *type code*. Let n ∈ ℕ. Then *literal*(allow, a, n) is an element of *atomic instruction*(allow, a, *word type*).
- *word arithmetic*(allow, f) is an element of *atomic instruction*(allow, *pair type*(*word type*, *word type*), *word type*) for every *word operation* f.
- Let t be a *color*. Let a be a *type code*. Then *colored zero*(allow, t, a) is an element of *atomic instruction*(allow, a, *complex type*(t)).
- *scalar one*(allow, a) is an element of *atomic instruction*(allow, a, *scalar type*) for every *type code* a.
- *complex addition*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*complex type*(t), *complex type*(t)), *complex type*(t)) for every *color* t.
- *complex subtraction*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*complex type*(t), *complex type*(t)), *complex type*(t)) for every *color* t.
- *scalar multiplication*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*scalar type*, *complex type*(t)), *complex type*(t)) for every *color* t.
- *scalar inversion*(allow) is an element of *atomic instruction*(allow, *scalar type*, *scalar type*).
- Suppose that allow = *Boolean true*. Then *cross multiplication*(allow) is an element of *atomic instruction*(allow, *pair type*(*complex type*(*left color*), *complex type*(*right color*)), *complex type*(*product color*)).
- *identity instruction*(allow, a) is an element of *atomic instruction*(allow, a, a) for every *type code* a.
- For all *type codes* a and b, *first-component instruction*(allow, a, b) is an element of *atomic instruction*(allow, *pair type*(a, b), a).
- For all *type codes* a and b, *second-component instruction*(allow, a, b) is an element of *atomic instruction*(allow, *pair type*(a, b), b).
- *array length*(allow, s) is an element of *atomic instruction*(allow, *array type*(s), *word type*) for every *type code* s.
- *array lookup*(allow, s) is an element of *atomic instruction*(allow, *pair type*(*array type*(s), *word type*), s) for every *type code* s.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L160) · `OAI.PowerSaving.RAM.Atom`

## *costed result*

Let α be a type. Let val be an element of α. Let work and peak be natural numbers. Let valid be a proposition.

Together, these make the element of *costed result*(α) whose *result value* is val, whose *work* is work, whose *peak* is peak and whose *valid* is valid.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L118) · `OAI.PowerSaving.RAM.Bill`

## *atomic code*

*Setting B.* Let op be an element of *atomic instruction*(allow, s, t).

Then *atomic code*(r, op) is an element of *code*(allow, r, s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L207) · `OAI.PowerSaving.RAM.Code.atom` · constructor of `OAI.PowerSaving.RAM.Code`

## *recursive call*

*Setting A.*

Then *recursive call*(allow, s, t) is an element of *code*(allow, *some*((s, t)), s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L218) · `OAI.PowerSaving.RAM.Code.call` · constructor of `OAI.PowerSaving.RAM.Code`

## *sequential composition*

*Setting C.* Let g be an element of *code*(allow, r, t, u).

Then *sequential composition*(f, g) is an element of *code*(allow, r, s, u).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L208) · `OAI.PowerSaving.RAM.Code.comp` · constructor of `OAI.PowerSaving.RAM.Code`

## *depth recursion*

*Setting B.* Let base be an element of *code*(allow, *none*, s, t). Let body be an element of *code*(allow, *some*((s, t)), s, t).

Then *depth recursion*(r, base, body) is an element of *code*(allow, r, *pair type*(*word type*, s), t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L219) · `OAI.PowerSaving.RAM.Code.descend` · constructor of `OAI.PowerSaving.RAM.Code`

## *pairing*

*Setting C.* Let g be an element of *code*(allow, r, s, u).

Then *pairing*(f, g) is an element of *code*(allow, r, s, *pair type*(t, u)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L209) · `OAI.PowerSaving.RAM.Code.fork` · constructor of `OAI.PowerSaving.RAM.Code`

## *zero test*

*Setting B.* Let q be an element of *code*(allow, r, s, *word type*). Let f and g be elements of *code*(allow, r, s, t).

Then *zero test*(q, f, g) is an element of *code*(allow, r, s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L210) · `OAI.PowerSaving.RAM.Code.ifz` · constructor of `OAI.PowerSaving.RAM.Code`

## *closed import*

*Setting B.* Let f be an element of *code*(allow, *none*, s, t).

Then *closed import*(r, f) is an element of *code*(allow, r, s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L217) · `OAI.PowerSaving.RAM.Code.importClosed` · constructor of `OAI.PowerSaving.RAM.Code`

## *loop*

*Setting B.* Let n be an element of *code*(allow, r, s, *word type*). Let init be an element of *code*(allow, r, s, t). Let body be an element of *code*(allow, r, *pair type*(s, *pair type*(*word type*, t)), t).

Then *loop*(n, init, body) is an element of *code*(allow, r, s, t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L211) · `OAI.PowerSaving.RAM.Code.loop` · constructor of `OAI.PowerSaving.RAM.Code`

## *run with handler*

Let allow be a Boolean.

All of the following hold:
- Let r be a *call signature*. Let s and t be *type codes*. Let m be an element of *handler*(r). Let t_1 be an element of *value set*(s). Let op be an element of *atomic instruction*(allow, s, t). Then *run with handler*(*atomic code*(r, op), m, t_1) = *instruction run*(op, t_1).
- Let r be a *call signature*. Let s and t be *type codes*. Let m be an element of *handler*(r). Let t_1 be an element of *value set*(s). Let t_3 be a *type code*. Let f be an element of *code*(allow, r, s, t_3). Let g be an element of *code*(allow, r, t_3, t). Then *run with handler*(*sequential composition*(f, g), m, t_1) = *charge*(*followed by*(*run with handler*(f, m, t_1), *run with handler*(g, m)), 1, 0).
- Let r be a *call signature*. Let s be a *type code*. Let m be an element of *handler*(r). Let t be an element of *value set*(s). Let t_2 and u be *type codes*. Let f be an element of *code*(allow, r, s, t_2). Let g be an element of *code*(allow, r, s, u). Then *run with handler*(*pairing*(f, g), m, t) = *followed by*(*run with handler*(f, m, t), (y ↦ *followed by*(*run with handler*(g, m, t), (z ↦ *unit-cost result*((y, z)))))).
- Let r be a *call signature*. Let s and t be *type codes*. Let m be an element of *handler*(r). Let t_1 be an element of *value set*(s). Let q be an element of *code*(allow, r, s, *word type*). Let f and g be elements of *code*(allow, r, s, t). Then *run with handler*(*zero test*(q, f, g), m, t_1) = *charge*(*followed by*(*run with handler*(q, m, t_1), (y ↦ (*run with handler*(f, m, t_1) if y = 0, and *run with handler*(g, m, t_1) otherwise))), 1, 0).
- Let r be a *call signature*. Let s and t be *type codes*. Let m be an element of *handler*(r). Let t_1 be an element of *value set*(s). Let n be an element of *code*(allow, r, s, *word type*). Let init be an element of *code*(allow, r, s, t). Let body be an element of *code*(allow, r, *pair type*(s, *pair type*(*word type*, t)), t). Then *run with handler*(*loop*(n, init, body), m, t_1) = *charge*(*followed by*(*run with handler*(n, m, t_1), (l ↦ *followed by*(*run with handler*(init, m, t_1), (y ↦ *costed iteration*(y, (i ↦ (z ↦ *run with handler*(body, m, (t_1, i, z)))), l))))), 1, 0).
- Let r be a *call signature*. Let s be a *type code*. Let m be an element of *handler*(r). Let t be an element of *value set*(s). Let t_2 be a *type code*. Let n be an element of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), t_2). Then *run with handler*(*tabulation*(n, body), m, t) = *charge*(*followed by*(*run with handler*(n, m, t), (l ↦ *costed tabulation*(l, *blank value*(t_2), (i ↦ *run with handler*(body, m, (t, i)))))), 1, 0).
- Let r be a *call signature*. Let s be a *type code*. Let m be an element of *handler*(r). Let t be an element of *value set*(s). Let t_2 be a *type code*. Let n and count be elements of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), *pair type*(*word type*, t_2)). Then *run with handler*(*scattering*(n, count, body), m, t) = *charge*(*followed by*(*run with handler*(n, m, t), (l ↦ *followed by*(*run with handler*(count, m, t), (k ↦ *costed scattering*(l, k, *blank value*(t_2), (i ↦ *run with handler*(body, m, (t, i)))))))), 1, 0).
- Let r be a *call signature*. Let s and t be *type codes*. Let m be an element of *handler*(r). Let t_1 be an element of *value set*(s). Let f be an element of *code*(allow, *none*, s, t). Then *run with handler*(*closed import*(r, f), m, t_1) = *charge*(*run with handler*(f, (), t_1), 1, 0).
- Let s and t be *type codes*. Let t_1 be an element of *value set*(s). Let h be an element of *handler*(*some*((s, t))). Then *run with handler*(*recursive call*(allow, s, t), h, t_1) = *charge*(h(t_1), 1, 0).
- Let r be a *call signature*. Let t be a *type code*. Let m be an element of *handler*(r). Let a be a *type code*. Let k be an element of *value set*(*word type*). Let x_4 be an element of *value set*(a). Let base be an element of *code*(allow, *none*, a, t). Let step be an element of *code*(allow, *some*((a, t)), a, t). Then *run with handler*(*depth recursion*(r, base, step), m, (k, x_4)) = *charge*(*depth recursion run*(*run with handler*(base, ()), *run with handler*(step), k, x_4), 1, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L231) · `OAI.PowerSaving.RAM.Code.run`

## *scattering*

*Setting B.* Let n and count be elements of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), *pair type*(*word type*, t)).

Then *scattering*(n, count, body) is an element of *code*(allow, r, s, *array type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L215) · `OAI.PowerSaving.RAM.Code.sow` · constructor of `OAI.PowerSaving.RAM.Code`

## *tabulation*

*Setting B.* Let n be an element of *code*(allow, r, s, *word type*). Let body be an element of *code*(allow, r, *pair type*(s, *word type*), t).

Then *tabulation*(n, body) is an element of *code*(allow, r, s, *array type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L213) · `OAI.PowerSaving.RAM.Code.tab` · constructor of `OAI.PowerSaving.RAM.Code`

## *color*

All of the following hold:
- x ∈ [*scalar color*, *left color*, *right color*, *product color*] for every *color* x.
- *scalar color* ≠ *left color*.
- *scalar color* ≠ *right color*.
- *scalar color* ≠ *product color*.
- *left color* ≠ *right color*.
- *left color* ≠ *product color*.
- *right color* ≠ *product color*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L90) · `OAI.PowerSaving.RAM.Paint`

## *scalar color*

*scalar color* is a *color*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L91) · `OAI.PowerSaving.RAM.Paint.scalar` · constructor of `OAI.PowerSaving.RAM.Paint`

## *call signature*

By definition, *call signatures* are optional elements of (*type code* × *type code*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L201) · `OAI.PowerSaving.RAM.Port`

## *value set*

All of the following hold:
- *value set*(*word type*) = (the type ℕ).
- *value set*(*complex type*(a)) = (the type ℂ) for every *color* a.
- For all *type codes* s and b, *value set*(*pair type*(s, b)) = (the type (*value set*(s) × *value set*(b))).
- *value set*(*array type*(b)) = *tape*(*value set*(b)) for every *type code* b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L106) · `OAI.PowerSaving.RAM.Ty.T`

## *tape mk*

*tape mk* is the constructor of *tape*: the entry of *tape* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L51) · `OAI.PowerSaving.Tape.mk` · constructor of `OAI.PowerSaving.Tape`

## *decimal exponent*

By definition, *decimal exponent* = 1 − 1 / 10<sup>13</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L269) · `OAI.PowerSaving.decimalExponent`

## *theta exponent*

By definition, *theta exponent* = *natural logarithm*(*multiplier constant*) / *natural logarithm*(*constant M*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L268) · `OAI.PowerSaving.theta`

## *complex addition*

*Setting D.*

Then *complex addition*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*complex type*(t), *complex type*(t)), *complex type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L165) · `OAI.PowerSaving.RAM.Atom.add` · constructor of `OAI.PowerSaving.RAM.Atom`

## *scalar one*

Let allow be a Boolean. Let a be a *type code*.

Then *scalar one*(allow, a) is an element of *atomic instruction*(allow, a, *scalar type*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L164) · `OAI.PowerSaving.RAM.Atom.cone` · constructor of `OAI.PowerSaving.RAM.Atom`

## *cross multiplication*

Let allow be a Boolean.

Suppose that allow = *Boolean true*.

Then *cross multiplication*(allow) is an element of *atomic instruction*(allow, *pair type*(*complex type*(*left color*), *complex type*(*right color*)), *complex type*(*product color*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L169) · `OAI.PowerSaving.RAM.Atom.cross` · constructor of `OAI.PowerSaving.RAM.Atom`

## *colored zero*

*Setting D.* Let a be a *type code*.

Then *colored zero*(allow, t, a) is an element of *atomic instruction*(allow, a, *complex type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L163) · `OAI.PowerSaving.RAM.Atom.cz` · constructor of `OAI.PowerSaving.RAM.Atom`

## *first-component instruction*

Let allow be a Boolean. Let a and b be *type codes*.

Then *first-component instruction*(allow, a, b) is an element of *atomic instruction*(allow, *pair type*(a, b), a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L172) · `OAI.PowerSaving.RAM.Atom.fst` · constructor of `OAI.PowerSaving.RAM.Atom`

## *identity instruction*

Let allow be a Boolean. Let a be a *type code*.

Then *identity instruction*(allow, a) is an element of *atomic instruction*(allow, a, a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L171) · `OAI.PowerSaving.RAM.Atom.id` · constructor of `OAI.PowerSaving.RAM.Atom`

## *word arithmetic*

Let allow be a Boolean. Let f be a *word operation*.

Then *word arithmetic*(allow, f) is an element of *atomic instruction*(allow, *pair type*(*word type*, *word type*), *word type*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L162) · `OAI.PowerSaving.RAM.Atom.int` · constructor of `OAI.PowerSaving.RAM.Atom`

## *scalar inversion*

Let allow be a Boolean.

Then *scalar inversion*(allow) is an element of *atomic instruction*(allow, *scalar type*, *scalar type*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L168) · `OAI.PowerSaving.RAM.Atom.inv` · constructor of `OAI.PowerSaving.RAM.Atom`

## *array length*

Let allow be a Boolean. Let s be a *type code*.

Then *array length*(allow, s) is an element of *atomic instruction*(allow, *array type*(s), *word type*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L174) · `OAI.PowerSaving.RAM.Atom.len` · constructor of `OAI.PowerSaving.RAM.Atom`

## *literal*

Let allow be a Boolean. Let a be a *type code*. Let n ∈ ℕ.

Then *literal*(allow, a, n) is an element of *atomic instruction*(allow, a, *word type*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L161) · `OAI.PowerSaving.RAM.Atom.lit` · constructor of `OAI.PowerSaving.RAM.Atom`

## *array lookup*

Let allow be a Boolean. Let s be a *type code*.

Then *array lookup*(allow, s) is an element of *atomic instruction*(allow, *pair type*(*array type*(s), *word type*), s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L175) · `OAI.PowerSaving.RAM.Atom.look` · constructor of `OAI.PowerSaving.RAM.Atom`

## *instruction run*

Let allow be a Boolean.

All of the following hold:
- Let a be a *type code*. Let t be an element of *value set*(a). Let n ∈ ℕ. Then *instruction run*(*literal*(allow, a, n), t) = *word result*(n).
- Let f be a *word operation*. Let x_2 be an element of *value set*(*pair type*(*word type*, *word type*)). Then *instruction run*(*word arithmetic*(allow, f), x_2) = *word operation run*(f, x_2).
- Let a be a *type code*. Let t be an element of *value set*(a). Let t_1 be a *color*. Then *instruction run*(*colored zero*(allow, t_1, a), t) = *unit-cost result*(0).
- Let a be a *type code*. Let t be an element of *value set*(a). Then *instruction run*(*scalar one*(allow, a), t) = *unit-cost result*(1).
- Let t be a *color*. Let x_2 and y be elements of *value set*(*complex type*(t)). Then *instruction run*(*complex addition*(allow, t), (x_2, y)) = *unit-cost result*(x_2 + y).
- Let t be a *color*. Let x_2 and y be elements of *value set*(*complex type*(t)). Then *instruction run*(*complex subtraction*(allow, t), (x_2, y)) = *unit-cost result*(x_2 − y).
- Let t be a *color*. Let x_2 be an element of *value set*(*scalar type*). Let y be an element of *value set*(*complex type*(t)). Then *instruction run*(*scalar multiplication*(allow, t), (x_2, y)) = *unit-cost result*(x_2 · y).
- *instruction run*(*scalar inversion*(allow), x_2) = (the *costed result* whose *result value* is x_2⁻¹, whose *work* is 1, whose *peak* is 0 and whose *valid* is *different from*(x_2, 0)) for every element x_2 of *value set*(*scalar type*).
- Suppose that allow = *Boolean true*. Let x_2 be an element of *value set*(*complex type*(*left color*)). Let y be an element of *value set*(*complex type*(*right color*)). Then *instruction run*(*cross multiplication*(allow), (x_2, y)) = *unit-cost result*(x_2 · y).
- Let a be a *type code*. Let t be an element of *value set*(a). Then *instruction run*(*identity instruction*(allow, a), t) = *unit-cost result*(t).
- Let b and b_3 be *type codes*. Let x_2 be an element of *value set*(*pair type*(b, b_3)). Then *instruction run*(*first-component instruction*(allow, b, b_3), x_2) = *unit-cost result*((the first component of x_2)).
- Let b and a_2 be *type codes*. Let x_2 be an element of *value set*(*pair type*(a_2, b)). Then *instruction run*(*second-component instruction*(allow, a_2, b), x_2) = *unit-cost result*((the second component of x_2)).
- Let s be a *type code*. Let x_2 be an element of *value set*(*array type*(s)). Then *instruction run*(*array length*(allow, s), x_2) = *word result*(*tape length*(x_2)).
- Let b be a *type code*. Let i be an element of *value set*(*word type*). Let x_2 be an element of *value set*(*array type*(b)). Then *instruction run*(*array lookup*(allow, b), (x_2, i)) = *unit-cost result*(*entry or default*(x_2, i, *blank value*(b))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L185) · `OAI.PowerSaving.RAM.Atom.run`

## *scalar multiplication*

*Setting D.*

Then *scalar multiplication*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*scalar type*, *complex type*(t)), *complex type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L167) · `OAI.PowerSaving.RAM.Atom.scale` · constructor of `OAI.PowerSaving.RAM.Atom`

## *second-component instruction*

Let allow be a Boolean. Let a and b be *type codes*.

Then *second-component instruction*(allow, a, b) is an element of *atomic instruction*(allow, *pair type*(a, b), b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L173) · `OAI.PowerSaving.RAM.Atom.snd` · constructor of `OAI.PowerSaving.RAM.Atom`

## *complex subtraction*

*Setting D.*

Then *complex subtraction*(allow, t) is an element of *atomic instruction*(allow, *pair type*(*complex type*(t), *complex type*(t)), *complex type*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L166) · `OAI.PowerSaving.RAM.Atom.sub` · constructor of `OAI.PowerSaving.RAM.Atom`

## *bill mk*

*bill mk* is the constructor of *costed result*: the entry of *costed result* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L121) · `OAI.PowerSaving.RAM.Bill.mk` · constructor of `OAI.PowerSaving.RAM.Bill`

## *unit-cost result*

Let α be a type. Let x be an element of α.

By definition, *unit-cost result*(x) = (the *costed result* whose *result value* is x, whose *work* is 1, whose *peak* is 0 and whose *valid* is *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L138) · `OAI.PowerSaving.RAM.Bill.one`

## *charge*

Let α be a type. Let b be an element of *costed result*(α). Let n and m be natural numbers.

By definition, *charge*(b, n, m) = (the *costed result* whose *result value* is *result value*(b), whose *work* is *work*(b) + n, whose *peak* is max(*peak*(b), m) and whose *valid* is *valid*(b)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L129) · `OAI.PowerSaving.RAM.Bill.pay`

## *costed scattering*

Let α be a type. Let len and count be natural numbers. Let z be an element of α. Let f be a sequence of elements of *costed result*(the type (ℕ × α)).

By definition, *costed scattering*(len, count, z, f) = *charge*(*costed iteration*(*tabulated tape*(len, (the constant function z)), (i ↦ (v ↦ *followed by*(f(i), ((s₁, s₂) ↦ *unit-cost result*(*tape update*(v, s₁, s₂)))))), count), 1 + len, len).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L146) · `OAI.PowerSaving.RAM.Bill.sow`

## *costed iteration*

Let α be a type. Let init be an element of α. Let f be a sequence of functions from α to *costed result*(α).

All of the following hold:
- *costed iteration*(init, f, 0) = *unit-cost result*(init).
- *costed iteration*(init, f, i + 1) = *charge*(*followed by*(*costed iteration*(init, f, i), f(i)), 1, i + 1) for every i ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L141) · `OAI.PowerSaving.RAM.Bill.steps`

## *costed tabulation*

Let α be a type. Let len ∈ ℕ. Let z be an element of α. Let f be a sequence of elements of *costed result*(α).

By definition, *costed tabulation*(len, z, f) = *costed scattering*(len, len, z, (i ↦ *followed by*(f(i), (y ↦ *unit-cost result*((i, y)))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L151) · `OAI.PowerSaving.RAM.Bill.tab`

## *handler*

All of the following hold:
- *handler*(*none*) = *one-element type*.
- For all *type codes* s and t, *handler*(*some*((s, t))) = (the type (*value set*(s) → *costed result*(*value set*(t)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L222) · `OAI.PowerSaving.RAM.Handler`

## *word operation*

All of the following hold:
- x ∈ [*word addition*, *truncated word subtraction*, *word multiplication*, *word division*, *word remainder*, *less-than test*] for every *word operation* x.
- *word addition* ≠ *truncated word subtraction*.
- *word addition* ≠ *word multiplication*.
- *word addition* ≠ *word division*.
- *word addition* ≠ *word remainder*.
- *word addition* ≠ *less-than test*.
- *truncated word subtraction* ≠ *word multiplication*.
- *truncated word subtraction* ≠ *word division*.
- *truncated word subtraction* ≠ *word remainder*.
- *truncated word subtraction* ≠ *less-than test*.
- *word multiplication* ≠ *word division*.
- *word multiplication* ≠ *word remainder*.
- *word multiplication* ≠ *less-than test*.
- *word division* ≠ *word remainder*.
- *word division* ≠ *less-than test*.
- *word remainder* ≠ *less-than test*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L157) · `OAI.PowerSaving.RAM.NOp`

## *blank value*

All of the following hold:
- *blank value*(*word type*) = 0.
- *blank value*(*complex type*(a)) = 0 for every *color* a.
- For all *type codes* s and b, *blank value*(*pair type*(s, b)) = (*blank value*(s), *blank value*(b)).
- *blank value*(*array type*(b)) = *empty tape*(*value set*(b)) for every *type code* b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L112) · `OAI.PowerSaving.RAM.Ty.blank`

## *depth recursion run*

Let α and β be types in universes u and v, respectively. Let base be a function from α to *costed result*(β). Let step be a function from (α → *costed result*(β)) and α to *costed result*(β). Let x be an element of α.

All of the following hold:
- *depth recursion run*(base, step, 0, x) = *charge*(base(x), 1, 0).
- *depth recursion run*(base, step, n + 1, x) = *charge*(step(*depth recursion run*(base, step, n), x), 1, n + 1) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L226) · `OAI.PowerSaving.RAM.depthRun`

## *constant M*

By definition, *constant M* = 1000000.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L264) · `OAI.PowerSaving.paperM`

## *multiplier constant*

By definition, *multiplier constant* = *constant M* − *constant delta* / *constant W*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L267) · `OAI.PowerSaving.paperMultiplier`

## *word result*

Let x ∈ ℕ.

By definition, *word result*(x) = (the *costed result* whose *result value* is x, whose *work* is 1, whose *peak* is x and whose *valid* is *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L139) · `OAI.PowerSaving.RAM.Bill.word`

## *word addition*

*word addition* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.add` · constructor of `OAI.PowerSaving.RAM.NOp`

## *word division*

*word division* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.div` · constructor of `OAI.PowerSaving.RAM.NOp`

## *less-than test*

*less-than test* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.lt` · constructor of `OAI.PowerSaving.RAM.NOp`

## *word remainder*

*word remainder* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.mod` · constructor of `OAI.PowerSaving.RAM.NOp`

## *word multiplication*

*word multiplication* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.mul` · constructor of `OAI.PowerSaving.RAM.NOp`

## *word operation run*

Let i and j be natural numbers.

All of the following hold:
- *word operation run*(*word addition*, (i, j)) = *word result*(i + j).
- *word operation run*(*truncated word subtraction*, (i, j)) = *word result*((i − j)₊).
- *word operation run*(*word multiplication*, (i, j)) = *word result*(i · j).
- *word operation run*(*word division*, (i, j)) = *word result*(⌊i / j⌋).
- *word operation run*(*word remainder*, (i, j)) = *word result*(i mod j).
- *word operation run*(*less-than test*, (i, j)) = *word result*((1 if i < j, and 0 otherwise)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L177) · `OAI.PowerSaving.RAM.NOp.run`

## *truncated word subtraction*

*truncated word subtraction* is a *word operation*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L158) · `OAI.PowerSaving.RAM.NOp.sub` · constructor of `OAI.PowerSaving.RAM.NOp`

## *empty tape*

Let α be a type.

By definition, *empty tape*(α) = (the *tape* whose *tape length* is 0 and whose *tape entries* are *empty function*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L57) · `OAI.PowerSaving.Tape.empty`

## *entry or default*

Let α be a type. Let v be an element of *tape*(α). Let i ∈ ℕ. Let z be an element of α.

By definition, *entry or default*(v, i, z) = (*tape entries*(v, ⟨i⟩) if i < *tape length*(v), and z otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L62) · `OAI.PowerSaving.Tape.look`

## *tape update*

Let α be a type. Let v be an element of *tape*(α). Let i ∈ ℕ. Let x be an element of α.

By definition, *tape update*(v, i, x) = (the *tape* whose *tape length* is *tape length*(v) and whose *tape entries* are (j ↦ (x if j = i, and *tape entries*(v, j) otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L72) · `OAI.PowerSaving.Tape.set`

## *tabulated tape*

Let α be a type. Let n ∈ ℕ. Let f be a sequence of elements of α.

By definition, *tabulated tape*(n, f) = (the *tape* whose *tape length* is n and whose *tape entries* are (i ∈ {0, …, n − 1} ↦ f(i))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L59) · `OAI.PowerSaving.Tape.tab`

## *constant delta*

By definition, *constant delta* = 6871402692000000.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L266) · `OAI.PowerSaving.paperDelta`

## *constant W*

By definition, *constant W* = 2<sup>71</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformFourier.lean#L265) · `OAI.PowerSaving.paperW`

## Labels without a checked definition

- *followed by* `OAI.PowerSaving.RAM.Bill.pass`: no reading yet (NotInline: No term construction for ['and', ['const', 'OAI.PowerSaving.RAM.Bill.valid', [['var', 'b', []]], ('α',)], ['const', 'OAI)

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *DFT algorithm* | `OAI.PowerSaving.DFTProgram` |
| *DFT input type* | `OAI.PowerSaving.dftInKind` |
| *DFT output type* | `OAI.PowerSaving.dftOutKind` |
| *DFT root of unity* | `OAI.PowerSaving.root` |
| *array length* | `OAI.PowerSaving.RAM.Atom.len` |
| *array lookup* | `OAI.PowerSaving.RAM.Atom.look` |
| *array type* | `OAI.PowerSaving.RAM.Ty.a` |
| *atomic code* | `OAI.PowerSaving.RAM.Code.atom` |
| *atomic instruction* | `OAI.PowerSaving.RAM.Atom` |
| *big-O of* | `Asymptotics.IsBigO` |
| *bill mk* | `OAI.PowerSaving.RAM.Bill.mk` |
| *blank value* | `OAI.PowerSaving.RAM.Ty.blank` |
| *call signature* | `OAI.PowerSaving.RAM.Port` |
| *charge* | `OAI.PowerSaving.RAM.Bill.pay` |
| *closed import* | `OAI.PowerSaving.RAM.Code.importClosed` |
| *code* | `OAI.PowerSaving.RAM.Code` |
| *color* | `OAI.PowerSaving.RAM.Paint` |
| *colored zero* | `OAI.PowerSaving.RAM.Atom.cz` |
| *complex addition* | `OAI.PowerSaving.RAM.Atom.add` |
| *complex subtraction* | `OAI.PowerSaving.RAM.Atom.sub` |
| *complex type* | `OAI.PowerSaving.RAM.Ty.c` |
| *complex vector* | `OAI.PowerSaving.Vec` |
| *constant M* | `OAI.PowerSaving.paperM` |
| *constant W* | `OAI.PowerSaving.paperW` |
| *constant delta* | `OAI.PowerSaving.paperDelta` |
| *convolution algorithm* | `OAI.PowerSaving.ConvProgram` |
| *convolution input type* | `OAI.PowerSaving.convInKind` |
| *convolution output type* | `OAI.PowerSaving.convOutKind` |
| *costed iteration* | `OAI.PowerSaving.RAM.Bill.steps` |
| *costed result* | `OAI.PowerSaving.RAM.Bill` |
| *costed scattering* | `OAI.PowerSaving.RAM.Bill.sow` |
| *costed tabulation* | `OAI.PowerSaving.RAM.Bill.tab` |
| *cross multiplication* | `OAI.PowerSaving.RAM.Atom.cross` |
| *decimal exponent* | `OAI.PowerSaving.decimalExponent` |
| *decimal time bound* | `OAI.PowerSaving.decimalTime` |
| *depth recursion* | `OAI.PowerSaving.RAM.Code.descend` |
| *depth recursion run* | `OAI.PowerSaving.RAM.depthRun` |
| *different from* | `Ne` |
| *discrete Fourier transform* | `OAI.PowerSaving.dft` |
| *empty function* | `Fin.elim0` |
| *empty tape* | `OAI.PowerSaving.Tape.empty` |
| *entry or default* | `OAI.PowerSaving.Tape.look` |
| *exp* | `Complex.exp` |
| *filter at infinity* | `Filter.atTop` |
| *first-component instruction* | `OAI.PowerSaving.RAM.Atom.fst` |
| *followed by* | `OAI.PowerSaving.RAM.Bill.pass` |
| *handler* | `OAI.PowerSaving.RAM.Handler` |
| *identity instruction* | `OAI.PowerSaving.RAM.Atom.id` |
| *imaginary unit* | `Complex.I` |
| *instruction run* | `OAI.PowerSaving.RAM.Atom.run` |
| *left color* | `OAI.PowerSaving.RAM.Paint.left` |
| *less-than test* | `OAI.PowerSaving.RAM.NOp.lt` |
| *linear convolution* | `OAI.PowerSaving.conv` |
| *literal* | `OAI.PowerSaving.RAM.Atom.lit` |
| *little-o of* | `Asymptotics.IsLittleO` |
| *loop* | `OAI.PowerSaving.RAM.Code.loop` |
| *multiplier constant* | `OAI.PowerSaving.paperMultiplier` |
| *n-log-n function* | `OAI.PowerSaving.nlogn` |
| *natural logarithm* | `Real.log` |
| *none* | `Option.none` |
| *one-element type* | `Unit` |
| *pair type* | `OAI.PowerSaving.RAM.Ty.p` |
| *pairing* | `OAI.PowerSaving.RAM.Code.fork` |
| *peak* | `OAI.PowerSaving.RAM.Bill.peak` |
| *principal root of unity* | `OAI.ExactFourier.zeta` |
| *product color* | `OAI.PowerSaving.RAM.Paint.both` |
| *program* | `OAI.PowerSaving.RAM.Prog` |
| *program run* | `OAI.PowerSaving.RAM.run` |
| *recursive call* | `OAI.PowerSaving.RAM.Code.call` |
| *result value* | `OAI.PowerSaving.RAM.Bill.val` |
| *right color* | `OAI.PowerSaving.RAM.Paint.right` |
| *run with handler* | `OAI.PowerSaving.RAM.Code.run` |
| *scalar color* | `OAI.PowerSaving.RAM.Paint.scalar` |
| *scalar inversion* | `OAI.PowerSaving.RAM.Atom.inv` |
| *scalar multiplication* | `OAI.PowerSaving.RAM.Atom.scale` |
| *scalar one* | `OAI.PowerSaving.RAM.Atom.cone` |
| *scalar type* | `OAI.PowerSaving.RAM.sc` |
| *scattering* | `OAI.PowerSaving.RAM.Code.sow` |
| *second-component instruction* | `OAI.PowerSaving.RAM.Atom.snd` |
| *sequential composition* | `OAI.PowerSaving.RAM.Code.comp` |
| *some* | `Option.some` |
| *tabulated tape* | `OAI.PowerSaving.Tape.tab` |
| *tabulation* | `OAI.PowerSaving.RAM.Code.tab` |
| *tape* | `OAI.PowerSaving.Tape` |
| *tape entries* | `OAI.PowerSaving.Tape.pos` |
| *tape length* | `OAI.PowerSaving.Tape.len` |
| *tape mk* | `OAI.PowerSaving.Tape.mk` |
| *tape update* | `OAI.PowerSaving.Tape.set` |
| *theta exponent* | `OAI.PowerSaving.theta` |
| *theta time bound* | `OAI.PowerSaving.paperTime` |
| *true* | `True` |
| *truncated word subtraction* | `OAI.PowerSaving.RAM.NOp.sub` |
| *type code* | `OAI.PowerSaving.RAM.Ty` |
| *uniform power-saving DFT* | `OAI.PowerSaving.DFTGoal` |
| *uniform power-saving convolution* | `OAI.PowerSaving.ConvGoal` |
| *unit-cost result* | `OAI.PowerSaving.RAM.Bill.one` |
| *valid* | `OAI.PowerSaving.RAM.Bill.valid` |
| *value set* | `OAI.PowerSaving.RAM.Ty.T` |
| *within the three time bounds* | `OAI.PowerSaving.TimeBounds` |
| *word addition* | `OAI.PowerSaving.RAM.NOp.add` |
| *word arithmetic* | `OAI.PowerSaving.RAM.Atom.int` |
| *word division* | `OAI.PowerSaving.RAM.NOp.div` |
| *word multiplication* | `OAI.PowerSaving.RAM.NOp.mul` |
| *word operation* | `OAI.PowerSaving.RAM.NOp` |
| *word operation run* | `OAI.PowerSaving.RAM.NOp.run` |
| *word remainder* | `OAI.PowerSaving.RAM.NOp.mod` |
| *word result* | `OAI.PowerSaving.RAM.Bill.word` |
| *word type* | `OAI.PowerSaving.RAM.Ty.w` |
| *work* | `OAI.PowerSaving.RAM.Bill.work` |
| *zero test* | `OAI.PowerSaving.RAM.Code.ifz` |
| *π* | `Real.pi` |
