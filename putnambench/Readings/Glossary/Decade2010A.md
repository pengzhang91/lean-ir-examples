# Glossary · The 2010s, A problems (55 problems)

Definitions of the labels in [the Decade2010A readings](../Decade2010A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 2010 A1* `PutnamBench.putnam_2010_a1_solution`: PutnamBench.putnam_2010_a1_solution is an axiom
- *answer to Putnam 2010 A2* `PutnamBench.putnam_2010_a2_solution`: PutnamBench.putnam_2010_a2_solution is an axiom
- *answer to Putnam 2011 A1* `PutnamBench.putnam_2011_a1_solution`: PutnamBench.putnam_2011_a1_solution is an axiom
- *answer to Putnam 2011 A2* `PutnamBench.putnam_2011_a2_solution`: PutnamBench.putnam_2011_a2_solution is an axiom
- *answer to Putnam 2011 A3* `PutnamBench.putnam_2011_a3_solution`: PutnamBench.putnam_2011_a3_solution is an axiom
- *answer to Putnam 2011 A4* `PutnamBench.putnam_2011_a4_solution`: PutnamBench.putnam_2011_a4_solution is an axiom
- *answer to Putnam 2012 A3* `PutnamBench.putnam_2012_a3_solution`: PutnamBench.putnam_2012_a3_solution is an axiom
- *answer to Putnam 2012 A5* `PutnamBench.putnam_2012_a5_solution`: PutnamBench.putnam_2012_a5_solution is an axiom
- *answer to Putnam 2012 A6* `PutnamBench.putnam_2012_a6_solution`: PutnamBench.putnam_2012_a6_solution is an axiom
- *answer to Putnam 2014 A2* `PutnamBench.putnam_2014_a2_solution`: PutnamBench.putnam_2014_a2_solution is an axiom
- *answer to Putnam 2014 A3* `PutnamBench.putnam_2014_a3_solution`: PutnamBench.putnam_2014_a3_solution is an axiom
- *answer to Putnam 2014 A4* `PutnamBench.putnam_2014_a4_solution`: PutnamBench.putnam_2014_a4_solution is an axiom
- *answer to Putnam 2014 A6* `PutnamBench.putnam_2014_a6_solution`: PutnamBench.putnam_2014_a6_solution is an axiom
- *answer to Putnam 2015 A2* `PutnamBench.putnam_2015_a2_solution`: PutnamBench.putnam_2015_a2_solution is an axiom
- *answer to Putnam 2015 A3* `PutnamBench.putnam_2015_a3_solution`: PutnamBench.putnam_2015_a3_solution is an axiom
- *answer to Putnam 2015 A4* `PutnamBench.putnam_2015_a4_solution`: PutnamBench.putnam_2015_a4_solution is an axiom
- *answer to Putnam 2016 A1* `PutnamBench.putnam_2016_a1_solution`: PutnamBench.putnam_2016_a1_solution is an axiom
- *answer to Putnam 2016 A2* `PutnamBench.putnam_2016_a2_solution`: PutnamBench.putnam_2016_a2_solution is an axiom
- *answer to Putnam 2016 A3* `PutnamBench.putnam_2016_a3_solution`: PutnamBench.putnam_2016_a3_solution is an axiom
- *answer to Putnam 2016 A6* `PutnamBench.putnam_2016_a6_solution`: PutnamBench.putnam_2016_a6_solution is an axiom
- *answer to Putnam 2017 A1* `PutnamBench.putnam_2017_a1_solution`: PutnamBench.putnam_2017_a1_solution is an axiom
- *answer to Putnam 2018 A1* `PutnamBench.putnam_2018_a1_solution`: PutnamBench.putnam_2018_a1_solution is an axiom
- *answer to Putnam 2018 A2* `PutnamBench.putnam_2018_a2_solution`: PutnamBench.putnam_2018_a2_solution is an axiom
- *answer to Putnam 2018 A3* `PutnamBench.putnam_2018_a3_solution`: PutnamBench.putnam_2018_a3_solution is an axiom
- *answer to Putnam 2019 A1* `PutnamBench.putnam_2019_a1_solution`: PutnamBench.putnam_2019_a1_solution is an axiom
- *answer to Putnam 2019 A3* `PutnamBench.putnam_2019_a3_solution`: PutnamBench.putnam_2019_a3_solution is an axiom
- *answer to Putnam 2019 A4* `PutnamBench.putnam_2019_a4_solution`: PutnamBench.putnam_2019_a4_solution is an axiom
- *answer to Putnam 2019 A5* `PutnamBench.putnam_2019_a5_solution`: PutnamBench.putnam_2019_a5_solution is an axiom
