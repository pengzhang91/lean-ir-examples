# Glossary · Bin packing and unbounded configuration-LP gaps (result 118)

Definitions of the labels in [the BinPackingGap readings](../BinPackingGap.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let α be a type. Let parse be an element of *parser*(α).

### Setting B

Let I and C be types in universes u_1 and u_2, respectively. Assume that C is *finitely enumerated*. Let a be a function from C and I to ℝ. Let d be a function from I to ℝ.

## *absolute additive approximation algorithm*

Let c ∈ ℕ. Let run be a function from lists of Booleans to optional elements of *candidate packing*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *packing result encoding*, run).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every *list of size fractions* r, if r is *well-formed*, then there is a *candidate packing* p such that run(*instance encoding*(r)) = *some*(p) and p is a *feasible packing* of r and *number of bins*(p) ≤ *optimum number of bins*(*instance of*(r)) + c.

Together, these make the element of *absolute additive approximation algorithm*(c) whose *run* is run and whose *algorithm computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L328) · `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm`

## *an NP-hard packing gap*

Let c ∈ ℕ.

By definition, c is *an NP-hard packing gap* if and only if the following holds.

Let L be a *binary language*.

Suppose that L is *in NP*.

Then *gap reduction*(c, L) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L351) · `OAI.BinPackingGap.PackingGapNPHard`

## *bin list*

*bin list* is a field of *candidate packing*: the entry of *candidate packing* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L234) · `OAI.BinPackingGap.RawPacking.assignments` · field of `OAI.BinPackingGap.RawPacking`

## *bin packing instance*

Let n ∈ ℕ. Let size be a function from {0, …, n − 1} to ℚ.

Suppose that 0 < size(i) for every i ∈ {0, …, n − 1}. Suppose that size(i) ≤ 1 for every i ∈ {0, …, n − 1}.

Together, these make the *bin packing instance* whose *number of items* is n and whose *item size* is size.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L72) · `OAI.BinPackingGap.Instance`

## *candidate packing*

Let bins ∈ ℕ. Let assignments be a list of natural numbers.

Together, these make the *candidate packing* whose *number of bins* is bins and whose *bin list* is assignments.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L232) · `OAI.BinPackingGap.RawPacking`

## *feasible packing*

Let r be a *list of size fractions*. Let p be a *candidate packing*. Let A = *bin list*(p).

By definition, p is a *feasible packing* of r if and only if the following holds.

All of the following hold:
- A has length *length*(r).
- j < *number of bins*(p) for every j ∈ A.
- *load*(r, A, j) ≤ 1 for every j < *number of bins*(p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L242) · `OAI.BinPackingGap.RawPacking.Feasible`

## *individual-copy configuration LP value*

Let I be a *bin packing instance*.

By definition, *individual-copy configuration LP value*(I) = *covering LP value*(*individual configuration matrix*(I), (the constant function 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L199) · `OAI.BinPackingGap.individualLP`

## *instance decoder*

By definition, *instance decoder* = *decode*(*instance parser*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L305) · `OAI.BinPackingGap.BinaryEncoding.decodeRawInstance`

## *instance encoding*

Let r be a *list of size fractions*.

By definition, *instance encoding*(r) = *list encoding*(*pair encoding*(*number encoding*, *number encoding*), r).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L290) · `OAI.BinPackingGap.BinaryEncoding.rawInstanceBits`

## *instance of*

Let r be a *list of size fractions*.

Suppose that r is *well-formed*.

By definition, *instance of*(r) = *bin packing instance with*(*length*(r), (i ↦ *fraction value*(*list entry*(r, i))), *proof 1*(r), *proof 2*(r)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L222) · `OAI.BinPackingGap.RawInstance.toInstance`

## *item size*

*item size* is a field of *bin packing instance*: the entry of *bin packing instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L74) · `OAI.BinPackingGap.Instance.size` · field of `OAI.BinPackingGap.Instance`

## *list of size fractions*

