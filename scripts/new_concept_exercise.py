#!/usr/bin/env python3
"""Create the package file and metadata of a concept exercise, and add it to config.json.

Run from the repository root:

    scripts/new_concept_exercise.py CONCEPT NAME BLURB [FORKED_FROM ...]

The slug and the prerequisites come from the concept's entry in the roadmap.
Still to be written by hand: <slug>.wren, <slug>.spec.wren, .meta/exemplar.wren,
.meta/design.md, .docs/instructions.md and .docs/hints.md.
Files that exist are never overwritten.
"""

import json
import re
import subprocess
import sys
from pathlib import Path

ROADMAP = Path("docs/learning-path-development/LEARNING_PATH_ROADMAP.md")
PACKAGE = Path("package.wren")


def main():
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    concept, name, blurb, *forked_from = sys.argv[1:]
    text = ROADMAP.read_text()
    order = re.findall(r"^### `([^`]+)`", text, re.MULTILINE)
    entry = re.search(rf"^### `{re.escape(concept)}`(.*?)(?=^##|\Z)", text, re.MULTILINE | re.DOTALL)
    if not entry:
        sys.exit(f"error: no concept `{concept}` in the roadmap")
    prerequisites = re.findall(r"`([^`]+)`", re.search(r"\*\*Prerequisites\*\*: (.*)", entry.group(1)).group(1))
    slug = re.search(r"\*\*Concept Exercise\*\*: \*[^*]+\* \(`([^`]+)`", entry.group(1))
    if not slug:
        sys.exit(f"error: `{concept}` has no exercise in the roadmap")
    slug = slug.group(1)

    config_path = Path("config.json")
    config = json.loads(config_path.read_text())
    if "concept" not in config["exercises"]:
        config["exercises"] = {"concept": [], **config["exercises"]}
    exercises = config["exercises"]["concept"]
    if any(e["slug"] == slug or concept in e["concepts"] for e in exercises):
        sys.exit(f"error: `{slug}` or `{concept}` is already in config.json")

    target = Path("exercises/concept") / slug
    for directory in (".docs", ".meta"):
        (target / directory).mkdir(parents=True, exist_ok=True)

    def write(path, content):
        if (target / path).exists():
            print(f"kept {target / path}")
        else:
            (target / path).write_text(content)

    # The same as the track's own, but for the name, as scripts/update_testie.sh does it.
    write("package.wren", PACKAGE.read_text().replace('"exercism-wren-track"', f'"exercism/{slug}"'))
    write(".docs/introduction.md.tpl", f"# Introduction\n\n%{{concept:{concept}}}\n")
    meta = {
        "authors": ["colinleach"],
        "files": {
            "solution": [f"{slug}.wren"],
            "test": [f"{slug}.spec.wren"],
            "exemplar": [".meta/exemplar.wren"],
        },
    }
    if forked_from:
        meta["forked_from"] = forked_from
    meta["blurb"] = blurb
    write(".meta/config.json", json.dumps(meta, indent=2, ensure_ascii=False) + "\n")

    uuid = subprocess.run(["bin/configlet", "uuid"], capture_output=True, text=True, check=True).stdout.strip()
    exercises.append({"slug": slug, "name": name, "uuid": uuid, "difficulty": 1, "concepts": [concept],
                      "prerequisites": prerequisites, "status": "wip"})
    # In the roadmap's order; exercises that are not part of it, such as deprecated ones, go last.
    exercises.sort(key=lambda e: order.index(e["concepts"][0]) if e["concepts"] and e["concepts"][0] in order
                   else len(order))
    config_path.write_text(json.dumps(config, indent=2, ensure_ascii=False) + "\n")
    print(f"{target}, prerequisites: {', '.join(prerequisites) or 'none'}")


if __name__ == "__main__":
    main()
