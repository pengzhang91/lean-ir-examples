# Glossary · Separating choiceless counting from polynomial time and witnessed choice (result 243)

Definitions of the labels in [the WitnessedChoice readings](../WitnessedChoice.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let A be a finite type. Let S be an element of *relational structure*(A). Let p be a *polynomial* over ℝ. Let x ∈ ℕ. Let x_1 be a function from {0, …, x − 1} to *hereditarily finite set*(A).

### Setting B

Let A be a finite type. Let n ∈ ℕ. Let S be an element of *relational structure*(A). Let p ∈ ℕ. Let free be a finite set of elements of {0, …, n − 1}. Let env be a function from {0, …, n − 1} to *hereditarily finite set*(A). Let δ be a function from *hereditarily finite set*(A) and *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let choice be a function from *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let witness be a function from *hereditarily finite set*(A) and *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let output be a function from *hereditarily finite set*(A) to *partial value*(the type Bool).

### Setting C

Let A be a type. Let δ be a function from *hereditarily finite set*(A) and *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let choice be a function from *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let b and c be sequences of elements of *hereditarily finite set*(A).

### Setting D

Let A be a type. Let x be an element of *hereditarily finite set*(A).

## *strict gain of witnessed symmetric choice*

By definition, *strict gain of witnessed symmetric choice* holds if and only if the following holds.

There is a *sentence* φ with the following properties:
- *witnessed-choice count*(the *underlying formula* of φ) = 1.
- φ is *Boolean on all inputs*.
- Let ψ be a *sentence*. Suppose that ψ *is CPT*. Then the *model class* of φ ≠ the *model class* of ψ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L461) · `OAI.WitnessedChoice.BGS.MainStatement`

## *witnessed-choice count*

Let x ∈ ℕ.

All of the following hold:
- For all elements a and b of *term*(x), *witnessed-choice count*(*equality formula*(a, b)) = *witnessed-choice count of the term*(a) + *witnessed-choice count of the term*(b).
- Let r be a *relation symbol*. Let a and b be elements of *term*(x). Then *witnessed-choice count*(*relation atom*(r, a, b)) = *witnessed-choice count of the term*(a) + *witnessed-choice count of the term*(b).
- *witnessed-choice count*(*negation*(a)) = *witnessed-choice count*(a) for every element a of *formula*(x).
- For all elements a and b of *formula*(x), *witnessed-choice count*(*conjunction*(a, b)) = *witnessed-choice count*(a) + *witnessed-choice count*(b).
- For all elements a and b of *formula*(x), *witnessed-choice count*(*disjunction*(a, b)) = *witnessed-choice count*(a) + *witnessed-choice count*(b).
- Let δ be an element of *term*(x + 2). Let choice be an element of *term*(x + 1). Let witness be an element of *term*(x + 2). Let output be an element of *formula*(x + 1). Then *witnessed-choice count*(*witnessed choice*(δ, choice, witness, output)) = 1 + *witnessed-choice count of the term*(δ) + *witnessed-choice count of the term*(choice) + *witnessed-choice count of the term*(witness) + *witnessed-choice count*(output).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L304) · `OAI.WitnessedChoice.BGS.Formula.wscCount`

## *sentence*

Let φ be an element of *formula*(0). Let polynomial be a *polynomial* over ℝ.

Together, these make the *sentence* whose *underlying formula* is φ and whose *polynomial bound* is polynomial.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L447) · `OAI.WitnessedChoice.BGS.Sentence`

## *Boolean on all inputs*

Let φ be a *sentence*.

By definition, φ is *Boolean on all inputs* if and only if the following holds.

Let S be a *finite structure*.

Then there is a Boolean b such that *sentence value*(φ, S) = *some*(b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L456) · `OAI.WitnessedChoice.BGS.Sentence.BooleanOnAllInputs`

## *model class*

Let φ be a *sentence*.

By definition, the *model class* of φ = (the set of *finite structures* S such that *sentence value*(φ, S) = *some*(*true*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L459) · `OAI.WitnessedChoice.BGS.Sentence.TrueModels`

## *underlying formula*

*underlying formula* is a field of *sentence*: the entry of *sentence* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L448) · `OAI.WitnessedChoice.BGS.Sentence.formula` · field of `OAI.WitnessedChoice.BGS.Sentence`

## *is CPT*

Let φ be a *sentence*.

By definition, φ *is CPT* if and only if *witnessed-choice count*(the *underlying formula* of φ) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L454) · `OAI.WitnessedChoice.BGS.Sentence.isCPT`

## *finite structure*

Let Carrier be a type. Let e be an element of *finitely enumerated*(Carrier). Let w be an element of *relational structure*(Carrier).

Together, these make the *finite structure* whose *universe* is Carrier, whose *finiteness* is e and whose *relations* are w.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L440) · `OAI.WitnessedChoice.BGS.FiniteInput`

## *formula*

*formula* is an inductive type: its elements are exactly what its constructors *equality formula*, *relation atom*, *negation*, *conjunction*, *disjunction* and *witnessed choice* make, each with an entry of its own; different constructors, or one constructor with different arguments, make different elements.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L264) · `OAI.WitnessedChoice.BGS.Formula`

## *conjunction*

Let n ∈ ℕ. Let a and b be elements of *formula*(n).

