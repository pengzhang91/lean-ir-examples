# Examples of ir-tool

Lean projects read with [ir-tool](https://github.com/pengzhang91/lean-ir-tool), which reads the statements of a Lean
project as controlled English, the IR (Intermediate Representation) statement. Each folder holds the results for one
project: its web pages, its readings with their check logs, and its rule cards.

[Web pages of the three examples](https://pengzhang91.github.io/lean-ir-examples/)

| Example | Statements on the pages | With a checked IR statement | Read with |
|---|---:|---:|---|
| [TCS challenges by OpenAI](openai-math-tcs/README.md), from [openai/math](https://github.com/openai/math) | 132, of 95 challenges | 130 | ir-tool v0.2 |
| [miniF2F](minif2f/README.md), from [google-deepmind/miniF2F](https://github.com/google-deepmind/miniF2F) | 499 of 500 | 493 | ir-tool v0.2 |
| [PutnamBench](putnambench/README.md), from [trishullab/PutnamBench](https://github.com/trishullab/PutnamBench) | 666 of 672 | 656 | a development version after v0.2 |

**What is checked.** The tool parses each saved IR statement back into Lean, and the Lean kernel checks the result
against the whole type of the original statement. This does not show that the theorem is true, that the Lean statement
says what the problem in words says, or how a reader understands the words.

**Not signed yet.** Each project's own words and grammar rules were proposed and audited by Claude; no person has
signed them yet.

The ir-tool repository has more examples: see
[More examples](https://github.com/pengzhang91/lean-ir-tool#more-examples) in its README.

## License

[Apache License 2.0](LICENSE). Each example's README names the sources of its Lean statements and their licenses.