By definition, *lists of size fractions* are lists of pairs in ℕ × ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L208) · `OAI.BinPackingGap.RawInstance`

## *number of bins*

*number of bins* is a field of *candidate packing*: the entry of *candidate packing* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L233) · `OAI.BinPackingGap.RawPacking.bins` · field of `OAI.BinPackingGap.RawPacking`

## *number of items*

*number of items* is a field of *bin packing instance*: the entry of *bin packing instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L73) · `OAI.BinPackingGap.Instance.n` · field of `OAI.BinPackingGap.Instance`

## *optimum number of bins*

Let I be a *bin packing instance*.

By definition, *optimum number of bins*(I) = *least witness*(*exists packing*(I)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L106) · `OAI.BinPackingGap.opt`

## *P equals NP*

By definition, *P equals NP* holds if and only if *class P* = *class NP*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L326) · `OAI.BinPackingGap.PEqualsNP`

## *run*

*run* is a field of *absolute additive approximation algorithm*: the entry of *absolute additive approximation algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L329) · `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.run` · field of `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm`

## *size-type configuration LP value*

Let I be a *bin packing instance*.

By definition, *size-type configuration LP value*(I) = *covering LP value*(*size-type configuration matrix*(I), (s ∈ *size type*(I) ↦ *multiplicity*(s))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L205) · `OAI.BinPackingGap.typeLP`

## *well-formed*

Let r be a *list of size fractions*.

By definition, r is *well-formed* if and only if the following holds.

Let q ∈ r.

Then 0 < (the first component of q) and (the first component of q) ≤ (the second component of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L214) · `OAI.BinPackingGap.RawInstance.Valid`

## *in NP*

Let language be a function from lists of Booleans to Prop.

By definition, language is *in NP* if and only if the following holds.

There is a *NP verifier* verifier, depending only on language, with the following property.

Let w be a list of Booleans.

