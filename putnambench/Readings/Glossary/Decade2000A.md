# Glossary · The 2000s, A problems (48 problems)

Definitions of the labels in [the Decade2000A readings](../Decade2000A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 2000 A1* `PutnamBench.putnam_2000_a1_solution`: PutnamBench.putnam_2000_a1_solution is an axiom
- *answer to Putnam 2001 A3* `PutnamBench.putnam_2001_a3_solution`: PutnamBench.putnam_2001_a3_solution is an axiom
- *answer to Putnam 2002 A1* `PutnamBench.putnam_2002_a1_solution`: PutnamBench.putnam_2002_a1_solution is an axiom
- *answer to Putnam 2002 A6* `PutnamBench.putnam_2002_a6_solution`: PutnamBench.putnam_2002_a6_solution is an axiom
- *answer to Putnam 2003 A1* `PutnamBench.putnam_2003_a1_solution`: PutnamBench.putnam_2003_a1_solution is an axiom
- *answer to Putnam 2003 A3* `PutnamBench.putnam_2003_a3_solution`: PutnamBench.putnam_2003_a3_solution is an axiom
- *answer to Putnam 2003 A6* `PutnamBench.putnam_2003_a6_solution`: PutnamBench.putnam_2003_a6_solution is an axiom
- *answer to Putnam 2004 A1* `PutnamBench.putnam_2004_a1_solution`: PutnamBench.putnam_2004_a1_solution is an axiom
- *answer to Putnam 2005 A2* `PutnamBench.putnam_2005_a2_solution`: PutnamBench.putnam_2005_a2_solution is an axiom
- *answer to Putnam 2005 A5* `PutnamBench.putnam_2005_a5_solution`: PutnamBench.putnam_2005_a5_solution is an axiom
- *answer to Putnam 2006 A1* `PutnamBench.putnam_2006_a1_solution`: PutnamBench.putnam_2006_a1_solution is an axiom
- *answer to Putnam 2006 A4* `PutnamBench.putnam_2006_a4_solution`: PutnamBench.putnam_2006_a4_solution is an axiom
- *answer to Putnam 2006 A5* `PutnamBench.putnam_2006_a5_solution`: PutnamBench.putnam_2006_a5_solution is an axiom
- *answer to Putnam 2007 A1* `PutnamBench.putnam_2007_a1_solution`: PutnamBench.putnam_2007_a1_solution is an axiom
- *answer to Putnam 2007 A2* `PutnamBench.putnam_2007_a2_solution`: PutnamBench.putnam_2007_a2_solution is an axiom
- *answer to Putnam 2007 A3* `PutnamBench.putnam_2007_a3_solution`: PutnamBench.putnam_2007_a3_solution is an axiom
- *answer to Putnam 2007 A4* `PutnamBench.putnam_2007_a4_solution`: PutnamBench.putnam_2007_a4_solution is an axiom
- *answer to Putnam 2008 A4* `PutnamBench.putnam_2008_a4_solution`: PutnamBench.putnam_2008_a4_solution is an axiom
- *answer to Putnam 2009 A1* `PutnamBench.putnam_2009_a1_solution`: PutnamBench.putnam_2009_a1_solution is an axiom
- *answer to Putnam 2009 A2* `PutnamBench.putnam_2009_a2_solution`: PutnamBench.putnam_2009_a2_solution is an axiom
- *answer to Putnam 2009 A3* `PutnamBench.putnam_2009_a3_solution`: PutnamBench.putnam_2009_a3_solution is an axiom
- *answer to Putnam 2009 A4* `PutnamBench.putnam_2009_a4_solution`: PutnamBench.putnam_2009_a4_solution is an axiom
- *answer to Putnam 2009 A5* `PutnamBench.putnam_2009_a5_solution`: PutnamBench.putnam_2009_a5_solution is an axiom
