# Glossary · The 1970s, B problems (50 problems)

Definitions of the labels in [the Decade1970B readings](../Decade1970B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *an answer to Putnam 1974 B1* `PutnamBench.putnam_1974_b1_solution`: PutnamBench.putnam_1974_b1_solution is an axiom
- *answer to Putnam 1970 B1* `PutnamBench.putnam_1970_b1_solution`: PutnamBench.putnam_1970_b1_solution is an axiom
- *answer to Putnam 1971 B2* `PutnamBench.putnam_1971_b2_solution`: PutnamBench.putnam_1971_b2_solution is an axiom
- *answer to Putnam 1972 B2* `PutnamBench.putnam_1972_b2_solution`: PutnamBench.putnam_1972_b2_solution is an axiom
- *answer to Putnam 1973 B4* `PutnamBench.putnam_1973_b4_solution`: PutnamBench.putnam_1973_b4_solution is an axiom
- *answer to Putnam 1974 B6* `PutnamBench.putnam_1974_b6_solution`: PutnamBench.putnam_1974_b6_solution is an axiom
- *answer to Putnam 1975 B1* `PutnamBench.putnam_1975_b1_solution`: PutnamBench.putnam_1975_b1_solution is an axiom
- *answer to Putnam 1975 B3* `PutnamBench.putnam_1975_b3_solution`: PutnamBench.putnam_1975_b3_solution is an axiom
- *answer to Putnam 1975 B4* `PutnamBench.putnam_1975_b4_solution`: PutnamBench.putnam_1975_b4_solution is an axiom
- *answer to Putnam 1976 B2* `PutnamBench.putnam_1976_b2_solution`: PutnamBench.putnam_1976_b2_solution is an axiom
- *answer to Putnam 1977 B1* `PutnamBench.putnam_1977_b1_solution`: PutnamBench.putnam_1977_b1_solution is an axiom
- *answer to Putnam 1977 B3* `PutnamBench.putnam_1977_b3_solution`: PutnamBench.putnam_1977_b3_solution is an axiom
- *answer to Putnam 1978 B2* `PutnamBench.putnam_1978_b2_solution`: PutnamBench.putnam_1978_b2_solution is an axiom
- *answer to Putnam 1979 B2* `PutnamBench.putnam_1979_b2_solution`: PutnamBench.putnam_1979_b2_solution is an axiom
- *answer to Putnam 1979 B3* `PutnamBench.putnam_1979_b3_solution`: PutnamBench.putnam_1979_b3_solution is an axiom
- *polynomial answer to Putnam 1978 B5* `PutnamBench.putnam_1978_b5_solution`: PutnamBench.putnam_1978_b5_solution is an axiom
- *sequence of polynomials answering Putnam 1976 B5* `PutnamBench.putnam_1976_b5_solution`: PutnamBench.putnam_1976_b5_solution is an axiom
