# Glossary · The sharp exponential scale of edit-distance distortion (result 099)

Definitions of the labels in [the FiniteCircle readings](../FiniteCircle.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let h ∈ ℕ. Let p be a sequence of sequences of natural numbers.

### Setting B

Let α and X be types in universes u and v, respectively. Let word be a function from X to words over α.

## *binary coding transfers*

Let a, C, δ and ε be real numbers.

By definition, constants a, C, δ and ε admit *binary coding transfers* if and only if the following holds.

Let α be a finite type.

Suppose that 2 ≤ (the number of elements of α).

All of the following hold:
- There are w ∈ ℕ and a function c from α and {0, …, w − 1} to Bool with the following property. c satisfies the *coding bounds* with constants a and C and c is *offset-local* with margin δ.
- There are w ∈ ℕ and a function c from α and {0, …, w − 1} to Bool with the following property. c satisfies the *coding bounds* with constants a and C and c is *anchor-local* with tolerance ε.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L91) · `OAI.FiniteCircle.TwoCodes`

## *edit distortion*

Let α be a type. Let d ∈ ℕ.

By definition, *edit distortion*(α, d) = the *least ℓ₁ distortion* of (x ∈ *bounded-length word*(α, d) ↦ (x : (List α))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L43) · `OAI.FiniteCircle.E`

## *excluded-coordinate witness*

Let a, C, ε and λ be real numbers. Let d ∈ ℕ.

By definition, length cap d has an *excluded-coordinate witness* with code constants a and C, locality ε and lower-bound constant λ if and only if the following holds.

