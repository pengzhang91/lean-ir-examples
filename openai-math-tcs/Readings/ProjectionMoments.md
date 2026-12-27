# Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Declarations: ComparatorChallenges/ProjectionMoments.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

All of the following hold:
- *integrated frame moment estimate* holds.
- *normalized unit-ball moment estimate* holds.
- *all-radii sphere moment estimate* holds.
- *positive cap domination* holds.
- *fixed-offset Riesz density estimate* holds.
- *all-radii block estimate* holds.
- *Haar streaming bound* holds.
- *Riesz streaming bound* holds.
- *cap bound at a fixed stopping time* holds.
- *cap bound summed over stopping times* holds.
- *asymptotic cap bound at a fixed stopping time* holds.
- *asymptotic cap bound summed over stopping times* holds.
- *random-tape realization of kernel learners* holds.
- *subquadratic memory bound for kernel learners* holds.
- *fixed-quadratic memory bound for kernel learners* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ProjectionMoments.lean#L707) · `OAI.ProjectionMoments.main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Haar streaming bound* | `OAI.ProjectionMoments.HaarStreamingCost` |
| *Riesz streaming bound* | `OAI.ProjectionMoments.RieszStreamingCost` |
| *all-radii block estimate* | `OAI.ProjectionMoments.AllRadiiBlockBound` |
| *all-radii sphere moment estimate* | `OAI.ProjectionMoments.AllRadiiSphereMoment` |
| *asymptotic cap bound at a fixed stopping time* | `OAI.ProjectionMoments.CapFixedStoppingAsymptotic` |
| *asymptotic cap bound summed over stopping times* | `OAI.ProjectionMoments.CapTotalStoppingAsymptotic` |
| *cap bound at a fixed stopping time* | `OAI.ProjectionMoments.CapFixedStoppingCost` |
| *cap bound summed over stopping times* | `OAI.ProjectionMoments.CapTotalStoppingCost` |
| *fixed-offset Riesz density estimate* | `OAI.ProjectionMoments.DeterministicOffsetDensity` |
| *fixed-quadratic memory bound for kernel learners* | `OAI.NoiselessRegression.FiniteKernelLearner.FixedQuadraticMemory` |
| *integrated frame moment estimate* | `OAI.ProjectionMoments.IntegratedFrameMoment` |
| *normalized unit-ball moment estimate* | `OAI.ProjectionMoments.NormalizedUnitBallMoment` |
| *positive cap domination* | `OAI.ProjectionMoments.PositiveCapDomination` |
| *random-tape realization of kernel learners* | `OAI.ProjectionMoments.KernelModelBridge` |
| *subquadratic memory bound for kernel learners* | `OAI.NoiselessRegression.FiniteKernelLearner.SubquadraticMemoryWithPointwise` |
