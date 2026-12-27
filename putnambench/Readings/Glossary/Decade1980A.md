# Glossary · The 1980s, A problems (47 problems)

Definitions of the labels in [the Decade1980A readings](../Decade1980A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 1980 A2* `PutnamBench.putnam_1980_a2_solution`: PutnamBench.putnam_1980_a2_solution is an axiom
- *answer to Putnam 1980 A3* `PutnamBench.putnam_1980_a3_solution`: PutnamBench.putnam_1980_a3_solution is an axiom
- *answer to Putnam 1980 A6* `PutnamBench.putnam_1980_a6_solution`: PutnamBench.putnam_1980_a6_solution is an axiom
- *answer to Putnam 1981 A1* `PutnamBench.putnam_1981_a1_solution`: PutnamBench.putnam_1981_a1_solution is an axiom
- *answer to Putnam 1981 A3* `PutnamBench.putnam_1981_a3_solution`: PutnamBench.putnam_1981_a3_solution is an axiom
- *answer to Putnam 1981 A5* `PutnamBench.putnam_1981_a5_solution`: PutnamBench.putnam_1981_a5_solution is an axiom
- *answer to Putnam 1982 A2* `PutnamBench.putnam_1982_a2_solution`: PutnamBench.putnam_1982_a2_solution is an axiom
- *answer to Putnam 1982 A3* `PutnamBench.putnam_1982_a3_solution`: PutnamBench.putnam_1982_a3_solution is an axiom
- *answer to Putnam 1982 A6* `PutnamBench.putnam_1982_a6_solution`: PutnamBench.putnam_1982_a6_solution is an axiom
- *answer to Putnam 1983 A1* `PutnamBench.putnam_1983_a1_solution`: PutnamBench.putnam_1983_a1_solution is an axiom
- *answer to Putnam 1983 A5* `PutnamBench.putnam_1983_a5_solution`: PutnamBench.putnam_1983_a5_solution is an axiom
- *answer to Putnam 1983 A6* `PutnamBench.putnam_1983_a6_solution`: PutnamBench.putnam_1983_a6_solution is an axiom
- *answer to Putnam 1984 A2* `PutnamBench.putnam_1984_a2_solution`: PutnamBench.putnam_1984_a2_solution is an axiom
- *answer to Putnam 1984 A6* `PutnamBench.putnam_1984_a6_solution`: PutnamBench.putnam_1984_a6_solution is an axiom
- *answer to Putnam 1985 A3* `PutnamBench.putnam_1985_a3_solution`: PutnamBench.putnam_1985_a3_solution is an axiom
- *answer to Putnam 1985 A4* `PutnamBench.putnam_1985_a4_solution`: PutnamBench.putnam_1985_a4_solution is an axiom
- *answer to Putnam 1985 A5* `PutnamBench.putnam_1985_a5_solution`: PutnamBench.putnam_1985_a5_solution is an axiom
- *answer to Putnam 1986 A1* `PutnamBench.putnam_1986_a1_solution`: PutnamBench.putnam_1986_a1_solution is an axiom
- *answer to Putnam 1986 A2* `PutnamBench.putnam_1986_a2_solution`: PutnamBench.putnam_1986_a2_solution is an axiom
- *answer to Putnam 1986 A3* `PutnamBench.putnam_1986_a3_solution`: PutnamBench.putnam_1986_a3_solution is an axiom
- *answer to Putnam 1986 A6* `PutnamBench.putnam_1986_a6_solution`: PutnamBench.putnam_1986_a6_solution is an axiom
- *answer to Putnam 1987 A2* `PutnamBench.putnam_1987_a2_solution`: PutnamBench.putnam_1987_a2_solution is an axiom
- *answer to Putnam 1987 A5* `PutnamBench.putnam_1987_a5_solution`: PutnamBench.putnam_1987_a5_solution is an axiom
- *answer to Putnam 1987 A6* `PutnamBench.putnam_1987_a6_solution`: PutnamBench.putnam_1987_a6_solution is an axiom
- *answer to Putnam 1988 A1* `PutnamBench.putnam_1988_a1_solution`: PutnamBench.putnam_1988_a1_solution is an axiom
- *answer to Putnam 1988 A2* `PutnamBench.putnam_1988_a2_solution`: PutnamBench.putnam_1988_a2_solution is an axiom
- *answer to Putnam 1988 A3* `PutnamBench.putnam_1988_a3_solution`: PutnamBench.putnam_1988_a3_solution is an axiom
- *answer to Putnam 1988 A4* `PutnamBench.putnam_1988_a4_solution`: PutnamBench.putnam_1988_a4_solution is an axiom
- *answer to Putnam 1988 A6* `PutnamBench.putnam_1988_a6_solution`: PutnamBench.putnam_1988_a6_solution is an axiom
- *answer to Putnam 1989 A1* `PutnamBench.putnam_1989_a1_solution`: PutnamBench.putnam_1989_a1_solution is an axiom
- *answer to Putnam 1989 A2* `PutnamBench.putnam_1989_a2_solution`: PutnamBench.putnam_1989_a2_solution is an axiom
- *five natural numbers answering Putnam 1984 A5* `PutnamBench.putnam_1984_a5_solution`: PutnamBench.putnam_1984_a5_solution is an axiom
- *four natural numbers answering Putnam 1985 A1* `PutnamBench.putnam_1985_a1_solution`: PutnamBench.putnam_1985_a1_solution is an axiom
- *polynomial answer to Putnam 1985 A6* `PutnamBench.putnam_1985_a6_solution`: PutnamBench.putnam_1985_a6_solution is an axiom
- *polynomial in three variables answering Putnam 1984 A3* `PutnamBench.putnam_1984_a3_solution`: PutnamBench.putnam_1984_a3_solution is an axiom
- *seven rational numbers answering Putnam 1986 A4* `PutnamBench.putnam_1986_a4_solution`: PutnamBench.putnam_1986_a4_solution is an axiom