Then *conjunction*(a, b) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L268) · `OAI.WitnessedChoice.BGS.Formula.and` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *equality formula*

Let n ∈ ℕ. Let a and b be elements of *term*(n).

Then *equality formula*(a, b) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L265) · `OAI.WitnessedChoice.BGS.Formula.equal` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *relation atom*

Let n ∈ ℕ. Let r be a *relation symbol*. Let a and b be elements of *term*(n).

Then *relation atom*(r, a, b) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L266) · `OAI.WitnessedChoice.BGS.Formula.input` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *negation*

Let n ∈ ℕ. Let a be an element of *formula*(n).

Then *negation*(a) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L267) · `OAI.WitnessedChoice.BGS.Formula.neg` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *disjunction*

Let n ∈ ℕ. Let a and b be elements of *formula*(n).

Then *disjunction*(a, b) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L269) · `OAI.WitnessedChoice.BGS.Formula.or` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *witnessed choice*

Let n ∈ ℕ. Let δ be an element of *term*(n + 2). Let choice be an element of *term*(n + 1). Let witness be an element of *term*(n + 2). Let output be an element of *formula*(n + 1).

Then *witnessed choice*(δ, choice, witness, output) is an element of *formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L270) · `OAI.WitnessedChoice.BGS.Formula.wsc` · constructor of `OAI.WitnessedChoice.BGS.Formula`

## *sentence value*

Let φ be a *sentence*. Let S be a *finite structure*.

By definition, *sentence value*(φ, S) = *formula value*(*relations*(S), *polynomial bound*(φ), the *underlying formula* of φ, *empty function*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L451) · `OAI.WitnessedChoice.BGS.Sentence.eval`

## *sentence mk*

*sentence mk* is the constructor of *sentence*: the entry of *sentence* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L447) · `OAI.WitnessedChoice.BGS.Sentence.mk` · constructor of `OAI.WitnessedChoice.BGS.Sentence`

## *polynomial bound*

*polynomial bound* is a field of *sentence*: the entry of *sentence* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L449) · `OAI.WitnessedChoice.BGS.Sentence.polynomial` · field of `OAI.WitnessedChoice.BGS.Sentence`

## *term*

*term* is an inductive type: its elements are exactly what its constructors *variable term*, *empty-set term*, *atom-set term*, *pair term*, *union term*, *unique-member term*, *cardinality term*, *comprehension term* and *iteration term* make, each with an entry of its own; different constructors, or one constructor with different arguments, make different elements.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L253) · `OAI.WitnessedChoice.BGS.Term`

## *witnessed-choice count of the term*

Let x ∈ ℕ.

All of the following hold:
- *witnessed-choice count of the term*(*variable term*(i)) = 0 for every i ∈ {0, …, x − 1}.
- *witnessed-choice count of the term*(*empty-set term*(x)) = 0.
- *witnessed-choice count of the term*(*atom-set term*(x)) = 0.
- For all elements a and b of *term*(x), *witnessed-choice count of the term*(*pair term*(a, b)) = *witnessed-choice count of the term*(a) + *witnessed-choice count of the term*(b).
- *witnessed-choice count of the term*(*union term*(a)) = *witnessed-choice count of the term*(a) for every element a of *term*(x).
- *witnessed-choice count of the term*(*unique-member term*(a)) = *witnessed-choice count of the term*(a) for every element a of *term*(x).
- *witnessed-choice count of the term*(*cardinality term*(a)) = *witnessed-choice count of the term*(a) for every element a of *term*(x).
- Let body be an element of *term*(x + 1). Let range be an element of *term*(x). Let guard be an element of *formula*(x + 1). Then *witnessed-choice count of the term*(*comprehension term*(body, range, guard)) = *witnessed-choice count of the term*(body) + *witnessed-choice count of the term*(range) + *witnessed-choice count*(guard).
- *witnessed-choice count of the term*(*iteration term*(δ)) = *witnessed-choice count of the term*(δ) for every element δ of *term*(x + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L298) · `OAI.WitnessedChoice.BGS.Term.wscCount`

## *relation symbol*

All of the following hold:
- *ed* is a *relation symbol*.
- *cf* is a *relation symbol*.
- *EB* is a *relation symbol*.
- *VB* is a *relation symbol*.
- *I* is a *relation symbol*.
- *Z*(δ) is a *relation symbol* for every *scalar* δ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L236) · `OAI.WitnessedSeparation.Symbol`

## *universe*

*universe* is a field of *finite structure*: the entry of *finite structure* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L441) · `OAI.WitnessedChoice.BGS.FiniteInput.Carrier` · field of `OAI.WitnessedChoice.BGS.FiniteInput`

## *finiteness*

*finiteness* is a field of *finite structure*: the entry of *finite structure* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L442) · `OAI.WitnessedChoice.BGS.FiniteInput.finite` · field of `OAI.WitnessedChoice.BGS.FiniteInput`

## *relations*

*relations* is a field of *finite structure*: the entry of *finite structure* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L443) · `OAI.WitnessedChoice.BGS.FiniteInput.input` · field of `OAI.WitnessedChoice.BGS.FiniteInput`

## *finite structure with*

*finite structure with* is the constructor of *finite structure*: the entry of *finite structure* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L440) · `OAI.WitnessedChoice.BGS.FiniteInput.mk` · constructor of `OAI.WitnessedChoice.BGS.FiniteInput`

