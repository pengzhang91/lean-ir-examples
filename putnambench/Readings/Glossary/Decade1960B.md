# Glossary · The 1960s, B problems (45 problems)

Definitions of the labels in [the Decade1960B readings](../Decade1960B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 1963 B1* `PutnamBench.putnam_1963_b1_solution`: PutnamBench.putnam_1963_b1_solution is an axiom
- *answer to Putnam 1963 B2* `PutnamBench.putnam_1963_b2_solution`: PutnamBench.putnam_1963_b2_solution is an axiom
- *answer to Putnam 1963 B3* `PutnamBench.putnam_1963_b3_solution`: PutnamBench.putnam_1963_b3_solution is an axiom
- *answer to Putnam 1964 B4* `PutnamBench.putnam_1964_b4_solution`: PutnamBench.putnam_1964_b4_solution is an axiom
- *answer to Putnam 1965 B1* `PutnamBench.putnam_1965_b1_solution`: PutnamBench.putnam_1965_b1_solution is an axiom
- *answer to Putnam 1968 B1* `PutnamBench.putnam_1968_b1_solution`: PutnamBench.putnam_1968_b1_solution is an axiom
- *answer to Putnam 1968 B5* `PutnamBench.putnam_1968_b5_solution`: PutnamBench.putnam_1968_b5_solution is an axiom
- *answer to Putnam 1969 B2* `PutnamBench.putnam_1969_b2_solution`: PutnamBench.putnam_1969_b2_solution is an axiom
- *two operators and a set and a function answering Putnam 1965 B4* `PutnamBench.putnam_1965_b4_solution`: PutnamBench.putnam_1965_b4_solution is an axiom
