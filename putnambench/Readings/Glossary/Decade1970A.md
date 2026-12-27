# Glossary · The 1970s, A problems (50 problems)

Definitions of the labels in [the Decade1970A readings](../Decade1970A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *an answer to Putnam 1975 A2* `PutnamBench.putnam_1975_a2_solution`: PutnamBench.putnam_1975_a2_solution is an axiom
- *an answer to Putnam 1977 A2* `PutnamBench.putnam_1977_a2_solution`: PutnamBench.putnam_1977_a2_solution is an axiom
- *an answer to Putnam 1979 A2* `PutnamBench.putnam_1979_a2_solution`: PutnamBench.putnam_1979_a2_solution is an axiom
- *an answer to Putnam 1979 A3* `PutnamBench.putnam_1979_a3_solution`: PutnamBench.putnam_1979_a3_solution is an axiom
- *answer to Putnam 1970 A3* `PutnamBench.putnam_1970_a3_solution`: PutnamBench.putnam_1970_a3_solution is an axiom
- *answer to Putnam 1971 A2* `PutnamBench.putnam_1971_a2_solution`: PutnamBench.putnam_1971_a2_solution is an axiom
- *answer to Putnam 1971 A5* `PutnamBench.putnam_1971_a5_solution`: PutnamBench.putnam_1971_a5_solution is an axiom
- *answer to Putnam 1972 A3* `PutnamBench.putnam_1972_a3_solution`: PutnamBench.putnam_1972_a3_solution is an axiom
- *answer to Putnam 1973 A2* `PutnamBench.putnam_1973_a2_solution`: PutnamBench.putnam_1973_a2_solution is an axiom
- *answer to Putnam 1973 A4* `PutnamBench.putnam_1973_a4_solution`: PutnamBench.putnam_1973_a4_solution is an axiom
- *answer to Putnam 1974 A1* `PutnamBench.putnam_1974_a1_solution`: PutnamBench.putnam_1974_a1_solution is an axiom
- *answer to Putnam 1974 A3* `PutnamBench.putnam_1974_a3_solution`: PutnamBench.putnam_1974_a3_solution is an axiom
- *answer to Putnam 1974 A4* `PutnamBench.putnam_1974_a4_solution`: PutnamBench.putnam_1974_a4_solution is an axiom
- *answer to Putnam 1974 A6* `PutnamBench.putnam_1974_a6_solution`: PutnamBench.putnam_1974_a6_solution is an axiom
- *answer to Putnam 1975 A1* `PutnamBench.putnam_1975_a1_solution`: PutnamBench.putnam_1975_a1_solution is an axiom
- *answer to Putnam 1975 A3* `PutnamBench.putnam_1975_a3_solution`: PutnamBench.putnam_1975_a3_solution is an axiom
- *answer to Putnam 1976 A3* `PutnamBench.putnam_1976_a3_solution`: PutnamBench.putnam_1976_a3_solution is an axiom
- *answer to Putnam 1976 A4* `PutnamBench.putnam_1976_a4_solution`: PutnamBench.putnam_1976_a4_solution is an axiom
- *answer to Putnam 1977 A1* `PutnamBench.putnam_1977_a1_solution`: PutnamBench.putnam_1977_a1_solution is an axiom
- *answer to Putnam 1977 A3* `PutnamBench.putnam_1977_a3_solution`: PutnamBench.putnam_1977_a3_solution is an axiom
- *answer to Putnam 1977 A6* `PutnamBench.putnam_1977_a6_solution`: PutnamBench.putnam_1977_a6_solution is an axiom
- *answer to Putnam 1978 A3* `PutnamBench.putnam_1978_a3_solution`: PutnamBench.putnam_1978_a3_solution is an axiom
- *answer to Putnam 1979 A1* `PutnamBench.putnam_1979_a1_solution`: PutnamBench.putnam_1979_a1_solution is an axiom
- *answer to Putnam 1979 A4* `PutnamBench.putnam_1979_a4_solution`: PutnamBench.putnam_1979_a4_solution is an axiom
- *rational function answering Putnam 1977 A4* `PutnamBench.putnam_1977_a4_solution`: PutnamBench.putnam_1977_a4_solution is an axiom
- *sequence of polynomials with integer coefficients answering Putnam 1975 A4* `PutnamBench.putnam_1975_a4_solution`: PutnamBench.putnam_1975_a4_solution is an axiom