There is m ∈ ℕ with the following properties:
- 2 ≤ m.
- There is a sequence p of sequences of natural numbers with the following properties:
  - p is an *excluded-coordinate prime table* for m.
  - There are w ∈ ℕ and a function c from *excluded-coordinate alphabet*(m, *circle size*(m, p), m) and {0, …, w − 1} to Bool with the following properties:
    - c satisfies the *coding bounds* with constants a and C.
    - c is *anchor-local* with tolerance ε.
    - There is n ∈ ℕ with the following properties:
      - 0 < n.
      - n ≤ d.
      - *block encoding*(c, *excluded-coordinate word*(m, p, m<sup>2 · m</sup>, *circle size*(m, p), m, v)) has length n for every element v of *excluded-coordinate state*(m, *circle size*(m, p), m).
      - *exp*(λ · *scale exponent*(d)) ≤ *set distortion*(*range*((v ↦ *block encoding*(c, *excluded-coordinate word*(m, p, m<sup>2 · m</sup>, *circle size*(m, p), m, v))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L193) · `OAI.FiniteCircle.ExcludedWitness`

## *masked witness*

Let a, C, δ and λ be real numbers. Let d ∈ ℕ.

By definition, length cap d has a *masked witness* with code constants a and C, locality δ and lower-bound constant λ if and only if the following holds.

There is h ∈ ℕ with the following properties:
- 2 ≤ h.
- There is a sequence p of sequences of natural numbers with the following properties:
  - p is a *masked prime table* for h.
  - There are w ∈ ℕ and a function c from *masked alphabet*(h, p, h) and {0, …, w − 1} to Bool with the following properties:
    - c satisfies the *coding bounds* with constants a and C.
    - c is *offset-local* with margin δ.
    - There is n ∈ ℕ with the following properties:
      - 0 < n.
      - n ≤ d.
      - *block encoding*(c, *masked word*(h, p, h<sup>2 · h</sup>, *circle size*(h, p), h, v)) has length n for every element v of *masked state*(h, p, *circle size*(h, p), h).
      - *exp*(λ · *scale exponent*(d)) ≤ *set distortion*(*range*((v ↦ *block encoding*(c, *masked word*(h, p, h<sup>2 · h</sup>, *circle size*(h, p), h, v))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L182) · `OAI.FiniteCircle.MaskWitness`

## *scale exponent*

Let d ∈ ℕ.

By definition, *scale exponent*(d) = √(*natural logarithm*(d) · *natural logarithm*(*natural logarithm*(d))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L52) · `OAI.FiniteCircle.exponentScale`

## *supremum over alphabets*

Let d ∈ ℕ.

By definition, *supremum over alphabets*(d) = *supremum*({r ∈ ℝ : there is A ∈ ℕ such that 2 ≤ A and r = *edit distortion*({0, …, A − 1}, d)}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L49) · `OAI.FiniteCircle.alphabetSupremum`

## *uniform upper constant*

Let C ∈ ℝ. Let d₀ ∈ ℕ.

By definition, C is a *uniform upper constant* for length caps from d₀ if and only if the following holds.

Let α be a finite type.

Suppose that 2 ≤ (the number of elements of α).

Let d ≥ d₀.

There are M ∈ ℕ and a function F from *bounded-length word*(α, d) and {0, …, M − 1} to ℝ, depending only on C, d₀, α and d, with the following property.

Let x and y be elements of *bounded-length word*(α, d). Let E = *edit distance*((x : (List α)), (y : (List α))).

Then (in ℝ, E ≤ (the sum of |F(x, i) − F(y, i)| over all i ∈ {0, …, M − 1})) and in ℝ, (the sum of |F(x, i) − F(y, i)| over all i ∈ {0, …, M − 1}) ≤ *exp*(C · *scale exponent*(d)) · E.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L204) · `OAI.FiniteCircle.UniformUpper`

## *anchor-local*

Let α be a type. Let w ∈ ℕ. Let ε ∈ ℝ. Let c be a function from α and {0, …, w − 1} to Bool.

By definition, c is *anchor-local* with tolerance ε if and only if the following holds.

Let a and b be elements of α. Let I and J be lists of elements of {0, …, w − 1}.

Suppose that the entries of I are *pairwise related in order* by (i ∈ {0, …, w − 1} ↦ the property j ∈ {0, …, w − 1} ↦ (i : ℕ) < (j : ℕ)). Suppose that the entries of J are *pairwise related in order* by (i ∈ {0, …, w − 1} ↦ the property j ∈ {0, …, w − 1} ↦ (i : ℕ) < (j : ℕ)). Suppose that I has length *length*(J). Suppose that in ℝ, w / 4 ≤ *length*(I). Suppose that in ℝ, (*index span*(I) − *length*(I))₊ ≤ ε · w. Suppose that in ℝ, (*index span*(J) − *length*(J))₊ ≤ ε · w. Suppose that c(a, (the first component of ij)) = c(b, (the second component of ij)) for every ij ∈ *entrywise pairing*(I, J).

All of the following hold:
- a = b.
- There is i ∈ {0, …, w − 1} such that ((i, i) : ({0, …, w − 1} × {0, …, w − 1})) ∈ *entrywise pairing*(I, J).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L73) · `OAI.FiniteCircle.AnchorLocal`

## *excluded-coordinate alphabet*

Let m and L be natural numbers.

All of the following hold:
- *excluded-coordinate alphabet*(m, L, 0) = (the type ({0, …, L − 1} × Bool)).
- *excluded-coordinate alphabet*(m, L, l + 1) = (the type ({0, …, m − 1} × *excluded-coordinate alphabet*(m, L, l))) for every l ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L151) · `OAI.FiniteCircle.ExcludedAlphabet`

## *excluded-coordinate prime table*

Let m ∈ ℕ. Let p be a sequence of sequences of natural numbers.

By definition, p is an *excluded-coordinate prime table* for m if and only if the following holds.

All of the following hold:
- For all elements of {0, …, m − 1} l and k, p(↑l + 1, ↑k) is *prime*.
- (lk ∈ ({0, …, m − 1} × {0, …, m − 1}) ↦ p(↑(the first component of lk) + 1, ↑(the second component of lk))) is *injective*.
- Let l and k be elements of {0, …, m − 1}. Then m<sup>3</sup> < p(↑l + 1, ↑k) and p(↑l + 1, ↑k) ≤ m<sup>5</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L108) · `OAI.FiniteCircle.ExcludedPrimes`

## *excluded-coordinate state*

Let m and L be natural numbers.

All of the following hold:
- *excluded-coordinate state*(m, L, 0) = *integers modulo*(L).
- *excluded-coordinate state*(m, L, l + 1) = (the type ({0, …, m − 1} → *excluded-coordinate state*(m, L, l))) for every l ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L160) · `OAI.FiniteCircle.ExcludedState`

## *masked alphabet*

*Setting A.*

All of the following hold:
- *masked alphabet*(h, p, 0) = (the type Bool).
- *masked alphabet*(h, p, l + 1) = (the type (*mask tag*(h, p, l + 1) × *masked alphabet*(h, p, l))) for every l ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L118) · `OAI.FiniteCircle.MaskAlphabet`

