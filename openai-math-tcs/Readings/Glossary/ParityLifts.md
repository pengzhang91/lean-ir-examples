# Glossary · The computational complexity of Weisfeiler–Leman refinement (result 133)

Definitions of the labels in [the ParityLifts readings](../ParityLifts.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let t ∈ ℕ. Let C be an element of *choice system*(t).

### Setting B

Let V and W be finite types. Let G be an element of *simple graph*(V). Let H be an element of *simple graph*(W).

### Setting C

Let V be a finite type. Let G be an element of *simple graph*(V). Let k ∈ ℕ. Let x be a function from {0, …, k − 1} to V.

## *parity-lift characterization*

By definition, *parity-lift characterization* holds if and only if the following holds.

Let k ≥ 4. Let c be a *replacement convention*. Let B = *bag parameter*(c, k). Let D = *detection round*(c). Let C be an element of *choice system*(B). Let Z = *zero lift*(C). Let S = *star lift*(C). Let T = *template*(B). Let G = *base graph*(C). Let τ = *base projection*(C). Let V₀ = *lift vertex set*(T, G, τ, (the constant function 0)). Let V₁ = *lift vertex set*(T, G, τ, *star parity*(B)).

All of the following hold:
- (the number of elements of V₀) = (the number of elements of V₁).
- Let A ≥ 1. Suppose that C has *domains and label sets of size at most* A. Then (the number of elements of V₀) ≤ A · *order factor*(B).
- Z and S are *Weisfeiler-Leman equivalent* under c in dimension k if and only if (C does not *have a successful compatible choice*).
- Z and S are *pure Weisfeiler-Leman equivalent* under c in dimension k if and only if (C does not *have a successful compatible choice*).
- Suppose that C *has a successful compatible choice*. Then (it is not the case that Z and S have the *same color histogram* under c in dimension k at round D) and it is not the case that Z and S have the *same pure color histogram* under c in dimension k at round D.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L190) · `OAI.ParityWL.ParityReductionStatement`

## *choice system*

Let t ∈ ℕ. Let Domain be a function from {0, …, t − 1} to Type. Let domainFintype be a function assigning to each i ∈ {0, …, t − 1} an element of *finitely enumerated*(Domain(i)). Let Label be a function from *increasing index pair*(t) to Type. Let labelFintype be a function assigning to each element p of *increasing index pair*(t) an element of *finitely enumerated*(Label(p)). Let leftLabel be a function assigning to each element p of *increasing index pair*(t) a function from Domain((the first component of (p : ({0, …, t − 1} × {0, …, t − 1})))) to Label(p). Let rightLabel be a function assigning to each element p of *increasing index pair*(t) a function from Domain((the second component of (p : ({0, …, t − 1} × {0, …, t − 1})))) to Label(p).

Together, these make the element of *choice system*(t) whose *domain* is Domain, whose *domain enumeration* is domainFintype, whose *label set* is Label, whose *label set enumeration* is labelFintype, whose *left label* is leftLabel and whose *right label* is rightLabel.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L17) · `OAI.ParityWL.ChoiceSystem`

## *domains and label sets of size at most*

*Setting A.* Let A ∈ ℕ.

By definition, C has *domains and label sets of size at most* A if and only if the following holds.

All of the following hold:
- (the number of elements of *domain*(C, i)) ≤ A for every i ∈ {0, …, t − 1}.
- (the number of elements of *label set*(C, p)) ≤ A for every element p of *increasing index pair*(t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L31) · `OAI.ParityWL.ChoiceSystem.SizeAtMost`

## *has a successful compatible choice*

*Setting A.*

By definition, C *has a successful compatible choice* if and only if the following holds.

There is a function d assigning to each i ∈ {0, …, t − 1} an element of *domain*(C, i), depending only on t and C, with the following property.

Let p be an element of *increasing index pair*(t).

