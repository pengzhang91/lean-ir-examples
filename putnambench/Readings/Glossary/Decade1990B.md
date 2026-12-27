# Glossary · The 1990s, B problems (51 problems)

Definitions of the labels in [the Decade1990B readings](../Decade1990B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *distance to the nearest integer*

Let r ∈ ℝ.

By definition, *distance to the nearest integer*(r) = |r − *nearest integer*(r)|.

[Lean definition](../../PutnamBench/Decade1990B.lean#L640) · `PutnamBench.dist_to_int`

## *tetration*

Let x ∈ ℕ.

All of the following hold:
- *tetration*(x, 0) = 1.
- *tetration*(x, m + 1) = x<sup>*tetration*(x, m)</sup> for every m ∈ ℕ.

[Lean definition](../../PutnamBench/Decade1990B.lean#L701) · `PutnamBench.tetration`

## Labels without a checked definition

- *answer to Putnam 1990 B1* `PutnamBench.putnam_1990_b1_solution`: PutnamBench.putnam_1990_b1_solution is an axiom
- *answer to Putnam 1990 B4* `PutnamBench.putnam_1990_b4_solution`: PutnamBench.putnam_1990_b4_solution is an axiom
- *answer to Putnam 1990 B5* `PutnamBench.putnam_1990_b5_solution`: PutnamBench.putnam_1990_b5_solution is an axiom
- *answer to Putnam 1991 B1* `PutnamBench.putnam_1991_b1_solution`: PutnamBench.putnam_1991_b1_solution is an axiom
- *answer to Putnam 1991 B5* `PutnamBench.putnam_1991_b5_solution`: PutnamBench.putnam_1991_b5_solution is an axiom
- *answer to Putnam 1991 B6* `PutnamBench.putnam_1991_b6_solution`: PutnamBench.putnam_1991_b6_solution is an axiom
- *answer to Putnam 1992 B1* `PutnamBench.putnam_1992_b1_solution`: PutnamBench.putnam_1992_b1_solution is an axiom
- *answer to Putnam 1992 B3* `PutnamBench.putnam_1992_b3_solution`: PutnamBench.putnam_1992_b3_solution is an axiom
- *answer to Putnam 1992 B4* `PutnamBench.putnam_1992_b4_solution`: PutnamBench.putnam_1992_b4_solution is an axiom
- *answer to Putnam 1992 B5* `PutnamBench.putnam_1992_b5_solution`: PutnamBench.putnam_1992_b5_solution is an axiom
- *answer to Putnam 1993 B1* `PutnamBench.putnam_1993_b1_solution`: PutnamBench.putnam_1993_b1_solution is an axiom
- *answer to Putnam 1994 B1* `PutnamBench.putnam_1994_b1_solution`: PutnamBench.putnam_1994_b1_solution is an axiom
- *answer to Putnam 1994 B2* `PutnamBench.putnam_1994_b2_solution`: PutnamBench.putnam_1994_b2_solution is an axiom
- *answer to Putnam 1994 B3* `PutnamBench.putnam_1994_b3_solution`: PutnamBench.putnam_1994_b3_solution is an axiom
- *answer to Putnam 1995 B3* `PutnamBench.putnam_1995_b3_solution`: PutnamBench.putnam_1995_b3_solution is an axiom
- *answer to Putnam 1996 B1* `PutnamBench.putnam_1996_b1_solution`: PutnamBench.putnam_1996_b1_solution is an axiom
- *answer to Putnam 1996 B3* `PutnamBench.putnam_1996_b3_solution`: PutnamBench.putnam_1996_b3_solution is an axiom
- *answer to Putnam 1996 B4* `PutnamBench.putnam_1996_b4_solution`: PutnamBench.putnam_1996_b4_solution is an axiom
- *answer to Putnam 1996 B5* `PutnamBench.putnam_1996_b5_solution`: PutnamBench.putnam_1996_b5_solution is an axiom
- *answer to Putnam 1997 B1* `PutnamBench.putnam_1997_b1_solution`: PutnamBench.putnam_1997_b1_solution is an axiom
- *answer to Putnam 1997 B3* `PutnamBench.putnam_1997_b3_solution`: PutnamBench.putnam_1997_b3_solution is an axiom
- *answer to Putnam 1998 B1* `PutnamBench.putnam_1998_b1_solution`: PutnamBench.putnam_1998_b1_solution is an axiom
- *answer to Putnam 1998 B2* `PutnamBench.putnam_1998_b2_solution`: PutnamBench.putnam_1998_b2_solution is an axiom
- *answer to Putnam 1998 B4* `PutnamBench.putnam_1998_b4_solution`: PutnamBench.putnam_1998_b4_solution is an axiom
- *answer to Putnam 1998 B5* `PutnamBench.putnam_1998_b5_solution`: PutnamBench.putnam_1998_b5_solution is an axiom
- *answer to Putnam 1999 B3* `PutnamBench.putnam_1999_b3_solution`: PutnamBench.putnam_1999_b3_solution is an axiom
- *answer to Putnam 1999 B5* `PutnamBench.putnam_1999_b5_solution`: PutnamBench.putnam_1999_b5_solution is an axiom
- *four integers answering Putnam 1995 B4* `PutnamBench.putnam_1995_b4_solution`: PutnamBench.putnam_1995_b4_solution is an axiom
- *pair of rational numbers answering Putnam 1993 B3* `PutnamBench.putnam_1993_b3_solution`: PutnamBench.putnam_1993_b3_solution is an axiom

## Labels

| Label | Lean constant |
|---|---|
| *distance to the nearest integer* | `PutnamBench.dist_to_int` |
| *nearest integer* | `round` |
| *tetration* | `PutnamBench.tetration` |