## *masked prime table*

*Setting A.*

By definition, p is a *masked prime table* for h if and only if the following holds.

All of the following hold:
- For all elements of {0, …, h − 1} l and k, p(↑l + 1, ↑k) is *prime*.
- (lk ∈ ({0, …, h − 1} × {0, …, h − 1}) ↦ p(↑(the first component of lk) + 1, ↑(the second component of lk))) is *injective*.
- Let l and k be elements of {0, …, h − 1}. Then h<sup>3</sup> ≤ p(↑l + 1, ↑k) and p(↑l + 1, ↑k) ≤ 2 · h<sup>3</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L103) · `OAI.FiniteCircle.MaskPrimes`

## *masked state*

*Setting A.* Let M ∈ ℕ.

All of the following hold:
- *masked state*(h, p, M, 0) = *integers modulo*(M).
- *masked state*(h, p, M, l + 1) = (the type (*mask tag*(h, p, l + 1) → *masked state*(h, p, M, l))) for every l ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L128) · `OAI.FiniteCircle.MaskState`

## *offset-local*

Let α be a type. Let w ∈ ℕ. Let δ ∈ ℝ. Let c be a function from α and {0, …, w − 1} to Bool.

By definition, c is *offset-local* with margin δ if and only if the following holds.

Let a and b be elements of α.

Suppose that a ≠ b.

Let s and t be natural numbers.

Suppose that s + ⌊w / 8⌋ ≤ w. Suppose that t + ⌊w / 8⌋ ≤ w.

Then *longest common subsequence length*(*codeword window*(c, a, s, ⌊w / 8⌋), *codeword window*(c, b, t, ⌊w / 8⌋)) ≤ (1 − δ) · ⌊w / 8⌋.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L62) · `OAI.FiniteCircle.OffsetLocal`

## *coding bounds*

Let α be a finite type. Let w ∈ ℕ. Let a and C be real numbers. Let c be a function from α and {0, …, w − 1} to Bool.

By definition, c satisfies the *coding bounds* with constants a and C if and only if the following holds.

All of the following hold:
- 0 < w.
- w ≤ C · *natural logarithm*(2 · (the number of elements of α)).
- Let L ∈ ℕ. Let x and y be words over α. Suppose that x has length L. Suppose that y has length L. Then a · w · *deficit*(x, y) ≤ *deficit*(*block encoding*(c, x), *block encoding*(c, y)) and *deficit*(*block encoding*(c, x), *block encoding*(c, y)) ≤ w · *deficit*(x, y).
- For all words x and y over α, *edit distance*(*block encoding*(c, x), *block encoding*(c, y)) ≤ w · *edit distance*(x, y).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L83) · `OAI.FiniteCircle.SubstitutionBounds`

## *bounded-length word*

Let α be a type. Let d ∈ ℕ.

By definition, elements of *bounded-length word*(α, d) are members of (the set of words x over α such that *length*(x) ≤ d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L29) · `OAI.FiniteCircle.Words`

## *circle size*

*Setting A.*

By definition, *circle size*(h, p) = 2 · (the product of *period*(h, p, l + 1) over all l ∈ {0, …, h − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L100) · `OAI.FiniteCircle.circleSize`

## *edit distance*

Let α be a type. Let x and y be words over α.

By definition, *edit distance*(x, y) = the *infimum* of {n ∈ ℕ : y is obtained from x by an *edit script* of length n}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L21) · `OAI.FiniteCircle.editDistance`

## *block encoding*

Let α be a type. Let w ∈ ℕ. Let c be a function from α and {0, …, w − 1} to Bool. Let x be a word over α.

By definition, *block encoding*(c, x) = *concatenated images*((a ↦ *list of values*(c(a))), x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L55) · `OAI.FiniteCircle.encode`

## *least ℓ₁ distortion*

*Setting B.*

By definition, the *least ℓ₁ distortion* of word = the *infimum* of {D ∈ ℝ : there is a function f from X to *ℓ₁* such that f is injective and D = *distortion*(word, f)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L39) · `OAI.FiniteCircle.optimalDistortion`

## *set distortion*

Let S be a set of lists of Booleans.