Then *left label*(C, p, d((the first component of (p : ({0, …, t − 1} × {0, …, t − 1}))))) = *right label*(C, p, d((the second component of (p : ({0, …, t − 1} × {0, …, t − 1}))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L27) · `OAI.ParityWL.ChoiceSystem.Successful`

## *replacement convention*

All of the following hold:
- x ∈ [*joint convention*, *separate convention*] for every *replacement convention* x.
- *joint convention* ≠ *separate convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L126) · `OAI.ParityWL.Convention`

## *lift vertex set*

Let A and V be types. Assume that A is *finitely enumerated*. Let T be an element of *simple graph*(A). Let G be an element of *simple graph*(V). Let τ be an element of *graph homomorphism*(G, T). Let b be a function from A to *bit*.

By definition, elements of *lift vertex set*(T, G, τ, b) are elements of *dependent pair*((u ↦ *parity assignment*(T, b, τ(u)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L101) · `OAI.ParityWL.LiftVertex`

## *pure Weisfeiler-Leman equivalent*

*Setting B.* Let c be a *replacement convention*. Let k ∈ ℕ.

By definition, G and H are *pure Weisfeiler-Leman equivalent* under c in dimension k if and only if the following holds.

Let r ∈ ℕ.

Then G and H have the *same pure color histogram* under c in dimension k at round r.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L186) · `OAI.ParityWL.PureWLEquivalent`

## *Weisfeiler-Leman equivalent*

*Setting B.* Let c be a *replacement convention*. Let k ∈ ℕ.

By definition, G and H are *Weisfeiler-Leman equivalent* under c in dimension k if and only if the following holds.

Let r ∈ ℕ.

Then G and H have the *same color histogram* under c in dimension k at round r.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L182) · `OAI.ParityWL.WLEquivalent`

## *bag parameter*

Let k ∈ ℕ.

Then *bag parameter*(*joint convention*, k) = k + 1 and *bag parameter*(*separate convention*, k) = k.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L129) · `OAI.ParityWL.bagParameter`

## *base graph*

*Setting A.*

By definition, *base graph*(C) = the *symmetrized graph* of *base arc*(C).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L70) · `OAI.ParityWL.baseGraph`

## *base projection*

*Setting A.*

By definition, *base projection*(C) = *relation homomorphism*(*vertex projection*, *base projection proof 1*(C)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L73) · `OAI.ParityWL.baseProjection`

## *detection round*

*detection round*(*joint convention*) = 2 and *detection round*(*separate convention*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L132) · `OAI.ParityWL.detectionRound`

## *order factor*

Let t ∈ ℕ.

By definition, *order factor*(t) = t · 2<sup>(t − 2)₊ + 3 · ((t − 1)₊ choose 2)</sup> + 12 · (t choose 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L134) · `OAI.ParityWL.orderFactor`

## *same color histogram*

*Setting B.* Let k and r be natural numbers.

All of the following hold:
- G and H have the *same color histogram* under *joint convention* in dimension k at round r if and only if *multiset image*(*joint-update color*(G, k, r), *underlying multiset*(*full set*)) = *multiset image*(*joint-update color*(H, k, r), *underlying multiset*(*full set*)).
- G and H have the *same color histogram* under *separate convention* in dimension k at round r if and only if *multiset image*(*separate-update color*(G, k, r), *underlying multiset*(*full set*)) = *multiset image*(*separate-update color*(H, k, r), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L164) · `OAI.ParityWL.sameHistogram`

## *same pure color histogram*

*Setting B.* Let S = *disjoint union*(G, H). Let k and r be natural numbers.