Then language(w) if and only if verifier *accepts* w.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L37) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.InNP`

## *has finite stack alphabets*

Let M be a *multi-stack Turing machine*.

By definition, M *has finite stack alphabets* if and only if the following holds.

Let k be an element of *stack index*(M).

Then *stack alphabet*(M, k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L17) · `OAI.BinPackingGames.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet`

## *algorithm computation*

*algorithm computation* is a field of *absolute additive approximation algorithm*: the entry of *absolute additive approximation algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L330) · `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.computation` · field of `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm`

## *absolute additive algorithm mk*

*absolute additive algorithm mk* is the constructor of *absolute additive approximation algorithm*: the entry of *absolute additive approximation algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L328) · `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.mk` · constructor of `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm`

## *decode*

*Setting A.* Let w be a list of Booleans.

Then *decode*(parse, w) = *bind*(parse(w), (p ↦ ((*some*(b) if *is empty*(suffix) = *Boolean true*, and *none* otherwise), where p = (b, suffix)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L286) · `OAI.BinPackingGap.BinaryEncoding.decode`

## *list encoding*

Let α be a type. Let encode be a function from α to lists of Booleans.

All of the following hold:
- *list encoding*(encode, []) = [*Boolean false*].
- Let a be an element of α. Let rest be a word over α. Then *list encoding*(encode, *list with head*(a, rest)) = *list with head*(*Boolean true*, encode(a) ++ *list encoding*(encode, rest)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L255) · `OAI.BinPackingGap.BinaryEncoding.listBits`

## *number encoding*

By definition, *number encoding* = *framed number encoding*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L251) · `OAI.BinPackingGap.BinaryEncoding.natBits`

## *packing result encoding*

Let p be an optional element of *candidate packing*.

By definition, *packing result encoding*(p) = *option encoding*(*packing encoding*, p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L298) · `OAI.BinPackingGap.BinaryEncoding.packingResultBits`

## *pair encoding*

Let α and β be types. Let ea be a function from α to lists of Booleans. Let eb be a function from β to lists of Booleans. Let p be a pair in α × β.

By definition, *pair encoding*(ea, eb, p) = ea((the first component of p)) ++ eb((the second component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L259) · `OAI.BinPackingGap.BinaryEncoding.pairBits`

## *instance parser*

By definition, *instance parser* = *list parser*(*pair parser*(*number parser*, *number parser*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L303) · `OAI.BinPackingGap.BinaryEncoding.parseRawInstance`

## *binary language*

By definition, *binary languages* are functions from lists of Booleans to Prop.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L313) · `OAI.BinPackingGap.BitLanguage`

## *class NP*

By definition, *class NP* = (the set of *binary languages* L such that L is *in NP*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L324) · `OAI.BinPackingGap.ClassNP`

## *class P*

By definition, *class P* = (the set of *binary languages* L such that L is *in P*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L322) · `OAI.BinPackingGap.ClassP`

## *covering LP value*

*Setting B.*

By definition, *covering LP value*(a, d) = the *infimum* of *set of cover weights*(a, d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L191) · `OAI.BinPackingGap.FractionalCover.value`

## *bin packing instance with*

*bin packing instance with* is the constructor of *bin packing instance*: the entry of *bin packing instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L72) · `OAI.BinPackingGap.Instance.mk` · constructor of `OAI.BinPackingGap.Instance`

## *size type*

Let I be a *bin packing instance*.

By definition, elements of *size type*(I) are members of *image*(*item size*(I), *full set*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L116) · `OAI.BinPackingGap.NumericalSize`

## *multiplicity*

Let I be a *bin packing instance*. Let s be an element of *size type*(I).

By definition, *multiplicity*(s) = (the number of elements i of *item*(I) such that *item size*(I, i) = *underlying element*(s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L130) · `OAI.BinPackingGap.NumericalSize.multiplicity`

## *gap reduction*

Let c ∈ ℕ. Let L be a *binary language*. Let reduce be a function from lists of Booleans to *reduction output*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *reduction output encoding*, reduce).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that (the second component of reduce(x)) is *well-formed* for every list x of Booleans. Suppose that (the second component of reduce(x)) has length 5 · (the first component of reduce(x)) for every list x of Booleans. Suppose that for every list x of Booleans, 1 / 6 < *item size*(*instance of*((the second component of reduce(x))), i) for every i ∈ {0, …, *number of items*(*instance of*((the second component of reduce(x)))) − 1}. Suppose that for every list x of Booleans, if L(x), then *instance of*((the second component of reduce(x))) *fits into* (the first component of reduce(x)) bins. Suppose that for every list x of Booleans, if L(x) does not hold, then it is not the case that *instance of*((the second component of reduce(x))) *fits into* (the first component of reduce(x)) + c bins.

Together, these make the element of *gap reduction*(c, L) whose *reduce* is reduce and whose *reduction computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L337) · `OAI.BinPackingGap.PackingGapReduction`

## *fraction value*

Let q be a pair in ℕ × ℕ.

By definition, *fraction value*(q) = (the first component of q) / (the second component of q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L217) · `OAI.BinPackingGap.RawInstance.ratValue`

## *load*

Let r be a *list of size fractions*. Let a be a list of natural numbers. Let j ∈ ℕ.

By definition, *load*(r, a, j) = *sum of entries*((the list of (*fraction value*((the first component of qa)) if (the second component of qa) = j, and 0 otherwise) for the entries qa of *entrywise pairing*(r, a))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L238) · `OAI.BinPackingGap.RawPacking.load`

## *raw packing mk*

*raw packing mk* is the constructor of *candidate packing*: the entry of *candidate packing* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L232) · `OAI.BinPackingGap.RawPacking.mk` · constructor of `OAI.BinPackingGap.RawPacking`

## *exists packing*

Let I be a *bin packing instance*.

Then there is b ∈ ℕ such that I *fits into* b bins.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L103) · `OAI.BinPackingGap.exists_packing`

## *individual configuration matrix*

Let I be a *bin packing instance*. Let H be an element of *individual configuration*(I). Let i be an element of *item*(I).

By definition, *individual configuration matrix*(I, H, i) = (1 if i ∈ *underlying element*(H), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L196) · `OAI.BinPackingGap.individualMatrix`

## *size-type configuration matrix*

Let I be a *bin packing instance*. Let c be an element of *size-type configuration*(I). Let s be an element of *size type*(I).

By definition, *size-type configuration matrix*(I, c, s) = *underlying element*(c, s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L202) · `OAI.BinPackingGap.typeMatrix`

## *framed number encoding*

Let name ∈ ℕ.

By definition, *framed number encoding*(name) = *framed bits*(the *binary digits* of name).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L59) · `OAI.BinPackingCompleteness.BinaryEncoding.nameBits`

## *NP verifier*

Let witnessBound be a *polynomial* over ℕ. Let verify be a function from (List Bool) × (List Bool) to Bool. Let computation be an element of *polynomial-time Turing computation*(*witness pair encoding*, (bit ↦ [bit]), verify). Let finiteAlphabet be a function assigning to each element k of *stack index*(the *underlying machine* of (the *computation data* of computation)) an element of *finitely enumerated*(*stack alphabet*(the *underlying machine* of (the *computation data* of computation), k)).

Together, these make the *NP verifier* whose *witness bound* is witnessBound, whose *verify* is verify, whose *verifier computation* is computation and whose *finiteness of stack alphabets* is finiteAlphabet.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L26) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *accepts*

Let verifier be a *NP verifier*. Let w be a list of Booleans.

By definition, verifier *accepts* w if and only if the following holds.

There is a list witness of Booleans such that *length*(witness) ≤ (the value of *witness bound*(verifier) at *length*(w)) and *verify*(verifier, (w, witness)) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L32) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.Accepts`

