# Glossary · The 2010s, B problems (56 problems)

Definitions of the labels in [the Decade2010B readings](../Decade2010B.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Labels without a checked definition

- *answer to Putnam 2010 B1* `PutnamBench.putnam_2010_b1_solution`: PutnamBench.putnam_2010_b1_solution is an axiom
- *answer to Putnam 2010 B2* `PutnamBench.putnam_2010_b2_solution`: PutnamBench.putnam_2010_b2_solution is an axiom
- *answer to Putnam 2010 B3* `PutnamBench.putnam_2010_b3_solution`: PutnamBench.putnam_2010_b3_solution is an axiom
- *answer to Putnam 2010 B4* `PutnamBench.putnam_2010_b4_solution`: PutnamBench.putnam_2010_b4_solution is an axiom
- *answer to Putnam 2010 B5* `PutnamBench.putnam_2010_b5_solution`: PutnamBench.putnam_2010_b5_solution is an axiom
- *answer to Putnam 2011 B2* `PutnamBench.putnam_2011_b2_solution`: PutnamBench.putnam_2011_b2_solution is an axiom
- *answer to Putnam 2011 B3* `PutnamBench.putnam_2011_b3_solution`: PutnamBench.putnam_2011_b3_solution is an axiom
- *answer to Putnam 2012 B3* `PutnamBench.putnam_2012_b3_solution`: PutnamBench.putnam_2012_b3_solution is an axiom
- *answer to Putnam 2012 B4* `PutnamBench.putnam_2012_b4_solution`: PutnamBench.putnam_2012_b4_solution is an axiom
- *answer to Putnam 2013 B1* `PutnamBench.putnam_2013_b1_solution`: PutnamBench.putnam_2013_b1_solution is an axiom
- *answer to Putnam 2013 B2* `PutnamBench.putnam_2013_b2_solution`: PutnamBench.putnam_2013_b2_solution is an axiom
- *answer to Putnam 2013 B3* `PutnamBench.putnam_2013_b3_solution`: PutnamBench.putnam_2013_b3_solution is an axiom
- *answer to Putnam 2014 B1* `PutnamBench.putnam_2014_b1_solution`: PutnamBench.putnam_2014_b1_solution is an axiom
- *answer to Putnam 2014 B2* `PutnamBench.putnam_2014_b2_solution`: PutnamBench.putnam_2014_b2_solution is an axiom
- *answer to Putnam 2015 B2* `PutnamBench.putnam_2015_b2_solution`: PutnamBench.putnam_2015_b2_solution is an axiom
- *answer to Putnam 2015 B3* `PutnamBench.putnam_2015_b3_solution`: PutnamBench.putnam_2015_b3_solution is an axiom
- *answer to Putnam 2015 B4* `PutnamBench.putnam_2015_b4_solution`: PutnamBench.putnam_2015_b4_solution is an axiom
- *answer to Putnam 2015 B5* `PutnamBench.putnam_2015_b5_solution`: PutnamBench.putnam_2015_b5_solution is an axiom
- *answer to Putnam 2015 B6* `PutnamBench.putnam_2015_b6_solution`: PutnamBench.putnam_2015_b6_solution is an axiom
- *answer to Putnam 2016 B1* `PutnamBench.putnam_2016_b1_solution`: PutnamBench.putnam_2016_b1_solution is an axiom
- *answer to Putnam 2016 B2* `PutnamBench.putnam_2016_b2_solution`: PutnamBench.putnam_2016_b2_solution is an axiom
- *answer to Putnam 2016 B4* `PutnamBench.putnam_2016_b4_solution`: PutnamBench.putnam_2016_b4_solution is an axiom
- *answer to Putnam 2016 B5* `PutnamBench.putnam_2016_b5_solution`: PutnamBench.putnam_2016_b5_solution is an axiom
- *answer to Putnam 2016 B6* `PutnamBench.putnam_2016_b6_solution`: PutnamBench.putnam_2016_b6_solution is an axiom
- *answer to Putnam 2017 B2* `PutnamBench.putnam_2017_b2_solution`: PutnamBench.putnam_2017_b2_solution is an axiom
- *answer to Putnam 2017 B4* `PutnamBench.putnam_2017_b4_solution`: PutnamBench.putnam_2017_b4_solution is an axiom
- *answer to Putnam 2017 B6* `PutnamBench.putnam_2017_b6_solution`: PutnamBench.putnam_2017_b6_solution is an axiom
- *answer to Putnam 2018 B1* `PutnamBench.putnam_2018_b1_solution`: PutnamBench.putnam_2018_b1_solution is an axiom
- *answer to Putnam 2018 B3* `PutnamBench.putnam_2018_b3_solution`: PutnamBench.putnam_2018_b3_solution is an axiom
- *answer to Putnam 2019 B1* `PutnamBench.putnam_2019_b1_solution`: PutnamBench.putnam_2019_b1_solution is an axiom
- *answer to Putnam 2019 B2* `PutnamBench.putnam_2019_b2_solution`: PutnamBench.putnam_2019_b2_solution is an axiom
- *answer to Putnam 2019 B4* `PutnamBench.putnam_2019_b4_solution`: PutnamBench.putnam_2019_b4_solution is an axiom
- *answer to Putnam 2019 B5* `PutnamBench.putnam_2019_b5_solution`: PutnamBench.putnam_2019_b5_solution is an axiom
- *answer to Putnam 2019 B6* `PutnamBench.putnam_2019_b6_solution`: PutnamBench.putnam_2019_b6_solution is an axiom