All of the following hold:
- G and H have the *same pure color histogram* under *joint convention* in dimension k at round r if and only if *multiset image*((x ↦ *joint-update color*(S, k, r, *left injection* ∘ x)), *underlying multiset*(*full set*)) = *multiset image*((x ↦ *joint-update color*(S, k, r, *right injection* ∘ x)), *underlying multiset*(*full set*)).
- G and H have the *same pure color histogram* under *separate convention* in dimension k at round r if and only if *multiset image*((x ↦ *separate-update color*(S, k, r, *left injection* ∘ x)), *underlying multiset*(*full set*)) = *multiset image*((x ↦ *separate-update color*(S, k, r, *right injection* ∘ x)), *underlying multiset*(*full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L172) · `OAI.ParityWL.samePureHistogram`

## *star lift*

*Setting A.*

By definition, *star lift*(C) = *lift graph*(*template*(t), *base graph*(C), *base projection*(C), *star parity*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L123) · `OAI.ParityWL.starLift`

## *star parity*

Let t ∈ ℕ. Let a be an element of *template vertex*(t).

By definition, *star parity*(t, a) = (1 if (there is i ∈ {0, …, t − 1} such that (i : ℕ) = 0 and a = *left injection*(i)), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L117) · `OAI.ParityWL.starParity`

## *template*

Let t ∈ ℕ.

By definition, *template*(t) = *simple graph with adjacency*(*adjacent in the template*, *template proof 1*(t), *proof 2*(t)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L43) · `OAI.ParityWL.template`

## *zero lift*

*Setting A.*

By definition, *zero lift*(C) = *lift graph*(*template*(t), *base graph*(C), *base projection*(C), (the constant function 0)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L120) · `OAI.ParityWL.zeroLift`

## *base arc*

*Setting A.*

All of the following hold:
- `main`: Let p be an element of *increasing index pair*(t). Let d be an element of *domain*(C, (the first component of (↑p : ({0, …, t − 1} × {0, …, t − 1})))). Let e be an element of *domain*(C, (the second component of (↑p : ({0, …, t − 1} × {0, …, t − 1})))). Suppose that *left label*(C, p, d) = *right label*(C, p, e). Then C has a *base arc* from *left injection*((the *dependent pair* whose *first component* is (the first component of (↑p : ({0, …, t − 1} × {0, …, t − 1}))) and whose *second component* is d)) to *left injection*((the *dependent pair* whose *first component* is (the second component of (↑p : ({0, …, t − 1} × {0, …, t − 1}))) and whose *second component* is e)).
- `left`: Let h be an element of *helper vertex set*(t). Let d be an element of *domain*(C, (the first component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1})))). Then C has a *base arc* from *right injection*((the *dependent pair* whose *first component* is h and whose *second component* is *left label*(C, (the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))), d))) to *left injection*((the *dependent pair* whose *first component* is (the first component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1}))) and whose *second component* is d)).
- `right`: Let h be an element of *helper vertex set*(t). Let e be an element of *domain*(C, (the second component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1})))). Then C has a *base arc* from *right injection*((the *dependent pair* whose *first component* is h and whose *second component* is *right label*(C, (the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))), e))) to *left injection*((the *dependent pair* whose *first component* is (the second component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1}))) and whose *second component* is e)).
- `third`: Let h be an element of *helper vertex set*(t). Let q be an element of *label set*(C, (the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1})))). Let f be an element of *domain*(C, (the second component of (↑h : (*increasing index pair*(t) × {0, …, t − 1})))). Then C has a *base arc* from *right injection*((the *dependent pair* whose *first component* is h and whose *second component* is q)) to *left injection*((the *dependent pair* whose *first component* is (the second component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) and whose *second component* is f)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L59) · `OAI.ParityWL.BaseArc`

## *bit*

By definition, *bits* are elements of *integers modulo*(2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L11) · `OAI.ParityWL.Bit`

## *domain*

*domain* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L18) · `OAI.ParityWL.ChoiceSystem.Domain` · field of `OAI.ParityWL.ChoiceSystem`

## *label set*

*label set* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L20) · `OAI.ParityWL.ChoiceSystem.Label` · field of `OAI.ParityWL.ChoiceSystem`

## *domain enumeration*

*domain enumeration* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L19) · `OAI.ParityWL.ChoiceSystem.domainFintype` · field of `OAI.ParityWL.ChoiceSystem`

## *label set enumeration*

*label set enumeration* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L21) · `OAI.ParityWL.ChoiceSystem.labelFintype` · field of `OAI.ParityWL.ChoiceSystem`

## *left label*

*left label* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L22) · `OAI.ParityWL.ChoiceSystem.leftLabel` · field of `OAI.ParityWL.ChoiceSystem`

## *mk*

*mk* is the constructor of *choice system*: the entry of *choice system* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L17) · `OAI.ParityWL.ChoiceSystem.mk` · constructor of `OAI.ParityWL.ChoiceSystem`

## *right label*

*right label* is a field of *choice system*: the entry of *choice system* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L23) · `OAI.ParityWL.ChoiceSystem.rightLabel` · field of `OAI.ParityWL.ChoiceSystem`

## *joint convention*

*joint convention* is a *replacement convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L126) · `OAI.ParityWL.Convention.joint` · constructor of `OAI.ParityWL.Convention`

## *separate convention*

*separate convention* is a *replacement convention*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L126) · `OAI.ParityWL.Convention.separate` · constructor of `OAI.ParityWL.Convention`

## *increasing index pair*

Let t ∈ ℕ.