## *formula value*

*Setting A.*

All of the following hold:
- For all elements a and b of *term*(x), *formula value*(S, p, *equality formula*(a, b), x_1) = *combined value*((x_2 ↦ (y ↦ (*true* if x_2 = y, and *false* otherwise))), *term value*(S, p, a, x_1), *term value*(S, p, b, x_1)).
- Let r be a *relation symbol*. Let a and b be elements of *term*(x). Then *formula value*(S, p, *relation atom*(r, a, b), x_1) = *combined value*(*relation on hereditarily finite sets*(S, r), *term value*(S, p, a, x_1), *term value*(S, p, b, x_1)).
- *formula value*(S, p, *negation*(a), x_1) = (*some*(¬z) if *formula value*(S, p, a, x_1) = *some*(z), and *none* if *formula value*(S, p, a, x_1) = *none*) for every element a of *formula*(x).
- For all elements a and b of *formula*(x), *formula value*(S, p, *conjunction*(a, b), x_1) = *combined value*(*Boolean conjunction*, *formula value*(S, p, a, x_1), *formula value*(S, p, b, x_1)).
- For all elements a and b of *formula*(x), *formula value*(S, p, *disjunction*(a, b), x_1) = *combined value*(*Boolean disjunction*, *formula value*(S, p, a, x_1), *formula value*(S, p, b, x_1)).
- Let δ be an element of *term*(x + 2). Let choice be an element of *term*(x + 1). Let witness be an element of *term*(x + 2). Let output be an element of *formula*(x + 1). Let W = *witnessed choice*(δ, choice, witness, output). Then *formula value*(S, p, W, x_1) = *witnessed iteration*(S, *resource bound*(p, (the number of elements of A)), *free variables*(W), x_1, (x_2 ↦ (y ↦ *term value*(S, p, δ, *prepend entry*(y, *prepend entry*(x_2, x_1))))), (x_2 ↦ *term value*(S, p, choice, *prepend entry*(x_2, x_1))), (z ↦ (x_2 ↦ *term value*(S, p, witness, *prepend entry*(x_2, *prepend entry*(z, x_1))))), (x_2 ↦ *formula value*(S, p, output, *prepend entry*(x_2, x_1)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L423) · `OAI.WitnessedChoice.BGS.Formula.eval`

## *atom-set term*

Let n ∈ ℕ.

Then *atom-set term*(n) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L256) · `OAI.WitnessedChoice.BGS.Term.atoms` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *cardinality term*

Let n ∈ ℕ. Let a be an element of *term*(n).

Then *cardinality term*(a) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L260) · `OAI.WitnessedChoice.BGS.Term.card` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *comprehension term*

Let n ∈ ℕ. Let body be an element of *term*(n + 1). Let range be an element of *term*(n). Let guard be an element of *formula*(n + 1).

Then *comprehension term*(body, range, guard) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L261) · `OAI.WitnessedChoice.BGS.Term.comprehend` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *empty-set term*

Let n ∈ ℕ.

Then *empty-set term*(n) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L255) · `OAI.WitnessedChoice.BGS.Term.empty` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *iteration term*

Let n ∈ ℕ. Let δ be an element of *term*(n + 1).

Then *iteration term*(δ) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L263) · `OAI.WitnessedChoice.BGS.Term.iterate` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *pair term*

Let n ∈ ℕ. Let a and b be elements of *term*(n).

Then *pair term*(a, b) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L257) · `OAI.WitnessedChoice.BGS.Term.pair` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *union term*

Let n ∈ ℕ. Let a be an element of *term*(n).

Then *union term*(a) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L258) · `OAI.WitnessedChoice.BGS.Term.union` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *unique-member term*

Let n ∈ ℕ. Let a be an element of *term*(n).

Then *unique-member term*(a) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L259) · `OAI.WitnessedChoice.BGS.Term.unique` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *variable term*

Let n ∈ ℕ. Let i ∈ {0, …, n − 1}.

Then *variable term*(i) is an element of *term*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L254) · `OAI.WitnessedChoice.BGS.Term.var` · constructor of `OAI.WitnessedChoice.BGS.Term`

## *relational structure*

Let A be a type. Let rel be a function from *relation symbol*, A and A to Bool.

Together, these make the element of *relational structure*(A) whose *interpretation* is rel.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L240) · `OAI.WitnessedSeparation.Input`

## *scalar*

By definition, *scalars* are elements of *integers modulo*(3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L234) · `OAI.WitnessedSeparation.Scalar`

## *cf*

*cf* is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.Cf` · constructor of `OAI.WitnessedSeparation.Symbol`

## *EB*

*EB* is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.EB` · constructor of `OAI.WitnessedSeparation.Symbol`

## *ed*

*ed* is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.Ed` · constructor of `OAI.WitnessedSeparation.Symbol`

## *I*

*I* is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.I` · constructor of `OAI.WitnessedSeparation.Symbol`

## *VB*

