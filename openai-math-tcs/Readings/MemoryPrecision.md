# Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Declarations: ComparatorChallenges/MemoryPrecision.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

All of the following hold:
- *inverse Gram moment estimate* holds.
- *exact projection density estimate* holds.
- *projection law test estimate* holds.
- *regularization L1 convergence estimate* holds.
- *pointwise density estimate* holds.
- *sphere block step estimate* holds.
- *sphere prior success estimate* holds.
- *cube block estimate* holds.
- There is D ∈ ℝ with the following properties:
  - *exp*(1) ≤ D.
  - There is d₀ ∈ ℕ with the following property. 16 ≤ d₀; call this fact hd₀. There is c ∈ ℝ with the following properties:
    - 0 < c.
    - Let d, M and T be natural numbers. Suppose that d₀ ≤ d. Suppose that M ≤ d<sup>2</sup>. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let K be a function from Ω to *finite-state policy*(d, M, T). Suppose that K with the seed law ρ is *admissible for each prior*. All of the following hold:
      - *success probability*(K, ρ, *spherical cube prior*(d), ε) ≤ min(1, *extended positive part*(D<sup>⌊d / 2⌋ · (*number of observation blocks*(T, ⌊⌊d / 2⌋ / 4⌋) + 1)</sup> · ε<sup>(↑⌊d / 2⌋ : ℝ) / 4</sup>)).
      - Suppose that *numeral*(2) / *numeral*(3) ≤ *integral of a nonnegative function*(ρ ⊗ *Gaussian row law*(d, T), (observation ↦ *experiment value*(K, *angle test*(ε), ((signal, observation) : (↥*unit sphere*(d) × Ω × *row family*(d, T)))))) for every member signal of *unit sphere*(d). Then c · (↑d : ℝ) · *natural logarithm*(1 / ε) ≤ (↑T : ℝ).
- There is C ∈ ℝ with the following properties:
  - 0 < C.
  - There is d₀ ∈ ℕ with the following properties:
    - 0 < d₀.
    - Let d, M and T be natural numbers. Suppose that d₀ ≤ d. Let ε ∈ ℝ. Suppose that 0 < ε. Suppose that ε ≤ 1 / 10. Let Ω be a type that is a *measurable space*. Let ρ be an element of *measure*(Ω). Suppose that ρ is *a probability measure*. Let L be a function from Ω to *finite-state policy*(d, M, T). Suppose that L is *admissible* for the seed law ρ and the prior *uniform sphere law*(d). Then *success probability*(L, ρ, *uniform sphere law*(d), ε) ≤ min(1, *extended positive part*((2 · ε · *exp*(C · (1 + (↑M : ℝ) / (↑d : ℝ)<sup>2</sup>) · (↑*number of observation blocks*(T, ⌊(d − 1)₊ / 8⌋) : ℝ)))<sup>((↑d : ℝ) − 1) / 2</sup>)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MemoryPrecision.lean#L771) · `OAI.MemoryPrecision.main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X with the seed law Y is *admissible for each prior*” stands for *admissible for each prior*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Gaussian row law* | `OAI.MemoryPrecision.Kernel.RowLaw` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *admissible* | `OAI.MemoryPrecision.Kernel.Policy.Admissible` |
| *admissible for each prior* | `OAI.MemoryPrecision.Kernel.Policy.ModelAdmissible` |
| *angle test* | `OAI.MemoryPrecision.Kernel.Policy.angleTest` |
| *cube block estimate* | `OAI.MemoryPrecision.CubeBlockStatement` |
| *exact projection density estimate* | `OAI.MemoryPrecision.FiniteDensityStatement` |
| *exp* | `Real.exp` |
| *experiment value* | `OAI.MemoryPrecision.Kernel.Policy.experiment` |
| *extended positive part* | `ENNReal.ofReal` |
| *finite-state policy* | `OAI.MemoryPrecision.Kernel.Policy` |
| *integral of a nonnegative function* | `MeasureTheory.lintegral` |
| *inverse Gram moment estimate* | `OAI.MemoryPrecision.AmbientGramStatement` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *natural logarithm* | `Real.log` |
| *number of observation blocks* | `OAI.MemoryPrecision.Kernel.BlockCount` |
| *numeral* | `OfNat.ofNat` |
| *pointwise density estimate* | `OAI.MemoryPrecision.PointwiseDensityStatement` |
| *projection law test estimate* | `OAI.MemoryPrecision.MeasurableTestStatement` |
| *regularization L1 convergence estimate* | `OAI.MemoryPrecision.JointL1Statement` |
| *row family* | `OAI.MemoryPrecision.Kernel.Rows` |
| *sphere block step estimate* | `OAI.MemoryPrecision.CoefficientStepStatement` |
| *sphere prior success estimate* | `OAI.MemoryPrecision.Kernel.SourceEllipsoidStatement` |
| *spherical cube prior* | `OAI.MemoryPrecision.Kernel.CubePrior` |
| *success probability* | `OAI.MemoryPrecision.Kernel.Policy.Success` |
| *uniform sphere law* | `OAI.MemoryPrecision.Kernel.UniformSphere` |
| *unit sphere* | `OAI.MemoryPrecision.Kernel.Sphere` |