By definition, *set distortion*(S) = the *least ℓ₁ distortion* of (x ∈ S ↦ (x : (List Bool))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L46) · `OAI.FiniteCircle.setDistortion`

## *edit script*

Let α be a type.

All of the following hold:
- x is obtained from x by an *edit script* of length 0 for every word x over α.
- Let n ∈ ℕ. Let x, y and z be words over α. Suppose that y is obtained from x by a *single edit*. Suppose that z is obtained from y by an *edit script* of length n. Then z is obtained from x by an *edit script* of length n + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L16) · `OAI.FiniteCircle.EditScript`

## *mask tag*

*Setting A.* Let l ∈ ℕ.

By definition, elements of *mask tag*(h, p, l) are elements of *dependent pair*((k ∈ {0, …, h − 1} ↦ the type {0, …, p(l, k) − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L113) · `OAI.FiniteCircle.MaskTag`

## *ℓ₁*

By definition, *ℓ₁* = *ℓp space*((the constant function (the type ℝ)), 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L30) · `OAI.FiniteCircle.RealL1`

## *deficit*

Let α be a type. Let x and y be words over α.

By definition, *deficit*(x, y) = (*length*(x) − *longest common subsequence length*(x, y))₊.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L27) · `OAI.FiniteCircle.deficit`

## *distortion*

*Setting B.* Let f be a function from X to *ℓ₁*.

By definition, *distortion*(word, f) = *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = ‖f(x) − f(y)‖ / *edit distance*(word(x), word(y))}) · *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = *edit distance*(word(x), word(y)) / ‖f(x) − f(y)‖}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L32) · `OAI.FiniteCircle.distortion`

## *excluded-coordinate translation*

Let m ∈ ℕ. Let p be a sequence of sequences of natural numbers. Let L, l and s be natural numbers. Let i ∈ {0, …, m − 1}.