## *parser*

Let α be a type.

By definition, elements of *parser*(α) are functions from lists of Booleans to optional elements of (α × (List Bool)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L266) · `OAI.BinPackingGap.BinaryEncoding.Parser`

## *option encoding*

Let α be a type. Let encode be a function from α to lists of Booleans.

All of the following hold:
- *option encoding*(encode, *none*) = [*Boolean false*].
- *option encoding*(encode, *some*(a)) = *list with head*(*Boolean true*, encode(a)) for every element a of α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L262) · `OAI.BinPackingGap.BinaryEncoding.optionBits`

## *list parser*

*Setting A.* Let w be a list of Booleans.

By definition, *list parser*(parse, w) = *list parser with fuel*(parse, *length*(w), w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L283) · `OAI.BinPackingGap.BinaryEncoding.parseList`

## *number parser*

By definition, *number parser* = *framed number parser*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L253) · `OAI.BinPackingGap.BinaryEncoding.parseNat`

## *pair parser*

Let α and β be types. Let pa be an element of *parser*(α). Let pb be an element of *parser*(β). Let w be a list of Booleans.

Then *pair parser*(pa, pb, w) = *bind*(pa(w), (p ↦ (*bind*(pb(suffix), (p_1 ↦ (*returned value*(((b, b_1), suffix_1)), where p_1 = (b_1, suffix_1)))), where p = (b, suffix)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L268) · `OAI.BinPackingGap.BinaryEncoding.parsePair`

## *packing encoding*

Let p be a *candidate packing*.

By definition, *packing encoding*(p) = *number encoding*(*number of bins*(p)) ++ *assignment encoding*(*bin list*(p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L295) · `OAI.BinPackingGap.BinaryEncoding.rawPackingBits`

## *reduction output encoding*

Let out be a *reduction output*.

By definition, *reduction output encoding*(out) = *number encoding*((the first component of out)) ++ *instance encoding*((the second component of out)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L300) · `OAI.BinPackingGap.BinaryEncoding.rawReductionOutputBits`

## *set of cover weights*

*Setting B.*

By definition, *set of cover weights*(a, d) = {v ∈ ℝ : there is a function w from C to ℝ such that w is a *fractional cover* for a and d and *total weight*(w) = v}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L188) · `OAI.BinPackingGap.FractionalCover.objectiveSet`

## *fits into*

Let I be a *bin packing instance*. Let b ∈ ℕ.

By definition, I *fits into* b bins if and only if *packing*(I, b) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L88) · `OAI.BinPackingGap.HasPacking`

## *in P*

Let L be a *binary language*.

By definition, L is *in P* if and only if the following holds.

There are a function decider from lists of Booleans to Bool and an element computation of *polynomial-time Turing computation*(*identity*, (b ↦ [b]), decider) with the following properties:
- the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*.
- Let x be a list of Booleans. Then L(x) if and only if decider(x) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L315) · `OAI.BinPackingGap.InP`