By definition, elements of *increasing index pair*(t) are members of (the set of pairs p in {0, …, t − 1} × {0, …, t − 1} such that (the first component of p) < (the second component of p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L12) · `OAI.ParityWL.MainPair`

## *parity assignment*

Let A be a finite type. Let T be an element of *simple graph*(A). Let b be a function from A to *bit*. Let a be an element of A.

By definition, elements of *parity assignment*(T, b, a) are members of (the set of functions z from ↥*neighbor set*(T, a) to *bit* such that (the sum of z(v) over all members v of *neighbor set*(T, a)) = b(a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L92) · `OAI.ParityWL.Tag`

## *template vertex*

Let t ∈ ℕ.

By definition, elements of *template vertex*(t) are elements of {0, …, t − 1} ⊕ *helper vertex set*(t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L15) · `OAI.ParityWL.TemplateVertex`

## *vertex projection*

*Setting A.*

All of the following hold:
- *vertex projection*(*left injection*(x_1)) = *left injection*(the *first component* of x_1) for every element x_1 of *dependent pair*((i ↦ *domain*(C, i))).
- *vertex projection*(*right injection*(x_1)) = *right injection*(the *first component* of x_1) for every element x_1 of *dependent pair*((h ∈ *helper vertex set*(t) ↦ *label set*(C, (the first component of (h : (*increasing index pair*(t) × {0, …, t − 1})))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L55) · `OAI.ParityWL.baseType`

## *joint-update color*

*Setting C.*

All of the following hold:
- *joint-update color*(G, k, 0, x) = *atomic type*(G, x).
- *joint-update color*(G, k, r + 1, x) = (*joint-update color*(G, k, r, x), *multiset image*((y ↦ (i ↦ *joint-update color*(G, k, r, (x with i sent to y)))), *underlying multiset*(*full set*))) for every r ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L152) · `OAI.ParityWL.jointColor`

## *separate-update color*

*Setting C.*

All of the following hold:
- *separate-update color*(G, k, 0, x) = *atomic type*(G, x).
- *separate-update color*(G, k, r + 1, x) = (*separate-update color*(G, k, r, x), (i ↦ *multiset image*((y ↦ *separate-update color*(G, k, r, (x with i sent to y))), *underlying multiset*(*full set*)))) for every r ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L158) · `OAI.ParityWL.separateColor`

## *adjacent in the template*

Let t ∈ ℕ.

All of the following hold:
- Let i and j be elements of {0, …, t − 1}. Then *left injection*(i) and *left injection*(j) are *adjacent in the template* if and only if i ≠ j.
- Let i ∈ {0, …, t − 1}. Let h be an element of *helper vertex set*(t). Then *left injection*(i) and *right injection*(h) are *adjacent in the template* if and only if h is *incident* to i.
- Let h be an element of *helper vertex set*(t). Let i ∈ {0, …, t − 1}. Then *right injection*(h) and *left injection*(i) are *adjacent in the template* if and only if h is *incident* to i.
- Let val and val_1 be elements of *helper vertex set*(t). Then *right injection*(val) and *right injection*(val_1) are *adjacent in the template* if and only if *false* holds.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L37) · `OAI.ParityWL.templateAdj`

## *helper vertex set*

Let t ∈ ℕ.

By definition, elements of *helper vertex set*(t) are members of (the set of pairs q in *increasing index pair*(t) × {0, …, t − 1} such that (the second component of q) ≠ (the first component of (↑(the first component of q) : ({0, …, t − 1} × {0, …, t − 1}))) and (the second component of q) ≠ (the second component of (↑(the first component of q) : ({0, …, t − 1} × {0, …, t − 1})))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L13) · `OAI.ParityWL.Helper`

## *atomic type*

Let V be a type. Let G be an element of *simple graph*(V). Let k ∈ ℕ. Let x be a function from {0, …, k − 1} to V. Let i and j be elements of {0, …, k − 1}.

By definition, *atomic type*(G, x, i, j) = ((*Boolean true* if x(i) = x(j), and *Boolean false* otherwise), (*Boolean true* if x(i) and x(j) are *adjacent* in G, and *Boolean false* otherwise)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L147) · `OAI.ParityWL.atomicType`

## *incident*

Let t ∈ ℕ. Let h be an element of *helper vertex set*(t). Let i ∈ {0, …, t − 1}.

By definition, h is *incident* to i if and only if the following holds.

At least one of the following holds:
- i = (the first component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1}))).
- i = (the second component of (↑(the first component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))) : ({0, …, t − 1} × {0, …, t − 1}))) or i = (the second component of (↑h : (*increasing index pair*(t) × {0, …, t − 1}))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ParityLifts.lean#L34) · `OAI.ParityWL.helperIncident`

## Labels without a checked definition

- *lift graph* `OAI.ParityWL.liftGraph`: no reading yet (NotInline: No inline construction for ['exists', 'h', True, ['const', 'SimpleGraph.Adj', [['var', 'G', []], ['const', 'Sigma.fst', )

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *Weisfeiler-Leman equivalent* | `OAI.ParityWL.WLEquivalent` |
| *adjacent* | `SimpleGraph.Adj` |
| *adjacent in the template* | `OAI.ParityWL.templateAdj` |
| *atomic type* | `OAI.ParityWL.atomicType` |
| *bag parameter* | `OAI.ParityWL.bagParameter` |
| *base arc* | `OAI.ParityWL.BaseArc` |
| *base graph* | `OAI.ParityWL.baseGraph` |
| *base projection* | `OAI.ParityWL.baseProjection` |
| *base projection proof 1* | `OAI.ParityWL.baseProjection._proof_1` |
| *bit* | `OAI.ParityWL.Bit` |
| *choice system* | `OAI.ParityWL.ChoiceSystem` |
| *dependent pair* | `Sigma` |
| *detection round* | `OAI.ParityWL.detectionRound` |
| *disjoint union* | `SimpleGraph.sum` |
| *domain* | `OAI.ParityWL.ChoiceSystem.Domain` |
| *domain enumeration* | `OAI.ParityWL.ChoiceSystem.domainFintype` |
| *domains and label sets of size at most* | `OAI.ParityWL.ChoiceSystem.SizeAtMost` |
| *false* | `False` |
| *finitely enumerated* | `Fintype` |
| *first component* | `Sigma.fst` |
| *full set* | `Finset.univ` |
| *graph homomorphism* | `SimpleGraph.Hom` |
| *has a successful compatible choice* | `OAI.ParityWL.ChoiceSystem.Successful` |
| *helper vertex set* | `OAI.ParityWL.Helper` |
| *incident* | `OAI.ParityWL.helperIncident` |
| *increasing index pair* | `OAI.ParityWL.MainPair` |
| *integers modulo* | `ZMod` |
| *joint convention* | `OAI.ParityWL.Convention.joint` |
| *joint-update color* | `OAI.ParityWL.jointColor` |
| *label set* | `OAI.ParityWL.ChoiceSystem.Label` |
| *label set enumeration* | `OAI.ParityWL.ChoiceSystem.labelFintype` |
| *left injection* | `Sum.inl` |
| *left label* | `OAI.ParityWL.ChoiceSystem.leftLabel` |
| *lift graph* | `OAI.ParityWL.liftGraph` |
| *lift vertex set* | `OAI.ParityWL.LiftVertex` |
| *mk* | `OAI.ParityWL.ChoiceSystem.mk` |
| *multiset image* | `Multiset.map` |
| *neighbor set* | `SimpleGraph.neighborSet` |
| *order factor* | `OAI.ParityWL.orderFactor` |
| *parity assignment* | `OAI.ParityWL.Tag` |
| *parity-lift characterization* | `OAI.ParityWL.ParityReductionStatement` |
| *proof 2* | `OAI.ParityWL.template._proof_2` |
| *pure Weisfeiler-Leman equivalent* | `OAI.ParityWL.PureWLEquivalent` |
| *relation homomorphism* | `RelHom.mk` |
| *replacement convention* | `OAI.ParityWL.Convention` |
| *right injection* | `Sum.inr` |
| *right label* | `OAI.ParityWL.ChoiceSystem.rightLabel` |
| *same color histogram* | `OAI.ParityWL.sameHistogram` |
| *same pure color histogram* | `OAI.ParityWL.samePureHistogram` |
| *second component* | `Sigma.snd` |
| *separate convention* | `OAI.ParityWL.Convention.separate` |
| *separate-update color* | `OAI.ParityWL.separateColor` |
| *simple graph* | `SimpleGraph` |
| *simple graph with adjacency* | `SimpleGraph.mk` |
| *star lift* | `OAI.ParityWL.starLift` |
| *star parity* | `OAI.ParityWL.starParity` |
| *symmetrized graph* | `SimpleGraph.fromRel` |
| *template* | `OAI.ParityWL.template` |
| *template proof 1* | `OAI.ParityWL.template._proof_1` |
| *template vertex* | `OAI.ParityWL.TemplateVertex` |
| *underlying multiset* | `Finset.val` |
| *vertex projection* | `OAI.ParityWL.baseType` |
| *zero lift* | `OAI.ParityWL.zeroLift` |
