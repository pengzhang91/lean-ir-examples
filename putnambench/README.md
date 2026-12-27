# PutnamBench in IR, with links to the problems in words

This project reads the problem statements of PutnamBench in Lean 4, as
[trishullab/PutnamBench](https://github.com/trishullab/PutnamBench) gives them (commit `5fb50bb`, 672 problems),
as short controlled English: the IR (Intermediate Representation) statement. The Lean kernel checks every IR
statement against the statement's whole type. Next to each one, the pages link to the problem in words, so that a
reader can compare the two.

The pages hold 666 of its 672 problems. 656 have a checked IR statement; for the other ten, the page gives the
tool's message.

**Tool version.** The readings were made with a development version of ir-tool:
[v0.2](https://github.com/pengzhang91/lean-ir-tool/releases/tag/v0.2) with changes planned for the next version. The
project adds a grammar extension, which writes calculus, sets and polynomials as a textbook does. Its rules and the
project's words were proposed and audited in rounds by Claude (the tool's `Rounds/README.md`); the grammar still writes
every reading, and Lean checks it.

**Signatures.** The core rules of ir-tool v0.2 are all reviewed by the author; the rule cards count only a project's own
signatures, so they show 0. Not signed yet: the grammar extension (154 rules, and other English for eleven core rules) and
the project's words (592 labels, 68 frames and 3 phrases such as “a rational function over ℚ”).

[Web pages](https://pengzhang91.github.io/lean-ir-examples/putnambench/Web/index.html) ·
[Reading index](Readings/README.md) · [Check log](Readings/RUN-LOG.md) ·
[Glossary log](Readings/Glossary/RUN-LOG.md) · [Rule cards](RULE-CARDS.md)

## What Lean checks

The tool's README says [how a reading is made and checked](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#how-it-works) and
[what is checked, and what is trusted](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#what-is-checked-and-what-is-trusted). What is particular to this
example:

- **What a person still checks:** the rule cards ([RULE-CARDS.md](RULE-CARDS.md)), the
  [conventions](https://pengzhang91.github.io/lean-ir-examples/putnambench/Web/conventions.html), the grammar extension
  and the project's words (the signatures above). An italic label stands for one Lean constant; the page's label table
  says which one.
- **The problems in words** are the comments (docstrings) above the statements in trishullab/PutnamBench. The pages link
  to them and do not quote them. Lean does not check them.
- **The answers.** About half of the problems ask for an answer, which PutnamBench leaves open in Lean, with the
  expected one in a comment. The pages read it as a label such as *answer to Putnam YYYY XN* and do not show its value.

## Sources

- The statements are those of the files in `lean4/src` of trishullab/PutnamBench at commit `5fb50bb`. `PutnamBench/`
  here holds each statement twice, copied without its comments: as an axiom `PutnamBenchInput.NAME`, and as the
  theorem `PutnamBench.NAME`, proved from the axiom, which the pages read. An answer that the source leaves
  open (`abbrev … := sorry`) is an axiom here. These files supply no solutions.
- Six problems are on no page, as Lean does not accept them with the Mathlib used here: `putnam_1966_a4`,
  `putnam_1971_a4`, `putnam_1987_a4`, `putnam_2021_a1`, `putnam_2022_a5` and `putnam_2025_a3`.
- `Calculus/` holds the Lean side of some words, such as “the area of S”: short names for Mathlib terms, which the
  checked readings import. No statement depends on it.
- The Lean project is Lean v4.34.1 with Mathlib `d13f23b`, newer than the source's v4.33.1.
- This folder holds the results only. The project's `Grammar/`, `Tables/` and `make.py`, which some of the files name,
  are not included, nor is the tool, whose names `IRStatement.natSub` and `IRStatement.natDiv` the checked Lean and
  `Calculus/` use.

## License

The Lean statements are from [trishullab/PutnamBench](https://github.com/trishullab/PutnamBench), whose Lean 4 part is
under the [Apache License 2.0](../LICENSE).