## *individual configuration*

Let I be a *bin packing instance*.

By definition, elements of *individual configuration*(I) are members of (the set of finite sets H of elements of *item*(I) such that (the sum of *item size*(I, i) over all i ∈ H) ≤ 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L110) · `OAI.BinPackingGap.IndividualConfiguration`

## *item*

Let I be a *bin packing instance*.

By definition, elements of *item*(I) are elements of {0, …, *number of items*(I) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L80) · `OAI.BinPackingGap.Instance.Item`

## *reduction computation*

*reduction computation* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L339) · `OAI.BinPackingGap.PackingGapReduction.computation` · field of `OAI.BinPackingGap.PackingGapReduction`

## *packing gap reduction mk*

*packing gap reduction mk* is the constructor of *gap reduction*: the entry of *gap reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L337) · `OAI.BinPackingGap.PackingGapReduction.mk` · constructor of `OAI.BinPackingGap.PackingGapReduction`

## *reduce*

*reduce* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L338) · `OAI.BinPackingGap.PackingGapReduction.reduce` · field of `OAI.BinPackingGap.PackingGapReduction`

## *reduction output*

By definition, *reduction outputs* are pairs in ℕ × *list of size fractions*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L210) · `OAI.BinPackingGap.RawReductionOutput`

## *size-type configuration*

Let I be a *bin packing instance*.

By definition, elements of *size-type configuration*(I) are members of (the set of functions c from *size type*(I) to ℕ such that (the sum of (*underlying element*(s) · (c(s) : ℚ)) over all elements s of *size type*(I)) ≤ 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L141) · `OAI.BinPackingGap.TypeConfiguration`

## *framed bits*

All of the following hold:
- *framed bits*([]) = [*Boolean false*].
- Let b be a Boolean. Let bits be a list of Booleans. Then *framed bits*(*list with head*(b, bits)) = *list with head*(*Boolean true*, *list with head*(b, *framed bits*(bits))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L48) · `OAI.BinPackingCompleteness.BinaryEncoding.frame`

## *framed number parser*

Let w be a list of Booleans.

Then *framed number parser*(w) = *bind*(*framed bits parser*(w), (p ↦ ((*some*((*little-endian value of bits*(bits), trailing)) if bits = the *binary digits* of *little-endian value of bits*(bits), and *none* otherwise), where p = (bits, trailing)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L61) · `OAI.BinPackingCompleteness.BinaryEncoding.parseName`

## *verifier computation*

*verifier computation* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L29) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.computation` · field of `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *finiteness of stack alphabets*

*finiteness of stack alphabets* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L30) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.finiteAlphabet` · field of `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *NP verifier mk*

*NP verifier mk* is the constructor of *NP verifier*: the entry of *NP verifier* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L26) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.mk` · constructor of `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *verify*

*verify* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L28) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.verify` · field of `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *witness bound*

