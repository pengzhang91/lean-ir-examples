# miniF2F in IR

This project reads the problem statements of miniF2F in Lean 4, as
[google-deepmind/miniF2F](https://github.com/google-deepmind/miniF2F) gives them (commit `f0a20e1`, 500 problems),
as short controlled English: the IR (Intermediate Representation) statement. The Lean kernel checks every IR
statement against the statement's whole type. Next to each one, the pages link to the problem
in google-deepmind/miniF2F.

The pages hold 499 of its 500 problems. 493 have a checked IR statement; for the other six, the page gives the
reason.

**Tool version.** The readings were made with
[ir-tool v0.2](https://github.com/pengzhang91/lean-ir-tool/releases/tag/v0.2). The project's words were proposed and
audited in rounds by Claude (the tool's `Rounds/README.md`); the grammar still writes every reading, and Lean checks
it.

**Signatures.** The core rules of ir-tool v0.2 are all reviewed by the author; the rule cards count only a project's own
signatures, so they show 0. Not signed yet: the project's words (66 labels, 7 frames and 2 phrases such as “a polynomial
over ℂ”). The project has no grammar extension.

[Web pages](https://pengzhang91.github.io/lean-ir-examples/minif2f/Web/index.html) ·
[Reading index](Readings/README.md) · [Check log](Readings/RUN-LOG.md) ·
[Glossary log](Readings/Glossary/RUN-LOG.md) · [Rule cards](RULE-CARDS.md)

## What Lean checks

The tool's README says [how a reading is made and checked](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#how-it-works) and
[what is checked, and what is trusted](https://github.com/pengzhang91/lean-ir-tool/tree/v0.2#what-is-checked-and-what-is-trusted). What is particular to this
example:

- **What a person still checks:** the rule cards ([RULE-CARDS.md](RULE-CARDS.md)), the
  [conventions](https://pengzhang91.github.io/lean-ir-examples/minif2f/Web/conventions.html) and the project's words
  (the signatures above). An italic label stands for one Lean constant; the page's label table says which one.
- **The problems in words** are the comments (docstrings) above the statements in google-deepmind/miniF2F. The pages link
  to them and do not quote them. Most ask a question, and the Lean statement states the answer. Lean does not check them.

## Sources

- The statements are those of `MiniF2F/Test.lean` and `MiniF2F/Valid.lean` in google-deepmind/miniF2F at commit
  `f0a20e1`. The files of the same names here hold each statement twice, copied character for character: as an axiom
  `MiniF2FInput.<Split>.NAME`, and as the theorem `MiniF2F.<Split>.NAME`, proved from the axiom, which the pages read.
  They supply no solutions.
- `MiniF2F/Support.lean` holds what the statements use beyond Mathlib, from
  [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures) at commit `f564f8d`:
  `Real.nthRoot`, word for word, and the marker `answer(…)`, changed only so that it elaborates to the answer itself.
- One problem is on no page: `mathd_numbertheory_543` of the valid set, a sum over the divisors of 30⁴ = 810,000. The
  kernel check of its reading did not finish in our runs. Its variant `mathd_numbertheory_543.variants.Finset.card` is
  read.
- The Lean project is Lean v4.34.1 with Mathlib `d13f23b`, newer than the source's v4.27.0.
- This folder holds the results only. The project's `Tables/`, which the readings and the rule cards name, are not
  included.

## License

The Lean statements are from [google-deepmind/miniF2F](https://github.com/google-deepmind/miniF2F), and `Real.nthRoot`
and `answer(…)` from google-deepmind/formal-conjectures, both under the [Apache License 2.0](../LICENSE).
