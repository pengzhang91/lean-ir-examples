# Glossary · Polynomial removal fails for ordered binary matrices (result 190)

Definitions of the labels in [the MatrixRemoval readings](../MatrixRemoval.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let k and n be natural numbers. Let H be an element of *binary matrix*(k). Let A be an element of *binary matrix*(n).

## *binary matrix*

Let n ∈ ℕ.

By definition, elements of *binary matrix*(n) are functions from {0, …, n − 1} and {0, …, n − 1} to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L9) · `OAI.Problem348.BinaryMatrix`

## *explicit pattern*

Let u and v be elements of {0, …, 65}.

By definition, *explicit pattern*(u, v) = ((*anchor block*(⟨(u : ℕ)⟩, ⟨(v : ℕ)⟩) if (v : ℕ) < 64, and otherwise (*true* if ((v : ℕ) = 64 and (u : ℕ) = 0) or ((v : ℕ) = 65 and (u : ℕ) = 1), and *false* otherwise)) if (u : ℕ) < 64, and otherwise ((*true* if ((u : ℕ) = 64 and (v : ℕ) = 0) or ((u : ℕ) = 65 and (v : ℕ) = 1), and *false* otherwise) if (v : ℕ) < 64, and otherwise (*true* if (u : ℕ) = 65 or (v : ℕ) = 64, and *false* otherwise))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L39) · `OAI.Problem348.fixedH`

## *normalized edit distance*

Let n ∈ ℕ. Let A be an element of *binary matrix*(n).

By definition, *normalized edit distance*(A) = *least number of edits*(A) / n<sup>2</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L60) · `OAI.Problem348.fixedDistance`

## *number of induced ordered copies*

*Setting A.*

By definition, *number of induced ordered copies*(H, A) = #*induced ordered copies*(H, A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L19) · `OAI.Problem348.copyCount`

## *anchor block*

Let u and v be elements of {0, …, 63}.

By definition, *anchor block*(u, v) = (*binary digit from the top*(((u : ℕ) − 32)₊, ((v : ℕ) − 58)₊) if 32 ≤ (u : ℕ) and 59 ≤ (v : ℕ), and otherwise (*true* if (u : ℕ) ≠ (v : ℕ), and *false* otherwise)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L33) · `OAI.Problem348.anchor64`

## *least number of edits*

Let n ∈ ℕ. Let A be an element of *binary matrix*(n).

By definition, *least number of edits*(A) = *minimum*(*image*((B ↦ (*Hamming distance*(A, B) if B is *free of copies* of *explicit pattern*, and n · n + 1 otherwise)), *full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L53) · `OAI.Problem348.fixedMinEdits`

## *free of copies*

*Setting A.*

By definition, A is *free of copies* of H if and only if *number of induced ordered copies*(H, A) = 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L22) · `OAI.Problem348.HFree`

## *binary digit from the top*

Let a and b be natural numbers.

By definition, *binary digit from the top*(a, b) = *true* exactly when ⌊a / 2<sup>(5 − b)₊</sup>⌋ mod 2 = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L30) · `OAI.Problem348.etaBit`

## *Hamming distance*

Let n ∈ ℕ. Let A and B be elements of *binary matrix*(n).

By definition, *Hamming distance*(A, B) = (the number of pairs rc in {0, …, n − 1} × {0, …, n − 1} such that A((the first component of rc), (the second component of rc)) ≠ B((the first component of rc), (the second component of rc))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatrixRemoval.lean#L25) · `OAI.Problem348.hammingDistance`

## Labels without a checked definition

- *induced ordered copies* `OAI.Problem348.orderedCopies`: no checked reading yet (Lean: elaboration error: Function expected at)

## Labels

| Label | Lean constant |
|---|---|
| *Hamming distance* | `OAI.Problem348.hammingDistance` |
| *anchor block* | `OAI.Problem348.anchor64` |
| *binary digit from the top* | `OAI.Problem348.etaBit` |
| *binary matrix* | `OAI.Problem348.BinaryMatrix` |
| *explicit pattern* | `OAI.Problem348.fixedH` |
| *false* | `Bool.false` |
| *free of copies* | `OAI.Problem348.HFree` |
| *full set* | `Finset.univ` |
| *image* | `Finset.image` |
| *induced ordered copies* | `OAI.Problem348.orderedCopies` |
| *least number of edits* | `OAI.Problem348.fixedMinEdits` |
| *minimum* | `Finset.min'` |
| *normalized edit distance* | `OAI.Problem348.fixedDistance` |
| *number of induced ordered copies* | `OAI.Problem348.copyCount` |
| *true* | `Bool.true` |
