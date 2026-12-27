# Glossary · The 2000s, B problems (55 problems)

Definitions of the labels in [the Decade2000B readings](../Decade2000B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *a rational point*

Let p be a function from {0, 1} to ℝ.

By definition, p is *a rational point* if and only if the following holds.

There are a, b ∈ ℚ such that a = p(0) and b = p(1).

[Lean definition](../../PutnamBench/Decade2000B.lean#L756) · `PutnamBench.is_rational_point`

## *circle*

Let c ∈ ℝ<sup>2</sup>. Let r ∈ ℝ.

By definition, *circle*(c, r) = {p ∈ ℝ<sup>2</sup> : *distance*(p, c) = r}.

[Lean definition](../../PutnamBench/Decade2000B.lean#L757) · `PutnamBench.real_circle`

## *limited*

Let k and n be natural numbers. Let s be a permutation of {0, …, n − 1}.

By definition, s is a k-*limited* permutation of n elements if and only if the following holds.

Let i ∈ {0, …, n − 1}.

Then in ℤ, |((s(i) : ℕ) : ℤ) − ((i : ℕ) : ℤ)| ≤ k.

[Lean definition](../../PutnamBench/Decade2000B.lean#L838) · `PutnamBench.klimited`

## *proof 1*

Let N ∈ ℕ with N > 0.

Suppose that it is not the case that 1 ≤ N.

Then *false* is true.

[Lean definition](../../PutnamBench/Decade2000B.lean#L0) · `PutnamBenchInput.putnam_2000_b3._proof_1`

## Labels without a checked definition

- *answer to Putnam 2001 B2* `PutnamBench.putnam_2001_b2_solution`: PutnamBench.putnam_2001_b2_solution is an axiom
- *answer to Putnam 2001 B3* `PutnamBench.putnam_2001_b3_solution`: PutnamBench.putnam_2001_b3_solution is an axiom
- *answer to Putnam 2001 B4* `PutnamBench.putnam_2001_b4_solution`: PutnamBench.putnam_2001_b4_solution is an axiom
- *answer to Putnam 2001 B6* `PutnamBench.putnam_2001_b6_solution`: PutnamBench.putnam_2001_b6_solution is an axiom
- *answer to Putnam 2003 B1* `PutnamBench.putnam_2003_b1_solution`: PutnamBench.putnam_2003_b1_solution is an axiom
- *answer to Putnam 2004 B4* `PutnamBench.putnam_2004_b4_solution`: PutnamBench.putnam_2004_b4_solution is an axiom
- *answer to Putnam 2004 B5* `PutnamBench.putnam_2004_b5_solution`: PutnamBench.putnam_2004_b5_solution is an axiom
- *answer to Putnam 2005 B2* `PutnamBench.putnam_2005_b2_solution`: PutnamBench.putnam_2005_b2_solution is an axiom
- *answer to Putnam 2005 B3* `PutnamBench.putnam_2005_b3_solution`: PutnamBench.putnam_2005_b3_solution is an axiom
- *answer to Putnam 2006 B1* `PutnamBench.putnam_2006_b1_solution`: PutnamBench.putnam_2006_b1_solution is an axiom
- *answer to Putnam 2006 B3* `PutnamBench.putnam_2006_b3_solution`: PutnamBench.putnam_2006_b3_solution is an axiom
- *answer to Putnam 2006 B4* `PutnamBench.putnam_2006_b4_solution`: PutnamBench.putnam_2006_b4_solution is an axiom
- *answer to Putnam 2006 B5* `PutnamBench.putnam_2006_b5_solution`: PutnamBench.putnam_2006_b5_solution is an axiom
- *answer to Putnam 2006 B6* `PutnamBench.putnam_2006_b6_solution`: PutnamBench.putnam_2006_b6_solution is an axiom
- *answer to Putnam 2007 B3* `PutnamBench.putnam_2007_b3_solution`: PutnamBench.putnam_2007_b3_solution is an axiom
- *answer to Putnam 2007 B4* `PutnamBench.putnam_2007_b4_solution`: PutnamBench.putnam_2007_b4_solution is an axiom
- *answer to Putnam 2008 B1* `PutnamBench.putnam_2008_b1_solution`: PutnamBench.putnam_2008_b1_solution is an axiom
- *answer to Putnam 2008 B2* `PutnamBench.putnam_2008_b2_solution`: PutnamBench.putnam_2008_b2_solution is an axiom
- *answer to Putnam 2008 B3* `PutnamBench.putnam_2008_b3_solution`: PutnamBench.putnam_2008_b3_solution is an axiom
- *answer to Putnam 2008 B5* `PutnamBench.putnam_2008_b5_solution`: PutnamBench.putnam_2008_b5_solution is an axiom
- *answer to Putnam 2009 B2* `PutnamBench.putnam_2009_b2_solution`: PutnamBench.putnam_2009_b2_solution is an axiom
- *answer to Putnam 2009 B3* `PutnamBench.putnam_2009_b3_solution`: PutnamBench.putnam_2009_b3_solution is an axiom
- *answer to Putnam 2009 B4* `PutnamBench.putnam_2009_b4_solution`: PutnamBench.putnam_2009_b4_solution is an axiom
- *polynomial in two variables answering Putnam 2005 B1* `PutnamBench.putnam_2005_b1_solution`: PutnamBench.putnam_2005_b1_solution is an axiom

## Labels

| Label | Lean constant |
|---|---|
| *a rational point* | `PutnamBench.is_rational_point` |
| *circle* | `PutnamBench.real_circle` |
| *distance* | `Dist.dist` |
| *false* | `False` |
| *limited* | `PutnamBench.klimited` |
