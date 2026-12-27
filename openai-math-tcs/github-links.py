"""For the published copy of openai-math-tcs: the reading files (Readings/**/*.md) link each declaration to the Lean
project's copy of its challenge file (../tcs/lean/ComparatorChallenges/, not in the repository). The copies are
byte-identical to openai/math at the pinned commit (adapter.py checks it), so each link is rewritten to that file on
GitHub, same line. Nothing else changes.

    python3 github-links.py EXAMPLE_FOLDER          rewrite the links to GitHub
    python3 github-links.py --undo EXAMPLE_FOLDER   put back the links the tool wrote, byte for byte, so that the
                                                    SHA-256 of each reading file is the one its check log gives
"""
import re
import sys
from pathlib import Path

COMMIT = "3344da59991ed94f9ba711217b29c1d760badfa6"
URL = f"https://github.com/openai/math/blob/{COMMIT}/lean/ComparatorChallenges/"
LOCAL = "tcs/lean/ComparatorChallenges/"
TO_GITHUB = re.compile(r"\]\((?:\.\./)+" + re.escape(LOCAL) + r"([A-Za-z0-9_]+\.lean(?:#L\d+)?)\)")
FROM_GITHUB = re.compile(r"\]\(" + re.escape(URL) + r"([A-Za-z0-9_]+\.lean(?:#L\d+)?)\)")

undo = "--undo" in sys.argv[1:]
args = [a for a in sys.argv[1:] if a != "--undo"]
if len(args) != 1:
    raise SystemExit(__doc__)
readings = Path(args[0]) / "Readings"
files = links = 0
for f in sorted(readings.rglob("*.md")):
    t = f.read_text(encoding="utf-8")
    if undo:
        # The tool writes the path relative to the file's folder: ../../ from Readings/, ../../../ from a subfolder.
        up = "../" * (len(f.relative_to(readings).parts) + 1)
        new, n = FROM_GITHUB.subn(lambda m: f"]({up}{LOCAL}{m.group(1)})", t)
    else:
        new, n = TO_GITHUB.subn(lambda m: f"]({URL}{m.group(1)})", t)
    if n:
        f.write_text(new, encoding="utf-8")
        files += 1
        links += n
print(f"{links} links in {files} files now go to " + ("the Lean project's copies" if undo else f"openai/math at {COMMIT[:7]}"))