By definition, *excluded-coordinate translation*(m, p, L, l, s, i) = (the sum of (⌊L / p(l, j)⌋ · (s mod p(l, j))) over all j ∈ *without element*(*full set*, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L169) · `OAI.FiniteCircle.excludedTranslation`

## *codeword window*

Let α be a type. Let w ∈ ℕ. Let c be a function from α and {0, …, w − 1} to Bool. Let a be an element of α. Let s and len be natural numbers.

By definition, *codeword window*(c, a, s, len) = *initial segment*(len, *without the first entries*(s, *list of values*(c(a)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L58) · `OAI.FiniteCircle.interval`

## *longest common subsequence length*

Let α be a type. Let x and y be words over α.

By definition, *longest common subsequence length*(x, y) = *supremum*({n ∈ ℕ : there is a word z over α such that z is a *subsequence* of x and z is a *subsequence* of y and z has length n}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L24) · `OAI.FiniteCircle.lcs`

## *masked translation*

*Setting A.* Let M, l and a be natural numbers. Let j be an element of *mask tag*(h, p, l).

By definition, *masked translation*(h, p, M, l, a, j) = (the sum of ↑(⌊M / p(l, ↑k)⌋ · (a mod p(l, ↑k))) over all k ∈ {0, …, h − 1}) + ↑(↑(the *second component* of j) · ⌊M / p(l, ↑(the *first component* of j))⌋ · (a mod p(l, ↑(the *first component* of j)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L137) · `OAI.FiniteCircle.maskGamma`

## *mask tag list*

*Setting A.* Let l ∈ ℕ.

By definition, *mask tag list*(h, p, l) = *concatenation*(*list of values*((k ↦ *list of values*((b ↦ the *dependent pair* whose *first component* is k and whose *second component* is b))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L115) · `OAI.FiniteCircle.maskTags`

## *period*

*Setting A.* Let l ∈ ℕ.

By definition, *period*(h, p, l) = (the product of p(l, k) over all k ∈ {0, …, h − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L98) · `OAI.FiniteCircle.period`

## *single edit*

Let α be a type. Let u and v be words over α. Let a be an element of α.

All of the following hold:
- `insert`: u ++ *list with head*(a, v) is obtained from u ++ v by a *single edit*.
- `delete`: u ++ v is obtained from u ++ *list with head*(a, v) by a *single edit*.
- `substitute`: u ++ *list with head*(b, v) is obtained from u ++ *list with head*(a, v) by a *single edit* for every element b of α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L11) · `OAI.FiniteCircle.EditStep`

## Labels without a checked definition

- *excluded-coordinate word* `OAI.FiniteCircle.excludedWord`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)
- *index span* `OAI.FiniteCircle.indexSpan`: no checked reading yet (Lean: elaboration error: the statement must be closed and contain no holes or sorry)
- *masked word* `OAI.FiniteCircle.maskWord`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)
- *shift excluded state* `OAI.FiniteCircle.shiftExcludedState`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)
- *shift mask state* `OAI.FiniteCircle.shiftMaskState`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)

## Labels

| Label | Lean constant |
|---|---|
| *anchor-local* | `OAI.FiniteCircle.AnchorLocal` |
| *binary coding transfers* | `OAI.FiniteCircle.TwoCodes` |
| *block encoding* | `OAI.FiniteCircle.encode` |
| *bounded-length word* | `OAI.FiniteCircle.Words` |
| *circle size* | `OAI.FiniteCircle.circleSize` |
| *codeword window* | `OAI.FiniteCircle.interval` |
| *coding bounds* | `OAI.FiniteCircle.SubstitutionBounds` |
| *concatenated images* | `List.flatMap` |
| *concatenation* | `List.flatten` |
| *deficit* | `OAI.FiniteCircle.deficit` |
| *dependent pair* | `Sigma` |
| *distortion* | `OAI.FiniteCircle.distortion` |
| *edit distance* | `OAI.FiniteCircle.editDistance` |
| *edit distortion* | `OAI.FiniteCircle.E` |
| *edit script* | `OAI.FiniteCircle.EditScript` |
| *entrywise pairing* | `List.zip` |
| *excluded-coordinate alphabet* | `OAI.FiniteCircle.ExcludedAlphabet` |
| *excluded-coordinate prime table* | `OAI.FiniteCircle.ExcludedPrimes` |
| *excluded-coordinate state* | `OAI.FiniteCircle.ExcludedState` |
| *excluded-coordinate translation* | `OAI.FiniteCircle.excludedTranslation` |
| *excluded-coordinate witness* | `OAI.FiniteCircle.ExcludedWitness` |
| *excluded-coordinate word* | `OAI.FiniteCircle.excludedWord` |
| *exp* | `Real.exp` |
| *first component* | `Sigma.fst` |
| *full set* | `Finset.univ` |
| *index span* | `OAI.FiniteCircle.indexSpan` |
| *infimum* | `InfSet.sInf` |
| *initial segment* | `List.take` |
| *injective* | `Function.Injective` |
| *integers modulo* | `ZMod` |
| *least ℓ₁ distortion* | `OAI.FiniteCircle.optimalDistortion` |
| *length* | `List.length` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *longest common subsequence length* | `OAI.FiniteCircle.lcs` |
| *mask tag* | `OAI.FiniteCircle.MaskTag` |
| *mask tag list* | `OAI.FiniteCircle.maskTags` |
| *masked alphabet* | `OAI.FiniteCircle.MaskAlphabet` |
| *masked prime table* | `OAI.FiniteCircle.MaskPrimes` |
| *masked state* | `OAI.FiniteCircle.MaskState` |
| *masked translation* | `OAI.FiniteCircle.maskGamma` |
| *masked witness* | `OAI.FiniteCircle.MaskWitness` |
| *masked word* | `OAI.FiniteCircle.maskWord` |
| *natural logarithm* | `Real.log` |
| *offset-local* | `OAI.FiniteCircle.OffsetLocal` |
| *pairwise related in order* | `List.Pairwise` |
| *period* | `OAI.FiniteCircle.period` |
| *prime* | `Nat.Prime` |
| *range* | `Set.range` |
| *scale exponent* | `OAI.FiniteCircle.exponentScale` |
| *second component* | `Sigma.snd` |
| *set distortion* | `OAI.FiniteCircle.setDistortion` |
| *single edit* | `OAI.FiniteCircle.EditStep` |
| *subsequence* | `List.Sublist` |
| *supremum* | `SupSet.sSup` |
| *supremum over alphabets* | `OAI.FiniteCircle.alphabetSupremum` |
| *uniform upper constant* | `OAI.FiniteCircle.UniformUpper` |
| *without element* | `Finset.erase` |
| *without the first entries* | `List.drop` |
| *ℓp space* | `lp` |
| *ℓ₁* | `OAI.FiniteCircle.RealL1` |
