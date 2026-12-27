# Glossary · The 1990s, A problems (52 problems)

Definitions of the labels in [the Decade1990A readings](../Decade1990A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 1990 A1* `PutnamBench.putnam_1990_a1_solution`: PutnamBench.putnam_1990_a1_solution is an axiom
- *answer to Putnam 1990 A2* `PutnamBench.putnam_1990_a2_solution`: PutnamBench.putnam_1990_a2_solution is an axiom
- *answer to Putnam 1990 A4* `PutnamBench.putnam_1990_a4_solution`: PutnamBench.putnam_1990_a4_solution is an axiom
- *answer to Putnam 1990 A5* `PutnamBench.putnam_1990_a5_solution`: PutnamBench.putnam_1990_a5_solution is an axiom
- *answer to Putnam 1990 A6* `PutnamBench.putnam_1990_a6_solution`: PutnamBench.putnam_1990_a6_solution is an axiom
- *answer to Putnam 1991 A2* `PutnamBench.putnam_1991_a2_solution`: PutnamBench.putnam_1991_a2_solution is an axiom
- *answer to Putnam 1991 A3* `PutnamBench.putnam_1991_a3_solution`: PutnamBench.putnam_1991_a3_solution is an axiom
- *answer to Putnam 1991 A4* `PutnamBench.putnam_1991_a4_solution`: PutnamBench.putnam_1991_a4_solution is an axiom
- *answer to Putnam 1991 A5* `PutnamBench.putnam_1991_a5_solution`: PutnamBench.putnam_1991_a5_solution is an axiom
- *answer to Putnam 1992 A2* `PutnamBench.putnam_1992_a2_solution`: PutnamBench.putnam_1992_a2_solution is an axiom
- *answer to Putnam 1992 A3* `PutnamBench.putnam_1992_a3_solution`: PutnamBench.putnam_1992_a3_solution is an axiom
- *answer to Putnam 1992 A4* `PutnamBench.putnam_1992_a4_solution`: PutnamBench.putnam_1992_a4_solution is an axiom
- *answer to Putnam 1993 A1* `PutnamBench.putnam_1993_a1_solution`: PutnamBench.putnam_1993_a1_solution is an axiom
- *answer to Putnam 1995 A2* `PutnamBench.putnam_1995_a2_solution`: PutnamBench.putnam_1995_a2_solution is an axiom
- *answer to Putnam 1995 A5* `PutnamBench.putnam_1995_a5_solution`: PutnamBench.putnam_1995_a5_solution is an axiom
- *answer to Putnam 1996 A2* `PutnamBench.putnam_1996_a2_solution`: PutnamBench.putnam_1996_a2_solution is an axiom
- *answer to Putnam 1996 A3* `PutnamBench.putnam_1996_a3_solution`: PutnamBench.putnam_1996_a3_solution is an axiom
- *answer to Putnam 1996 A6* `PutnamBench.putnam_1996_a6_solution`: PutnamBench.putnam_1996_a6_solution is an axiom
- *answer to Putnam 1997 A3* `PutnamBench.putnam_1997_a3_solution`: PutnamBench.putnam_1997_a3_solution is an axiom
- *answer to Putnam 1997 A5* `PutnamBench.putnam_1997_a5_solution`: PutnamBench.putnam_1997_a5_solution is an axiom
- *answer to Putnam 1997 A6* `PutnamBench.putnam_1997_a6_solution`: PutnamBench.putnam_1997_a6_solution is an axiom
- *answer to Putnam 1998 A4* `PutnamBench.putnam_1998_a4_solution`: PutnamBench.putnam_1998_a4_solution is an axiom
- *answer to Putnam 1999 A1* `PutnamBench.putnam_1999_a1_solution`: PutnamBench.putnam_1999_a1_solution is an axiom
- *answer to Putnam 1999 A4* `PutnamBench.putnam_1999_a4_solution`: PutnamBench.putnam_1999_a4_solution is an axiom