*witness bound* is a field of *NP verifier*: the entry of *NP verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L27) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.witnessBound` · field of `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier`

## *witness pair encoding*

Let w be a pair in (List Bool) × (List Bool).

By definition, *witness pair encoding*(w) = (*unary length code*(*length*((the first component of w))) ++ (the first component of w)) ++ (the second component of w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L23) · `OAI.BinPackingGames.Foundations.Complexity.CookLevin.pairBits`

## *assignment encoding*

Let a be a list of natural numbers.

By definition, *assignment encoding*(a) = *list encoding*(*number encoding*, a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L293) · `OAI.BinPackingGap.BinaryEncoding.assignmentBits`

## *list parser with fuel*

*Setting A.*

All of the following hold:
- *list parser with fuel*(parse, 0, l) = *none* for every list l of Booleans.
- *list parser with fuel*(parse, n + 1, []) = *none* for every n ∈ ℕ.
- Let n ∈ ℕ. Let rest be a list of Booleans. Then *list parser with fuel*(parse, n + 1, *list with head*(*Boolean false*, rest)) = *some*(([], rest)).
- Let fuel ∈ ℕ. Let rest be a list of Booleans. Then *list parser with fuel*(parse, fuel + 1, *list with head*(*Boolean true*, rest)) = *bind*(parse(rest), (p ↦ (*bind*(*list parser with fuel*(parse, fuel, suffix), (p_1 ↦ (*returned value*((*list with head*(b, as), suffix_1)), where p_1 = (as, suffix_1)))), where p = (b, suffix)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L274) · `OAI.BinPackingGap.BinaryEncoding.parseListAux`

## *fractional cover*

*Setting B.* Let w be a function from C to ℝ.

By definition, w is a *fractional cover* for a and d if and only if the following holds.

All of the following hold:
- 0 ≤ w(c) for every element c of C.
- d(i) ≤ (the sum of (a(c, i) · w(c)) over all elements c of C) for every element i of I.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L183) · `OAI.BinPackingGap.FractionalCover.Feasible`

## *total weight*

Let C be a finite type. Let w be a function from C to ℝ.

By definition, *total weight*(w) = (the sum of w(c) over all elements c of C).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L186) · `OAI.BinPackingGap.FractionalCover.objective`

## *packing*

Let I be a *bin packing instance*. Let b ∈ ℕ. Let assignment be a function from *item*(I) to {0, …, b − 1}.

Suppose that (the sum of (*item size*(I, i) if assignment(i) = j, and 0 otherwise) over all elements i of *item*(I)) ≤ 1 for every j ∈ {0, …, b − 1}.

Together, these make the element of *packing*(I, b) whose *assignment* is assignment.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L84) · `OAI.BinPackingGap.Packing`

## *little-endian value of bits*

All of the following hold:
- *little-endian value of bits*([]) = 0.
- Let b be a Boolean. Let bits be a list of Booleans. Then *little-endian value of bits*(*list with head*(b, bits)) = *bit appended to*(b, *little-endian value of bits*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L44) · `OAI.BinPackingCompleteness.BinaryEncoding.bitsValue`

## *framed bits parser*

All of the following hold:
- *framed bits parser*(*list with head*(*Boolean false*, rest)) = *some*(([], rest)) for every list rest of Booleans.
- Let b be a Boolean. Let rest be a list of Booleans. Then *framed bits parser*(*list with head*(*Boolean true*, *list with head*(b, rest))) = *bind*(*framed bits parser*(rest), (p ↦ (*returned value*((*list with head*(b, bits), trailing)), where p = (bits, trailing)))).
- Let l be a list of Booleans. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Then *framed bits parser*(l) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L52) · `OAI.BinPackingCompleteness.BinaryEncoding.parseFrame`

## *unary length code*

Let n ∈ ℕ.

By definition, *unary length code*(n) = *constant list*(n, *Boolean true*) ++ [*Boolean false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L9) · `OAI.BinPackingGames.Foundations.Complexity.encodeWord`

## *assignment*

*assignment* is a field of *packing*: the entry of *packing* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L85) · `OAI.BinPackingGap.Packing.assignment` · field of `OAI.BinPackingGap.Packing`

## *packing mk*

*packing mk* is the constructor of *packing*: the entry of *packing* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L84) · `OAI.BinPackingGap.Packing.mk` · constructor of `OAI.BinPackingGap.Packing`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *NP verifier* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier` |
| *NP verifier mk* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.mk` |
| *P equals NP* | `OAI.BinPackingGap.PEqualsNP` |
| *absolute additive algorithm mk* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.mk` |
| *absolute additive approximation algorithm* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm` |
| *accepts* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.Accepts` |
| *algorithm computation* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.computation` |
| *an NP-hard packing gap* | `OAI.BinPackingGap.PackingGapNPHard` |
| *assignment* | `OAI.BinPackingGap.Packing.assignment` |
| *assignment encoding* | `OAI.BinPackingGap.BinaryEncoding.assignmentBits` |
| *bin list* | `OAI.BinPackingGap.RawPacking.assignments` |
| *bin packing instance* | `OAI.BinPackingGap.Instance` |
| *bin packing instance with* | `OAI.BinPackingGap.Instance.mk` |
| *binary digits* | `Nat.bits` |
| *binary language* | `OAI.BinPackingGap.BitLanguage` |
| *bind* | `Bind.bind` |
| *bit appended to* | `Nat.bit` |
| *candidate packing* | `OAI.BinPackingGap.RawPacking` |
| *class NP* | `OAI.BinPackingGap.ClassNP` |
| *class P* | `OAI.BinPackingGap.ClassP` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *constant list* | `List.replicate` |
| *covering LP value* | `OAI.BinPackingGap.FractionalCover.value` |
| *decode* | `OAI.BinPackingGap.BinaryEncoding.decode` |
| *entrywise pairing* | `List.zip` |
| *exists packing* | `OAI.BinPackingGap.exists_packing` |
| *false* | `False` |
| *feasible packing* | `OAI.BinPackingGap.RawPacking.Feasible` |
| *finite* | `Finite` |
| *finitely enumerated* | `Fintype` |
| *finiteness of stack alphabets* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.finiteAlphabet` |
| *fits into* | `OAI.BinPackingGap.HasPacking` |
| *fraction value* | `OAI.BinPackingGap.RawInstance.ratValue` |
| *fractional cover* | `OAI.BinPackingGap.FractionalCover.Feasible` |
| *framed bits* | `OAI.BinPackingCompleteness.BinaryEncoding.frame` |
| *framed bits parser* | `OAI.BinPackingCompleteness.BinaryEncoding.parseFrame` |
| *framed number encoding* | `OAI.BinPackingCompleteness.BinaryEncoding.nameBits` |
| *framed number parser* | `OAI.BinPackingCompleteness.BinaryEncoding.parseName` |
| *full set* | `Finset.univ` |
| *gap reduction* | `OAI.BinPackingGap.PackingGapReduction` |
| *has finite stack alphabets* | `OAI.BinPackingGames.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet` |
| *identity* | `id` |
| *image* | `Finset.image` |
| *in NP* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.InNP` |
| *in P* | `OAI.BinPackingGap.InP` |
| *individual configuration* | `OAI.BinPackingGap.IndividualConfiguration` |
| *individual configuration matrix* | `OAI.BinPackingGap.individualMatrix` |
| *individual-copy configuration LP value* | `OAI.BinPackingGap.individualLP` |
| *infimum* | `InfSet.sInf` |
| *instance decoder* | `OAI.BinPackingGap.BinaryEncoding.decodeRawInstance` |
| *instance encoding* | `OAI.BinPackingGap.BinaryEncoding.rawInstanceBits` |
| *instance of* | `OAI.BinPackingGap.RawInstance.toInstance` |
| *instance parser* | `OAI.BinPackingGap.BinaryEncoding.parseRawInstance` |
| *is empty* | `List.isEmpty` |
| *item* | `OAI.BinPackingGap.Instance.Item` |
| *item size* | `OAI.BinPackingGap.Instance.size` |
| *least witness* | `Nat.find` |
| *length* | `List.length` |
| *list encoding* | `OAI.BinPackingGap.BinaryEncoding.listBits` |
| *list entry* | `List.get` |
| *list of size fractions* | `OAI.BinPackingGap.RawInstance` |
| *list parser* | `OAI.BinPackingGap.BinaryEncoding.parseList` |
| *list parser with fuel* | `OAI.BinPackingGap.BinaryEncoding.parseListAux` |
| *list with head* | `List.cons` |
| *little-endian value of bits* | `OAI.BinPackingCompleteness.BinaryEncoding.bitsValue` |
| *load* | `OAI.BinPackingGap.RawPacking.load` |
| *multi-stack Turing machine* | `Turing.FinTM2` |
| *multiplicity* | `OAI.BinPackingGap.NumericalSize.multiplicity` |
| *none* | `Option.none` |
| *nonempty* | `Nonempty` |
| *number encoding* | `OAI.BinPackingGap.BinaryEncoding.natBits` |
| *number of bins* | `OAI.BinPackingGap.RawPacking.bins` |
| *number of items* | `OAI.BinPackingGap.Instance.n` |
| *number parser* | `OAI.BinPackingGap.BinaryEncoding.parseNat` |
| *optimum number of bins* | `OAI.BinPackingGap.opt` |
| *option encoding* | `OAI.BinPackingGap.BinaryEncoding.optionBits` |
| *packing* | `OAI.BinPackingGap.Packing` |
| *packing encoding* | `OAI.BinPackingGap.BinaryEncoding.rawPackingBits` |
| *packing gap reduction mk* | `OAI.BinPackingGap.PackingGapReduction.mk` |
| *packing mk* | `OAI.BinPackingGap.Packing.mk` |
| *packing result encoding* | `OAI.BinPackingGap.BinaryEncoding.packingResultBits` |
| *pair encoding* | `OAI.BinPackingGap.BinaryEncoding.pairBits` |
| *pair parser* | `OAI.BinPackingGap.BinaryEncoding.parsePair` |
| *parser* | `OAI.BinPackingGap.BinaryEncoding.Parser` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *proof 1* | `OAI.BinPackingGap.RawInstance.toInstance._proof_1` |
| *proof 2* | `OAI.BinPackingGap.RawInstance.toInstance._proof_2` |
| *raw packing mk* | `OAI.BinPackingGap.RawPacking.mk` |
| *reduce* | `OAI.BinPackingGap.PackingGapReduction.reduce` |
| *reduction computation* | `OAI.BinPackingGap.PackingGapReduction.computation` |
| *reduction output* | `OAI.BinPackingGap.RawReductionOutput` |
| *reduction output encoding* | `OAI.BinPackingGap.BinaryEncoding.rawReductionOutputBits` |
| *returned value* | `Pure.pure` |
| *run* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.run` |
| *set of cover weights* | `OAI.BinPackingGap.FractionalCover.objectiveSet` |
| *size type* | `OAI.BinPackingGap.NumericalSize` |
| *size-type configuration* | `OAI.BinPackingGap.TypeConfiguration` |
| *size-type configuration LP value* | `OAI.BinPackingGap.typeLP` |
| *size-type configuration matrix* | `OAI.BinPackingGap.typeMatrix` |
| *some* | `Option.some` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *sum of entries* | `List.sum` |
| *total weight* | `OAI.BinPackingGap.FractionalCover.objective` |
| *unary length code* | `OAI.BinPackingGames.Foundations.Complexity.encodeWord` |
| *underlying element* | `Subtype.val` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *verifier computation* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.computation` |
| *verify* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.verify` |
| *well-formed* | `OAI.BinPackingGap.RawInstance.Valid` |
| *witness bound* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.NPVerifier.witnessBound` |
| *witness pair encoding* | `OAI.BinPackingGames.Foundations.Complexity.CookLevin.pairBits` |
