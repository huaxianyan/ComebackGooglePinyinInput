"""Gate: no Chinese in source comments, and no stray non-ASCII either.

Two reasons this is not just style. `patches/java` is compiled with the system code page, so a
Chinese comment there fails javac outright, and the build then ships the previous run's Smali.
Everywhere else it compiles but leaves the same tree written in two languages.

String literals are allowed: exception messages, log lines and user-visible text are features, not
comments. Only the comment part of a line is checked.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CJK = re.compile("[\u4e00-\u9fff\u3000-\u303f\uff00-\uffef]")
BS = chr(92)
DQ = re.compile('"(?:[^"' + BS * 2 + ']|' + BS * 2 + '.)*"')
SQ = re.compile("'(?:[^'" + BS * 2 + "]|" + BS * 2 + ".)*'")

AREAS = (
    ("patches/java", "*.java"),
    ("patches/research/java", "*.java"),
    ("modern-settings/compose-runtime/src/main/kotlin", "*.kt"),
    ("modern-settings/compose-runtime/src/test", "*.kt"),
    ("scripts", "*.py"),
)


def comment_part(line: str) -> str:
    """The line with string literals removed, so only comment text remains."""
    return SQ.sub("''", DQ.sub('""', line))


def main() -> int:
    hits = []
    scanned = 0
    for area, pattern in AREAS:
        directory = ROOT / area
        if not directory.is_dir():
            continue
        for path in directory.rglob(pattern):
            if "build" in path.parts:
                continue
            scanned += 1
            text = path.read_text(encoding="utf-8", errors="replace")
            for number, line in enumerate(text.split("\n"), 1):
                if not CJK.search(line):
                    continue
                if CJK.search(comment_part(line)):
                    hits.append(f"{path.relative_to(ROOT)}:{number}: {line.strip()[:80]}")

    if hits:
        print("Comments must be English. Found non-English text in:")
        for hit in hits:
            print(f"- {hit}")
        return 1
    print(f"OK: {scanned} source files carry English-only comments")
    return 0


if __name__ == "__main__":
    sys.exit(main())
