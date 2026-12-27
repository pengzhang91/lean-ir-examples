# Memory–sample lower bounds for noiseless Gaussian regression (result 140)

Declarations: ComparatorChallenges/PosteriorReplicas.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `source_main`

All of the following hold:
- *equal-label identity* holds.
- *density form of the equal-label identity* holds.
- *Gaussian comparison block bound* holds.
- *distance comparison block bound* holds.
- *Haar comparison block bound* holds.
- *synthetic comparison block bound* holds.
- *incidence comparison block bound* holds.
- *memory-sample lower bound for joint kernel experiments* holds.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PosteriorReplicas.lean#L447) · `OAI.PosteriorReplicas.source_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Gaussian comparison block bound* | `OAI.PosteriorReplicas.GaussianReplicaBlock` |
| *Haar comparison block bound* | `OAI.PosteriorReplicas.HaarReplicaBlock` |
| *density form of the equal-label identity* | `OAI.PosteriorReplicas.EqualLabelVersions` |
| *distance comparison block bound* | `OAI.PosteriorReplicas.DistanceReplicaBlock` |
| *equal-label identity* | `OAI.PosteriorReplicas.EqualLabelMeasureIdentity` |
| *incidence comparison block bound* | `OAI.PosteriorReplicas.IncidenceReplicaBlock` |
| *memory-sample lower bound for joint kernel experiments* | `OAI.PosteriorRegression.KernelSubquadraticMemory` |
| *synthetic comparison block bound* | `OAI.PosteriorReplicas.SyntheticReplicaBlock` |
