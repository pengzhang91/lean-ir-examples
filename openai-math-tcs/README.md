# openai/math TCS challenges in IR

This project reads the theorem statements of Comparator challenges in theoretical computer science, as
[openai/math](https://github.com/openai/math) gives them in Lean 4 (`lean/ComparatorChallenges`, commit `3344da5`),
as short controlled English: the IR (Intermediate Representation) statement. The Lean kernel checks every IR
statement against the statement's whole type. Next to each one, the pages quote what openai/math says about the
result.

The pages hold 95 challenges, one page each, with 132 theorem statements. 130 have a checked IR statement; for the
other two, on the pages TruffetCounterexample and ChoicelessPolynomialTime, the page gives the reason.

**Tool version.** The readings were made with
[ir-tool v0.2](https://github.com/pengzhang91/lean-ir-tool/releases/tag/v0.2). The project's words and its grammar
extension (four rules for integrals and product measures) were proposed and audited in rounds by Claude (the tool's
`Rounds/README.md`); the grammar still writes every reading, and Lean checks it.

**Signatures.** The core rules of ir-tool v0.2 are all reviewed by the author; the rule cards count only a project's own
signatures, so they show 0. Not signed yet: the grammar extension (4 rules) and the project's words (2,812 labels,
276 frames and 1 phrase).

[Web pages](https://pengzhang91.github.io/lean-ir-examples/openai-math-tcs/Web/index.html) ·
[Reading index](Readings/README.md) · [Check log](Readings/RUN-LOG.md) ·
[Glossary log](Readings/Glossary/RUN-LOG.md) · [Rule cards](RULE-CARDS.md)

## What Lean checks

The tool's README says [how a reading is made and checked](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#how-it-works) and
[what is checked, and what is trusted](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#what-is-checked-and-what-is-trusted). What is particular to this
example:

- **Definitions.** The statements rest on openai/math's own definitions, so each page also reads those its statements
  reach, and Lean checks these readings too. Counted page by page, 3,063 of 3,120 labels of openai/math constants have
  a checked definition (a structure's fields and constructors count with the structure).
- **What a person still checks:** the rule cards ([RULE-CARDS.md](RULE-CARDS.md)), the
  [conventions](https://pengzhang91.github.io/lean-ir-examples/openai-math-tcs/Web/conventions.html), the grammar
  extension and the project's words (the signatures above). An italic label stands for one Lean constant; the page's
  label table says which one.
- **The descriptions** are quoted from openai/math's `lean/docs`. Lean does not check them.

## Sources

- The statements and definitions are those of the files in `lean/ComparatorChallenges` of openai/math at commit
  `3344da5`. These files leave the proofs open, and the pages do not read proofs.
- `EditApproximation` is on no page: its Lean file has 19,169 lines, more than the other 95 together.
- The Lean project is Lean v4.34.1 with Mathlib `d13f23b`.
- The links in `Readings/` go to openai/math on GitHub. The tool wrote them to local copies of the same files, and the
  SHA-256 values in the check logs and on the pages are of the files with those links:
  `python3 github-links.py --undo .` restores them byte for byte.
- This folder holds the results only. The Lean project and the project's `Tables/` and `Grammar/`, which the readings
  and the rule cards name, are not included.

## License

The Lean statements and definitions, and the descriptions quoted from `lean/docs`, are from
[openai/math](https://github.com/openai/math), under the [Apache License 2.0](../LICENSE).