*VB* is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.VB` · constructor of `OAI.WitnessedSeparation.Symbol`

## *Z*

Let δ be a *scalar*.

Then *Z*(δ) is a *relation symbol*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L237) · `OAI.WitnessedSeparation.Symbol.Z` · constructor of `OAI.WitnessedSeparation.Symbol`

## *free variables*

Let x ∈ ℕ.

All of the following hold:
- For all elements a and b of *term*(x), *free variables*(*equality formula*(a, b)) = *free variables of the term*(a) ∪ *free variables of the term*(b).
- Let r be a *relation symbol*. Let a and b be elements of *term*(x). Then *free variables*(*relation atom*(r, a, b)) = *free variables of the term*(a) ∪ *free variables of the term*(b).
- *free variables*(*negation*(a)) = *free variables*(a) for every element a of *formula*(x).
- For all elements a and b of *formula*(x), *free variables*(*conjunction*(a, b)) = *free variables*(a) ∪ *free variables*(b).
- For all elements a and b of *formula*(x), *free variables*(*disjunction*(a, b)) = *free variables*(a) ∪ *free variables*(b).
- Let δ be an element of *term*(x + 2). Let choice be an element of *term*(x + 1). Let witness be an element of *term*(x + 2). Let output be an element of *formula*(x + 1). Then *free variables*(*witnessed choice*(δ, choice, witness, output)) = *shifted down*(*shifted down*(*free variables of the term*(δ) ∪ *free variables of the term*(witness))) ∪ *shifted down*(*free variables of the term*(choice) ∪ *free variables*(output)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L287) · `OAI.WitnessedChoice.BGS.Formula.free`

## *term value*

*Setting A.*

All of the following hold:
- *term value*(S, p, *variable term*(i), x_1) = *some*(x_1(i)) for every i ∈ {0, …, x − 1}.
- *term value*(S, p, *empty-set term*(x), x_1) = *some*(*empty hereditarily finite set*(A)).
- *term value*(S, p, *atom-set term*(x), x_1) = *some*(*hereditarily finite set with members*(*image*(*atom*, *full set*))).
- For all elements a and b of *term*(x), *term value*(S, p, *pair term*(a, b), x_1) = *combined value*(*pair set*, *term value*(S, p, a, x_1), *term value*(S, p, b, x_1)).
- *term value*(S, p, *union term*(a), x_1) = (*some*(*union of members*(y)) if *term value*(S, p, a, x_1) = *some*(y), and *none* if *term value*(S, p, a, x_1) = *none*) for every element a of *term*(x).
- *term value*(S, p, *unique-member term*(a), x_1) = (*some*(*unique member*(z)) if *term value*(S, p, a, x_1) = *some*(z), and *none* if *term value*(S, p, a, x_1) = *none*) for every element a of *term*(x).
- *term value*(S, p, *cardinality term*(a), x_1) = (*some*(*cardinality ordinal*(u)) if *term value*(S, p, a, x_1) = *some*(u), and *none* if *term value*(S, p, a, x_1) = *none*) for every element a of *term*(x).
- Let body be an element of *term*(x + 1). Let range be an element of *term*(x). Let guard be an element of *formula*(x + 1). Then *term value*(S, p, *comprehension term*(body, range, guard), x_1) = *optional application*(*term value*(S, p, range, x_1), (r ↦ *collect*(r, (x_2 ↦ *formula value*(S, p, guard, *prepend entry*(x_2, x_1))), (x_2 ↦ *term value*(S, p, body, *prepend entry*(x_2, x_1)))))).
- *term value*(S, p, *iteration term*(δ), x_1) = *ordinary iteration*(*resource bound*(p, (the number of elements of A)), (x_2 ↦ *term value*(S, p, δ, *prepend entry*(x_2, x_1)))) for every element δ of *term*(x + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L408) · `OAI.WitnessedChoice.BGS.Term.eval`

## *relation on hereditarily finite sets*

Let A be a type. Let S be an element of *relational structure*(A). Let r be a *relation symbol*. Let x and y be elements of *hereditarily finite set*(A).

By definition, *relation on hereditarily finite sets*(S, r, x, y) = *true* exactly when (there are elements a and b of A such that x = *atom*(a) and y = *atom*(b) and *interpretation*(S, r, a, b) = *true*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L328) · `OAI.WitnessedChoice.BGS.inputHF`

## *combined value*

Let X, Y and Z be types. Let f be a function from X and Y to Z. Let a be an element of *partial value*(X). Let b be an element of *partial value*(Y).

By definition, *combined value*(f, a, b) = *optional application*(a, (x ↦ (*some*(f(x, y)) if b = *some*(y), and *none* if b = *none*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L331) · `OAI.WitnessedChoice.BGS.lift₂`

## *resource bound*

Let p be a *polynomial* over ℝ. Let n ∈ ℕ.

By definition, *resource bound*(p, n) = *floor*(the value of p at (n : ℝ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L353) · `OAI.WitnessedChoice.BGS.resource`

## *witnessed iteration*

*Setting B.*

By definition, *witnessed iteration*(S, p, free, env, δ, choice, witness, output) = (*some*((*true* if (for all sequences b and c of elements of *hereditarily finite set*(A), for every t ∈ ℕ, if b *first stabilizes* at step t under δ and choice with choices c, then output(b(t)) = *some*(*true*)), and *false* otherwise)) if *well-behaved within the bound*(S, p, free, env, δ, choice, witness, output), and *none* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L398) · `OAI.WitnessedChoice.BGS.witnessedIteration`

## *hereditarily finite set*

Let A be a type.

By definition, elements of *hereditarily finite set*(A) are elements of *quotient*(*extensional equivalence of lists*(A)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L13) · `OAI.WitnessedSeparation.Hereditary.HF`

## *input mk*

*input mk* is the constructor of *relational structure*: the entry of *relational structure* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L240) · `OAI.WitnessedSeparation.Input.mk` · constructor of `OAI.WitnessedSeparation.Input`

## *interpretation*

*interpretation* is a field of *relational structure*: the entry of *relational structure* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L241) · `OAI.WitnessedSeparation.Input.rel` · field of `OAI.WitnessedSeparation.Input`

## *first stabilizes*

*Setting C.* Let t ∈ ℕ.

By definition, b *first stabilizes* at step t under δ and choice with choices c if and only if the following holds.

b is a *choice run* of t + 1 steps for δ and choice with choices c and b is *stutter-free* in its first t steps and b(t) = b(t + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L371) · `OAI.WitnessedChoice.BGS.FirstPath`

## *well-behaved within the bound*

*Setting B.*

By definition, *well-behaved within the bound*(S, p, free, env, δ, choice, witness, output) if and only if the following holds.

All of the following hold:
- Let b and c be sequences of elements of *hereditarily finite set*(A). Let k ∈ ℕ. Suppose that b is a *choice run* of k steps for δ and choice with choices c. Suppose that b is *stutter-free* in its first k steps. All of the following hold:
  - k ≤ p.
  - #*transitive closure set*(b(k)) ≤ p.
  - There is an element D of *hereditarily finite set*(A) with the following properties:
    - choice(b(k)) = *some*(D).
    - *members*(D) is *nonempty*.
    - *has a value*(δ(b(k), u)) = *true* for every u ∈ *members*(D).
- Let b and c be sequences of elements of *hereditarily finite set*(A). Let t ∈ ℕ. Suppose that b *first stabilizes* at step t under δ and choice with choices c. All of the following hold:
  - t + 2 ≤ p.
  - Let i ∈ ℕ with i ≤ t. There are elements D and M of *hereditarily finite set*(A) with the following property. choice(b(i)) = *some*(D) and witness(b(t), b(i)) = *some*(M) and *witnesses history*(S, free, env, b, i, D, M).
  - *has a value*(output(b(t))) = *true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L387) · `OAI.WitnessedChoice.BGS.GoodWSC`

## *partial value*

Let α be a type.

By definition, elements of *partial value*(α) are optional elements of α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L315) · `OAI.WitnessedChoice.BGS.Result`

## *free variables of the term*

Let x ∈ ℕ.

All of the following hold:
- *free variables of the term*(*variable term*(i)) = {i} for every i ∈ {0, …, x − 1}.
- *free variables of the term*(*empty-set term*(x)) = *empty set*.
- *free variables of the term*(*atom-set term*(x)) = *empty set*.
- For all elements a and b of *term*(x), *free variables of the term*(*pair term*(a, b)) = *free variables of the term*(a) ∪ *free variables of the term*(b).
- *free variables of the term*(*union term*(a)) = *free variables of the term*(a) for every element a of *term*(x).
- *free variables of the term*(*unique-member term*(a)) = *free variables of the term*(a) for every element a of *term*(x).
- *free variables of the term*(*cardinality term*(a)) = *free variables of the term*(a) for every element a of *term*(x).
- Let body be an element of *term*(x + 1). Let range be an element of *term*(x). Let guard be an element of *formula*(x + 1). Then *free variables of the term*(*comprehension term*(body, range, guard)) = *free variables of the term*(range) ∪ *shifted down*(*free variables of the term*(body) ∪ *free variables*(guard)).
- *free variables of the term*(*iteration term*(δ)) = *shifted down*(*free variables of the term*(δ)) for every element δ of *term*(x + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L280) · `OAI.WitnessedChoice.BGS.Term.free`

## *cardinality ordinal*

*Setting D.*

By definition, *cardinality ordinal*(x) = *von Neumann ordinal*(A, #*members*(x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L326) · `OAI.WitnessedChoice.BGS.cardHF`

## *collect*

Let A be a type. Let r be an element of *hereditarily finite set*(A). Let E = *members*(r). Let guard be a function from *hereditarily finite set*(A) to *partial value*(the type Bool). Let body be a function from *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)).

By definition, *collect*(r, guard, body) = (*some*(*hereditarily finite set with members*(*image*((x ↦ (y if body(x) = *some*(y), and *empty hereditarily finite set*(A) if body(x) = *none*)), {x ∈ E : guard(x) = *some*(*true*)}))) if (*has a value*(guard(x)) = *true* for every x ∈ E) and for every x ∈ E, if guard(x) = *some*(*true*), then *has a value*(body(x)) = *true*, and *none* otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L334) · `OAI.WitnessedChoice.BGS.collect`

## *shifted down*

Let n ∈ ℕ. Let f be a finite set of elements of {0, …, n}.

By definition, *shifted down*(f) = {i ∈ *full set* : *successor*(i) ∈ f}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L275) · `OAI.WitnessedChoice.BGS.dropFree`

## *empty hereditarily finite set*

Let A be a type.

By definition, *empty hereditarily finite set*(A) = *hereditarily finite set with members*(*empty set*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L317) · `OAI.WitnessedChoice.BGS.emptyHF`

## *ordinary iteration*

Let A be a type. Let p ∈ ℕ. Let δ be a function from *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)).

By definition, *ordinary iteration*(p, δ) = *iteration loop*(p, δ, p + 1, *empty hereditarily finite set*(A)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L350) · `OAI.WitnessedChoice.BGS.ordinaryIteration`

## *union of members*

*Setting D.*

By definition, *union of members*(x) = *hereditarily finite set with members*(*union over*(*members*(x), *members*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L321) · `OAI.WitnessedChoice.BGS.unionHF`

## *unique member*

*Setting D.*

By definition, *unique member*(x) = (*chosen witness of existence* if (there is an element y of *hereditarily finite set*(A) such that *members*(x) = {y}), and *empty hereditarily finite set*(A) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L323) · `OAI.WitnessedChoice.BGS.uniqueHF`

## *atom*

Let A be a type. Let a be an element of A.

By definition, *atom*(a) = *hereditarily finite object represented by*(*atom element*(a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L23) · `OAI.WitnessedSeparation.Hereditary.atom`

## *pair set*

Let A be a type. Let a and b be elements of *hereditarily finite set*(A).

By definition, *pair set*(a, b) = *hereditarily finite set with members*({a, b}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L171) · `OAI.WitnessedSeparation.Hereditary.double`

## *hereditarily finite set with members*

Let A be a type. Let s be a finite set of elements of *hereditarily finite set*(A).

By definition, *hereditarily finite set with members*(s) = *hereditarily finite object represented by*(*nested list of*((the list of *representative*(x) for the entries x of *list of elements*(s)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L62) · `OAI.WitnessedSeparation.Hereditary.ofFinset`

## *choice run*

*Setting C.* Let k ∈ ℕ.

By definition, b is a *choice run* of k steps for δ and choice with choices c if and only if the following holds.

All of the following hold:
- b(0) = *empty hereditarily finite set*(A).
- Let i ∈ ℕ. Suppose that i < k. All of the following hold:
  - There is an element D of *hereditarily finite set*(A) such that choice(b(i)) = *some*(D) and c(i) ∈ *members*(D).
  - δ(b(i), c(i)) = *some*(b(i + 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L363) · `OAI.WitnessedChoice.BGS.ChoicePrefix`

## *stutter-free*

Let A be a type. Let b be a sequence of elements of *hereditarily finite set*(A). Let k ∈ ℕ.

By definition, b is *stutter-free* in its first k steps if and only if the following holds.

Let i ∈ ℕ.

Suppose that i < k.

Then b(i) ≠ b(i + 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L369) · `OAI.WitnessedChoice.BGS.StrictPrefix`

## *transitive closure set*

*Setting D.*

By definition, *transitive closure set*(x) = *union over*(*members*(x), *transitive closure including itself*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L319) · `OAI.WitnessedChoice.BGS.TC`

## *iteration loop*

Let A be a type. Let p ∈ ℕ. Let δ be a function from *hereditarily finite set*(A) to *partial value*(*hereditarily finite set*(A)). Let q be an element of *hereditarily finite set*(A).

All of the following hold:
- *iteration loop*(p, δ, 0, q) = *some*(*empty hereditarily finite set*(A)).
- *iteration loop*(p, δ, fuel + 1, q) = (*optional application*(δ(q), (y ↦ (*some*(q) if q = y, and *iteration loop*(p, δ, fuel, y) otherwise))) if #*transitive closure set*(q) ≤ p, and *some*(*empty hereditarily finite set*(A)) otherwise) for every fuel ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L342) · `OAI.WitnessedChoice.BGS.iterationLoop`

## *members*

*Setting D.*

By definition, *members*(x) = *computed on a representative*(x, *members of a representative*, *well-definedness of members*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L32) · `OAI.WitnessedSeparation.Hereditary.elements`

## *hereditarily finite object represented by*

Let A be a type. Let l be an element of *nested list*(A).

By definition, *hereditarily finite object represented by*(l) = *equivalence class*(*extensional equivalence of lists*, l).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L21) · `OAI.WitnessedSeparation.Hereditary.mk`

## *von Neumann ordinal*

Let A be a type.

All of the following hold:
- *von Neumann ordinal*(A, 0) = *hereditarily finite set with members*(*empty set*).
- *von Neumann ordinal*(A, i + 1) = *hereditarily finite set with members*(*insert*(*von Neumann ordinal*(A, i), *members*(*von Neumann ordinal*(A, i)))) for every i ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L175) · `OAI.WitnessedSeparation.Hereditary.ordinal`

## *automorphism*

Let A be a type. Let S be an element of *relational structure*(A). Let g be an element of *permutation group*(A).

By definition, g is an *automorphism* of S if and only if the following holds.

Let r be a *relation symbol*. Let a and b be elements of A.

Then *interpretation*(S, r, g(a), g(b)) = *interpretation*(S, r, a, b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L360) · `OAI.WitnessedChoice.BGS.Automorphism`

## *permutation graph*

Let A be a finite type. Let g be an element of *permutation group*(A).

By definition, *permutation graph*(g) = *hereditarily finite set with members*(*image*((a ↦ *ordered pair*(*atom*(a), *atom*(g(a)))), *full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L357) · `OAI.WitnessedChoice.BGS.permutationGraph`

## *set flag*

*Setting D.*

By definition, *set flag*(x) = *computed on a representative*(x, (l ↦ the *first component* of l), *well-definedness of the set flag*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L25) · `OAI.WitnessedSeparation.Hereditary.isSet`

## *ordered pair*

Let A be a type. Let a and b be elements of *hereditarily finite set*(A).

By definition, *ordered pair*(a, b) = *pair set*(*singleton*(a), *pair set*(a, b)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L173) · `OAI.WitnessedSeparation.Hereditary.pair`

## *singleton*

Let A be a type. Let a be an element of *hereditarily finite set*(A).

By definition, *singleton*(a) = *hereditarily finite set with members*({a}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/WitnessedChoice.lean#L169) · `OAI.WitnessedSeparation.Hereditary.singleton`

## Labels without a checked definition

- *fixes parameters* `OAI.WitnessedChoice.BGS.FixesParameters`: no reading yet (ValueError: • by the project's own instance of MulAction is not known to be exact arithmetic, which a reading does not write yet)
- *members of a representative* `OAI.WitnessedSeparation.Hereditary.rawElements`: no checked reading yet (Lean: kernel mismatch: statement mismatch for 'IRGlossary.OAI.WitnessedSeparation.Hereditary.rawElements')
- *transitive closure including itself* `OAI.WitnessedSeparation.Hereditary.closure`: no checked reading yet (Lean: kernel mismatch: statement mismatch for 'IRGlossary.OAI.WitnessedSeparation.Hereditary.closure')
- *witnesses history* `OAI.WitnessedChoice.BGS.WitnessesHistory`: no reading yet (ValueError: • by the project's own instance of MulAction is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Boolean conjunction* | `Bool.and` |
| *Boolean disjunction* | `Bool.or` |
| *Boolean on all inputs* | `OAI.WitnessedChoice.BGS.Sentence.BooleanOnAllInputs` |
| *EB* | `OAI.WitnessedSeparation.Symbol.EB` |
| *I* | `OAI.WitnessedSeparation.Symbol.I` |
| *VB* | `OAI.WitnessedSeparation.Symbol.VB` |
| *Z* | `OAI.WitnessedSeparation.Symbol.Z` |
| *atom* | `OAI.WitnessedSeparation.Hereditary.atom` |
| *atom element* | `Lists.atom` |
| *atom-set term* | `OAI.WitnessedChoice.BGS.Term.atoms` |
| *automorphism* | `OAI.WitnessedChoice.BGS.Automorphism` |
| *cardinality ordinal* | `OAI.WitnessedChoice.BGS.cardHF` |
| *cardinality term* | `OAI.WitnessedChoice.BGS.Term.card` |
| *cf* | `OAI.WitnessedSeparation.Symbol.Cf` |
| *choice run* | `OAI.WitnessedChoice.BGS.ChoicePrefix` |
| *chosen witness of existence* | `Exists.choose` |
| *collect* | `OAI.WitnessedChoice.BGS.collect` |
| *combined value* | `OAI.WitnessedChoice.BGS.lift₂` |
| *comprehension term* | `OAI.WitnessedChoice.BGS.Term.comprehend` |
| *computed on a representative* | `Quotient.liftOn` |
| *conjunction* | `OAI.WitnessedChoice.BGS.Formula.and` |
| *disjunction* | `OAI.WitnessedChoice.BGS.Formula.or` |
| *ed* | `OAI.WitnessedSeparation.Symbol.Ed` |
| *empty function* | `Fin.elim0` |
| *empty hereditarily finite set* | `OAI.WitnessedChoice.BGS.emptyHF` |
| *empty set* | `EmptyCollection.emptyCollection` |
| *empty-set term* | `OAI.WitnessedChoice.BGS.Term.empty` |
| *equality formula* | `OAI.WitnessedChoice.BGS.Formula.equal` |
| *equivalence class* | `Quotient.mk` |
| *extensional equivalence of lists* | `Lists.instSetoidLists` |
| *false* | `Bool.false` |
| *finite structure* | `OAI.WitnessedChoice.BGS.FiniteInput` |
| *finite structure with* | `OAI.WitnessedChoice.BGS.FiniteInput.mk` |
| *finitely enumerated* | `Fintype` |
| *finiteness* | `OAI.WitnessedChoice.BGS.FiniteInput.finite` |
| *first component* | `Sigma.fst` |
| *first stabilizes* | `OAI.WitnessedChoice.BGS.FirstPath` |
| *floor* | `Nat.floor` |
| *formula* | `OAI.WitnessedChoice.BGS.Formula` |
| *formula value* | `OAI.WitnessedChoice.BGS.Formula.eval` |
| *free variables* | `OAI.WitnessedChoice.BGS.Formula.free` |
| *free variables of the term* | `OAI.WitnessedChoice.BGS.Term.free` |
| *full set* | `Finset.univ` |
| *has a value* | `Option.isSome` |
| *hereditarily finite object represented by* | `OAI.WitnessedSeparation.Hereditary.mk` |
| *hereditarily finite set* | `OAI.WitnessedSeparation.Hereditary.HF` |
| *hereditarily finite set with members* | `OAI.WitnessedSeparation.Hereditary.ofFinset` |
| *image* | `Finset.image` |
| *input mk* | `OAI.WitnessedSeparation.Input.mk` |
| *insert* | `Insert.insert` |
| *integers modulo* | `ZMod` |
| *interpretation* | `OAI.WitnessedSeparation.Input.rel` |
| *is CPT* | `OAI.WitnessedChoice.BGS.Sentence.isCPT` |
| *iteration loop* | `OAI.WitnessedChoice.BGS.iterationLoop` |
| *iteration term* | `OAI.WitnessedChoice.BGS.Term.iterate` |
| *list of elements* | `Finset.toList` |
| *members* | `OAI.WitnessedSeparation.Hereditary.elements` |
| *members of a representative* | `OAI.WitnessedSeparation.Hereditary.rawElements` |
| *model class* | `OAI.WitnessedChoice.BGS.Sentence.TrueModels` |
| *negation* | `OAI.WitnessedChoice.BGS.Formula.neg` |
| *nested list* | `Lists` |
| *nested list of* | `Lists.ofList` |
| *none* | `Option.none` |
| *nonempty* | `Finset.Nonempty` |
| *optional application* | `Option.bind` |
| *ordered pair* | `OAI.WitnessedSeparation.Hereditary.pair` |
| *ordinary iteration* | `OAI.WitnessedChoice.BGS.ordinaryIteration` |
| *pair set* | `OAI.WitnessedSeparation.Hereditary.double` |
| *pair term* | `OAI.WitnessedChoice.BGS.Term.pair` |
| *partial value* | `OAI.WitnessedChoice.BGS.Result` |
| *permutation graph* | `OAI.WitnessedChoice.BGS.permutationGraph` |
| *permutation group* | `Equiv.Perm` |
| *polynomial* | `Polynomial` |
| *polynomial bound* | `OAI.WitnessedChoice.BGS.Sentence.polynomial` |
| *prepend entry* | `Fin.cons` |
| *quotient* | `Quotient` |
| *relation atom* | `OAI.WitnessedChoice.BGS.Formula.input` |
| *relation on hereditarily finite sets* | `OAI.WitnessedChoice.BGS.inputHF` |
| *relation symbol* | `OAI.WitnessedSeparation.Symbol` |
| *relational structure* | `OAI.WitnessedSeparation.Input` |
| *relations* | `OAI.WitnessedChoice.BGS.FiniteInput.input` |
| *representative* | `Quotient.out` |
| *resource bound* | `OAI.WitnessedChoice.BGS.resource` |
| *scalar* | `OAI.WitnessedSeparation.Scalar` |
| *sentence* | `OAI.WitnessedChoice.BGS.Sentence` |
| *sentence mk* | `OAI.WitnessedChoice.BGS.Sentence.mk` |
| *sentence value* | `OAI.WitnessedChoice.BGS.Sentence.eval` |
| *set flag* | `OAI.WitnessedSeparation.Hereditary.isSet` |
| *shifted down* | `OAI.WitnessedChoice.BGS.dropFree` |
| *singleton* | `OAI.WitnessedSeparation.Hereditary.singleton` |
| *some* | `Option.some` |
| *strict gain of witnessed symmetric choice* | `OAI.WitnessedChoice.BGS.MainStatement` |
| *stutter-free* | `OAI.WitnessedChoice.BGS.StrictPrefix` |
| *successor* | `Fin.succ` |
| *term* | `OAI.WitnessedChoice.BGS.Term` |
| *term value* | `OAI.WitnessedChoice.BGS.Term.eval` |
| *transitive closure including itself* | `OAI.WitnessedSeparation.Hereditary.closure` |
| *transitive closure set* | `OAI.WitnessedChoice.BGS.TC` |
| *true* | `Bool.true` |
| *underlying formula* | `OAI.WitnessedChoice.BGS.Sentence.formula` |
| *union of members* | `OAI.WitnessedChoice.BGS.unionHF` |
| *union over* | `Finset.biUnion` |
| *union term* | `OAI.WitnessedChoice.BGS.Term.union` |
| *unique member* | `OAI.WitnessedChoice.BGS.uniqueHF` |
| *unique-member term* | `OAI.WitnessedChoice.BGS.Term.unique` |
| *universe* | `OAI.WitnessedChoice.BGS.FiniteInput.Carrier` |
| *variable term* | `OAI.WitnessedChoice.BGS.Term.var` |
| *von Neumann ordinal* | `OAI.WitnessedSeparation.Hereditary.ordinal` |
| *well-behaved within the bound* | `OAI.WitnessedChoice.BGS.GoodWSC` |
| *well-definedness of members* | `OAI.WitnessedSeparation.Hereditary.elements._proof_1` |
| *well-definedness of the set flag* | `OAI.WitnessedSeparation.Hereditary.isSet._proof_1` |
| *witnessed choice* | `OAI.WitnessedChoice.BGS.Formula.wsc` |
| *witnessed iteration* | `OAI.WitnessedChoice.BGS.witnessedIteration` |
| *witnessed-choice count* | `OAI.WitnessedChoice.BGS.Formula.wscCount` |
| *witnessed-choice count of the term* | `OAI.WitnessedChoice.BGS.Term.wscCount` |
| *witnesses history* | `OAI.WitnessedChoice.BGS.WitnessesHistory` |
