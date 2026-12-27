# Glossary · The 1980s, B problems (50 problems)

Definitions of the labels in [the Decade1980B readings](../Decade1980B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *an answer to Putnam 1980 B5* `PutnamBench.putnam_1980_b5_solution`: PutnamBench.putnam_1980_b5_solution is an axiom
- *answer to Putnam 1980 B1* `PutnamBench.putnam_1980_b1_solution`: PutnamBench.putnam_1980_b1_solution is an axiom
- *answer to Putnam 1980 B3* `PutnamBench.putnam_1980_b3_solution`: PutnamBench.putnam_1980_b3_solution is an axiom
- *answer to Putnam 1981 B1* `PutnamBench.putnam_1981_b1_solution`: PutnamBench.putnam_1981_b1_solution is an axiom
- *answer to Putnam 1981 B2* `PutnamBench.putnam_1981_b2_solution`: PutnamBench.putnam_1981_b2_solution is an axiom
- *answer to Putnam 1981 B4* `PutnamBench.putnam_1981_b4_solution`: PutnamBench.putnam_1981_b4_solution is an axiom
- *answer to Putnam 1981 B5* `PutnamBench.putnam_1981_b5_solution`: PutnamBench.putnam_1981_b5_solution is an axiom
- *answer to Putnam 1982 B3* `PutnamBench.putnam_1982_b3_solution`: PutnamBench.putnam_1982_b3_solution is an axiom
- *answer to Putnam 1982 B4* `PutnamBench.putnam_1982_b4_solution`: PutnamBench.putnam_1982_b4_solution is an axiom
- *answer to Putnam 1983 B2* `PutnamBench.putnam_1983_b2_solution`: PutnamBench.putnam_1983_b2_solution is an axiom
- *answer to Putnam 1983 B5* `PutnamBench.putnam_1983_b5_solution`: PutnamBench.putnam_1983_b5_solution is an axiom
- *answer to Putnam 1984 B2* `PutnamBench.putnam_1984_b2_solution`: PutnamBench.putnam_1984_b2_solution is an axiom
- *answer to Putnam 1984 B3* `PutnamBench.putnam_1984_b3_solution`: PutnamBench.putnam_1984_b3_solution is an axiom
- *answer to Putnam 1985 B1* `PutnamBench.putnam_1985_b1_solution`: PutnamBench.putnam_1985_b1_solution is an axiom
- *answer to Putnam 1985 B2* `PutnamBench.putnam_1985_b2_solution`: PutnamBench.putnam_1985_b2_solution is an axiom
- *answer to Putnam 1985 B5* `PutnamBench.putnam_1985_b5_solution`: PutnamBench.putnam_1985_b5_solution is an axiom
- *answer to Putnam 1986 B1* `PutnamBench.putnam_1986_b1_solution`: PutnamBench.putnam_1986_b1_solution is an axiom
- *answer to Putnam 1986 B2* `PutnamBench.putnam_1986_b2_solution`: PutnamBench.putnam_1986_b2_solution is an axiom
- *answer to Putnam 1986 B4* `PutnamBench.putnam_1986_b4_solution`: PutnamBench.putnam_1986_b4_solution is an axiom
- *answer to Putnam 1986 B5* `PutnamBench.putnam_1986_b5_solution`: PutnamBench.putnam_1986_b5_solution is an axiom
- *answer to Putnam 1987 B1* `PutnamBench.putnam_1987_b1_solution`: PutnamBench.putnam_1987_b1_solution is an axiom
- *answer to Putnam 1987 B4* `PutnamBench.putnam_1987_b4_solution`: PutnamBench.putnam_1987_b4_solution is an axiom
- *answer to Putnam 1988 B2* `PutnamBench.putnam_1988_b2_solution`: PutnamBench.putnam_1988_b2_solution is an axiom
- *answer to Putnam 1988 B3* `PutnamBench.putnam_1988_b3_solution`: PutnamBench.putnam_1988_b3_solution is an axiom
- *answer to Putnam 1988 B5* `PutnamBench.putnam_1988_b5_solution`: PutnamBench.putnam_1988_b5_solution is an axiom
- *answer to Putnam 1989 B2* `PutnamBench.putnam_1989_b2_solution`: PutnamBench.putnam_1989_b2_solution is an axiom
- *answer to Putnam 1989 B3* `PutnamBench.putnam_1989_b3_solution`: PutnamBench.putnam_1989_b3_solution is an axiom
- *answer to Putnam 1989 B4* `PutnamBench.putnam_1989_b4_solution`: PutnamBench.putnam_1989_b4_solution is an axiom
- *four integers answering Putnam 1989 B1* `PutnamBench.putnam_1989_b1_solution`: PutnamBench.putnam_1989_b1_solution is an axiom
- *integer and two polynomials answering Putnam 1984 B5* `PutnamBench.putnam_1984_b5_solution`: PutnamBench.putnam_1984_b5_solution is an axiom
- *pair of polynomials answering Putnam 1984 B1* `PutnamBench.putnam_1984_b1_solution`: PutnamBench.putnam_1984_b1_solution is an axiom
- *polynomial answer to Putnam 1982 B2* `PutnamBench.putnam_1982_b2_solution`: PutnamBench.putnam_1982_b2_solution is an axiom
