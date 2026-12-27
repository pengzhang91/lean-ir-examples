# Glossary · The 2020s, A problems (32 problems)

Definitions of the labels in [the Decade2020A readings](../Decade2020A.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *b*

All of the following hold:
- *b*(0) = 0.
- *b*(n + 1) = 2 · *b*(n)<sup>2</sup> + *b*(n) + 1 for every n ∈ ℕ.

[Lean definition](../../PutnamBench/Decade2020A.lean#L600) · `PutnamBench.b`

## *f*

Let n ∈ ℕ. Let s be a function from {0, …, n − 1} to ℤ<sup>×</sup>.

By definition, *f*(n, s) = (the number of permutations σ of {0, …, n} such that 0 < *underlying element*(s(i)) · (σ(*successor*(i)) − σ(*inclusion*(i))) for every i ∈ {0, …, n − 1}).

[Lean definition](../../PutnamBench/Decade2020A.lean#L583) · `PutnamBench.f`

## *number of ones*

All of the following hold:
- *number of ones*([]) = 0.
- Let h ∈ ℕ. Let t be a list of natural numbers. Then *number of ones*(*list with first entry*(h, t)) = (*number of ones*(t) + 1 if h = 1, and *number of ones*(t) otherwise).

[Lean definition](../../PutnamBench/Decade2020A.lean#L364) · `PutnamBench.num_ones`

## Labels without a checked definition

- *answer to Putnam 2020 A1* `PutnamBench.putnam_2020_a1_solution`: PutnamBench.putnam_2020_a1_solution is an axiom
- *answer to Putnam 2020 A2* `PutnamBench.putnam_2020_a2_solution`: PutnamBench.putnam_2020_a2_solution is an axiom
- *answer to Putnam 2020 A3* `PutnamBench.putnam_2020_a3_solution`: PutnamBench.putnam_2020_a3_solution is an axiom
- *answer to Putnam 2020 A5* `PutnamBench.putnam_2020_a5_solution`: PutnamBench.putnam_2020_a5_solution is an axiom
- *answer to Putnam 2020 A6* `PutnamBench.putnam_2020_a6_solution`: PutnamBench.putnam_2020_a6_solution is an axiom
- *answer to Putnam 2021 A2* `PutnamBench.putnam_2021_a2_solution`: PutnamBench.putnam_2021_a2_solution is an axiom
- *answer to Putnam 2021 A3* `PutnamBench.putnam_2021_a3_solution`: PutnamBench.putnam_2021_a3_solution is an axiom
- *answer to Putnam 2021 A4* `PutnamBench.putnam_2021_a4_solution`: PutnamBench.putnam_2021_a4_solution is an axiom
- *answer to Putnam 2021 A5* `PutnamBench.putnam_2021_a5_solution`: PutnamBench.putnam_2021_a5_solution is an axiom
- *answer to Putnam 2021 A6* `PutnamBench.putnam_2021_a6_solution`: PutnamBench.putnam_2021_a6_solution is an axiom
- *answer to Putnam 2022 A1* `PutnamBench.putnam_2022_a1_solution`: PutnamBench.putnam_2022_a1_solution is an axiom
- *answer to Putnam 2022 A2* `PutnamBench.putnam_2022_a2_solution`: PutnamBench.putnam_2022_a2_solution is an axiom
- *answer to Putnam 2022 A4* `PutnamBench.putnam_2022_a4_solution`: PutnamBench.putnam_2022_a4_solution is an axiom
- *answer to Putnam 2022 A6* `PutnamBench.putnam_2022_a6_solution`: PutnamBench.putnam_2022_a6_solution is an axiom
- *answer to Putnam 2023 A1* `PutnamBench.putnam_2023_a1_solution`: PutnamBench.putnam_2023_a1_solution is an axiom
- *answer to Putnam 2023 A2* `PutnamBench.putnam_2023_a2_solution`: PutnamBench.putnam_2023_a2_solution is an axiom
- *answer to Putnam 2023 A3* `PutnamBench.putnam_2023_a3_solution`: PutnamBench.putnam_2023_a3_solution is an axiom
- *answer to Putnam 2023 A5* `PutnamBench.putnam_2023_a5_solution`: PutnamBench.putnam_2023_a5_solution is an axiom
- *answer to Putnam 2023 A6* `PutnamBench.putnam_2023_a6_solution`: PutnamBench.putnam_2023_a6_solution is an axiom
- *answer to Putnam 2024 A1* `PutnamBench.putnam_2024_a1_solution`: PutnamBench.putnam_2024_a1_solution is an axiom
- *answer to Putnam 2024 A2* `PutnamBench.putnam_2024_a2_solution`: PutnamBench.putnam_2024_a2_solution is an axiom
- *answer to Putnam 2024 A3* `PutnamBench.putnam_2024_a3_solution`: PutnamBench.putnam_2024_a3_solution is an axiom
- *answer to Putnam 2024 A4* `PutnamBench.putnam_2024_a4_solution`: PutnamBench.putnam_2024_a4_solution is an axiom
- *answer to Putnam 2024 A5* `PutnamBench.putnam_2024_a5_solution`: PutnamBench.putnam_2024_a5_solution is an axiom
- *answer to Putnam 2024 A6* `PutnamBench.putnam_2024_a6_solution`: PutnamBench.putnam_2024_a6_solution is an axiom
- *answer to Putnam 2025 A2* `PutnamBench.putnam_2025_a2_solution`: PutnamBench.putnam_2025_a2_solution is an axiom
- *answer to Putnam 2025 A4* `PutnamBench.putnam_2025_a4_solution`: PutnamBench.putnam_2025_a4_solution is an axiom
- *answer to Putnam 2025 A5* `PutnamBench.putnam_2025_a5_solution`: PutnamBench.putnam_2025_a5_solution is an axiom

## Labels

| Label | Lean constant |
|---|---|
| *b* | `PutnamBench.b` |
| *f* | `PutnamBench.f` |
| *inclusion* | `Fin.castSucc` |
| *list with first entry* | `List.cons` |
| *number of ones* | `PutnamBench.num_ones` |
| *successor* | `Fin.succ` |
| *underlying element* | `Units.val` |
