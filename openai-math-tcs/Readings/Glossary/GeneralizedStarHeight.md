# Glossary · Generalized star height at most three (result 134)

Definitions of the labels in [the GeneralizedStarHeight readings](../GeneralizedStarHeight.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let Alphabet be a type. Let e be an element of *generalized regular expression*(Alphabet).

### Setting B

Let Alphabet be a type. Let e and e_1 be elements of *generalized regular expression*(Alphabet).

## *has generalized star height at most*

Let Alphabet be a type. Let L be an element of *language*(Alphabet). Let n ∈ ℕ.

By definition, L *has generalized star height at most* n if and only if the following holds.

There is an element P of *generalized regular expression*(Alphabet) such that the *denoted language* of P = L and the *star height* of P ≤ n.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L39) · `OAI.GeneralizedStarHeight.HasHeightAtMost`

## *generalized regular expression*

Let Alphabet be a type. Let E = *generalized regular expression*(Alphabet).

All of the following hold:
- *empty language expression*(Alphabet) is an element of E.
- *empty word expression*(Alphabet) is an element of E.
- *letter*(x) is an element of E for every element x of Alphabet.
- For all elements e and e_1 of E, *union*(e, e_1) is an element of E.
- For all elements e and e_1 of E, *concatenation expression*(e, e_1) is an element of E.
- *complement*(e) is an element of E for every element e of E.
- *Kleene star*(e) is an element of E for every element e of E.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L9) · `OAI.GeneralizedStarHeight.Expression`

## *star height*

Let Alphabet be a type.

All of the following hold:
- the *star height* of *empty language expression*(Alphabet) = 0.
- the *star height* of *empty word expression*(Alphabet) = 0.
- the *star height* of *letter*(a) = 0 for every element a of Alphabet.
- For all elements P and Q of *generalized regular expression*(Alphabet), the *star height* of *union*(P, Q) = max(the *star height* of P, the *star height* of Q).
- For all elements P and Q of *generalized regular expression*(Alphabet), the *star height* of *concatenation expression*(P, Q) = max(the *star height* of P, the *star height* of Q).
- the *star height* of *complement*(P) = the *star height* of P for every element P of *generalized regular expression*(Alphabet).
- the *star height* of *Kleene star*(P) = 1 + (the *star height* of P) for every element P of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L31) · `OAI.GeneralizedStarHeight.Expression.height`

## *complement*

*Setting A.*

Then *complement*(e) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L15) · `OAI.GeneralizedStarHeight.Expression.compl` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *concatenation expression*

*Setting B.*

Then *concatenation expression*(e, e_1) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L14) · `OAI.GeneralizedStarHeight.Expression.concat` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *letter*

Let Alphabet be a type. Let x be an element of Alphabet.

Then *letter*(x) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L12) · `OAI.GeneralizedStarHeight.Expression.letter` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *empty word expression*

Let Alphabet be a type.

Then *empty word expression*(Alphabet) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L11) · `OAI.GeneralizedStarHeight.Expression.one` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *Kleene star*

*Setting A.*

Then *Kleene star*(e) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L16) · `OAI.GeneralizedStarHeight.Expression.star` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *union*

*Setting B.*

Then *union*(e, e_1) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L13) · `OAI.GeneralizedStarHeight.Expression.union` · constructor of `OAI.GeneralizedStarHeight.Expression`

## *empty language expression*

Let Alphabet be a type.

Then *empty language expression*(Alphabet) is an element of *generalized regular expression*(Alphabet).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L10) · `OAI.GeneralizedStarHeight.Expression.zero` · constructor of `OAI.GeneralizedStarHeight.Expression`

## Labels without a checked definition

- *denoted language* `OAI.GeneralizedStarHeight.Expression.language`: no reading yet (ValueError: + on Language is not known to be exact arithmetic, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *Kleene star* | `OAI.GeneralizedStarHeight.Expression.star` |
| *complement* | `OAI.GeneralizedStarHeight.Expression.compl` |
| *concatenation expression* | `OAI.GeneralizedStarHeight.Expression.concat` |
| *denoted language* | `OAI.GeneralizedStarHeight.Expression.language` |
| *empty language expression* | `OAI.GeneralizedStarHeight.Expression.zero` |
| *empty word expression* | `OAI.GeneralizedStarHeight.Expression.one` |
| *generalized regular expression* | `OAI.GeneralizedStarHeight.Expression` |
| *has generalized star height at most* | `OAI.GeneralizedStarHeight.HasHeightAtMost` |
| *language* | `Language` |
| *letter* | `OAI.GeneralizedStarHeight.Expression.letter` |
| *star height* | `OAI.GeneralizedStarHeight.Expression.height` |
| *union* | `OAI.GeneralizedStarHeight.Expression.union` |
