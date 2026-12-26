#!/usr/bin/env python3
"""Check the concept syllabus's prerequisites, after a change to them.

Run from the repository root:

    scripts/check_prerequisites.py             # errors and warnings, then the tree's shape
    scripts/check_prerequisites.py --strict    # exit 1 on warnings too
    scripts/check_prerequisites.py --quiet     # leave out the shape summary

Errors (exit 1):

- the roadmap and config.json disagree about a concept's exercise or prerequisites
  (a concept with no ✅ in the roadmap may be missing from config.json,
  and one with a ✅ may still be waiting for its exercise);
- a prerequisite is unknown, docs-only (in config.json), or makes a cycle;
- the roadmap lists a concept before one of its prerequisites;
- a `concept-` link points to a concept that does not exist;
- a concept's introduction.md, or an exercise's instructions.md or hints.md,
  links to a concept that is not up its prerequisite chain.

Warnings (heuristic):

- an exemplar uses a feature, found by a pattern, of a concept that is not up
  its exercise's prerequisite chain.
  Known, documented exceptions are listed in ALLOWED below.
  FEATURES needs a pattern for each concept whose exercise is written, if one can be.

Info: direct prerequisites that a longer path already implies, which a taller,
narrower tree could drop; and the depth and width of the tree.

The ancestors of a concept come from the roadmap's **Prerequisites** lines,
which, for concepts with an exercise, must match config.json.
"""

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROADMAP = Path("docs/learning-path-development/LEARNING_PATH_ROADMAP.md")
CONFIG = Path("config.json")
CONCEPTS_DIR = Path("concepts")
EXERCISES_DIR = Path("exercises/concept")

ENTRY = re.compile(r"^### `([^`]+)`")
PREREQS = re.compile(r"^- \*\*Prerequisites\*\*: (.*)$")
EXERCISE = re.compile(r"^- \*\*Concept Exercise\*\*: (.*)$")
EXERCISE_SLUG = re.compile(r"^\*[^*]+\* \(`([^`]+)`")
CONCEPT_LINK = re.compile(r"^\[(concept-[^\]]+)\]:\s*https://exercism\.org/tracks/wren/concepts/([a-z0-9-]+)\s*$",
                          re.MULTILINE)

# Patterns that show an exemplar uses a concept's features.
# They run on code with comments and string literals removed, one line at a time.
# Docs-only concepts are left out: no exercise can have them as prerequisites.
# A slug that is not in the roadmap is ignored. Test each pattern when its concept's exercise is written.
FEATURES = {
    "booleans": r"&&|\|\||!(?!=)|\b(?:true|false)\b",
    "conditionals": r"\bif\b|\?.*:| (?:==|!=|<=|>=|<|>) ",
    "bitwise-operations": r"<<|>>|\^|~| & | \| ",
    "loops": r"\b(?:while|for) ?\(",
    "ranges": r"\.\.",
    "strings": r'""',
    "lists": r"(?:^|[(=,:] ?|return )\[|\bList\b",
    "maps": r"(?:[(=] ?|return )\{(?:\}|$|[^|]*:)|\bMap\b|\.containsKey\(",
    "null": r"\bnull\b",
    "classes": r"^\s*construct\b|(?<!\w)_[a-z]\w*",
    "static-fields": r"(?<!\w)__[a-z]\w*",
    "getters-setters": r"^\s*(?:static )?(?:\w+|\[\w[\w, ]*\]) ?= ?\(\w+\)|^\s*\[\w[\w, ]*\] ?\{",
    "inheritance": r"^\s*class \w+ is\b|\bsuper\b",
    "operator-overloading": r"^\s*(?:[-+*/%<>~!&|^]|[<>=!]=|\.\.\.?) ?(?:\(\w+\) ?)?\{",
    "functions": r"\bFn\b|\.call\(|[)\w] ?\{ ?\|",  # no pattern can tell a closure from another function
    "sequences": r"\.(?:map|where|each|any|all|take|skip)\b",
    "custom-sequences": r"\biterat(?:e|orValue)\(|\bis Sequence\b",
    "fibers": r"\bFiber\.yield\b",
    "reduce": r"\.reduce\b",
    "sorting": r"\.sort\b",
    "string-methods": r"\.(?:startsWith|endsWith|replace|split|trim|trimStart|trimEnd)\b",
    "code-points": r"\.(?:codePoints|bytes|fromCodePoint|fromByte)\b",
    "errors": r"\bFiber\.abort\b|\.try\(",
    "type-checking": r"^(?!\s*class\b).*\bis \w|\.type\b",
    "randomness": r"\bRandom\b",
}

# (exercise, concept): why an exemplar may use a concept outside its chain.
ALLOWED = {
}


def parse_roadmap():
    if not ROADMAP.exists():
        sys.exit(f"error: {ROADMAP} not found; run this from the repository root, "
                 f"after the syllabus-design skill has created the roadmap")
    entries = {}
    order = []
    current = None
    for line in ROADMAP.read_text().splitlines():
        m = ENTRY.match(line)
        if m:
            current = {"prereqs": [], "exercise": None, "done": "✅" in line}
            entries[m.group(1)] = current
            order.append(m.group(1))
            continue
        if line.startswith("## "):
            current = None
        if current is None:
            continue
        m = PREREQS.match(line)
        if m:
            current["prereqs"] = re.findall(r"`([^`]+)`", m.group(1))
        m = EXERCISE.match(line)
        if m:
            slug = EXERCISE_SLUG.match(m.group(1))
            current["exercise"] = slug.group(1) if slug else None
    return entries, order


def strip_code(text):
    """Wren code, one string per line, with comments and string literals removed.

    Each string literal becomes "", followed by the code of its interpolations,
    each in parentheses. Line numbers are kept.
    """
    out = []

    def skip_comment(i):
        depth, start = 0, i
        while i < len(text):  # block comments nest
            if text.startswith("/*", i):
                depth, i = depth + 1, i + 2
            elif text.startswith("*/", i):
                depth, i = depth - 1, i + 2
                if not depth:
                    break
            else:
                i += 1
        out.append("\n" * text.count("\n", start, i))
        return i

    def skip_string(i):
        out.append('""')
        if text.startswith('"""', i):  # a raw string, with no escapes or interpolation
            end = text.find('"""', i + 3)
            end = len(text) if end < 0 else end + 3
            out.append("\n" * text.count("\n", i, end))
            return end
        i += 1
        while i < len(text) and text[i] != '"':
            if text.startswith("%(", i):
                out.append(" (")
                i = code(i + 2, nested=True)
                out.append(") ")
                continue
            if text[i] == "\n":
                out.append("\n")
            i += 2 if text[i] == "\\" else 1
        return i + 1

    def code(i, nested=False):
        depth = 0
        while i < len(text):
            if text.startswith("//", i):
                end = text.find("\n", i)
                i = len(text) if end < 0 else end
            elif text.startswith("/*", i):
                i = skip_comment(i)
            elif text[i] == '"':
                i = skip_string(i)
            elif nested and text[i] == ")" and not depth:
                return i + 1
            else:
                depth += {"(": 1, ")": -1}.get(text[i], 0)
                out.append(text[i])
                i += 1
        return i

    code(0)
    return "".join(out).splitlines()


def exemplar_path(exercise_dir):
    """The exemplar named in the exercise's .meta/config.json, or the usual path."""
    try:
        files = json.loads((exercise_dir / ".meta" / "config.json").read_text())["files"]
        return exercise_dir / files["exemplar"][0]
    except (OSError, ValueError, KeyError, IndexError):
        return exercise_dir / ".meta" / "exemplar.wren"


def concepts_used(path, roadmap):
    used = defaultdict(list)
    for number, line in enumerate(strip_code(path.read_text()), 1):
        for concept, pattern in FEATURES.items():
            if concept in roadmap and re.search(pattern, line):
                used[concept].append(number)
    return used


def main():
    strict = "--strict" in sys.argv
    quiet = "--quiet" in sys.argv
    errors, warnings, info = [], [], []
    waiting = []  # concepts with docs, but no exercise yet

    roadmap, order = parse_roadmap()
    config = json.loads(CONFIG.read_text())
    config_concepts = {c["slug"] for c in config.get("concepts", [])}
    exercises = {}  # concept -> config entry
    for ex in config["exercises"].get("concept", []):
        if ex.get("status") == "deprecated":
            continue
        if len(ex["concepts"]) != 1:
            errors.append(f"`{ex['slug']}` teaches {len(ex['concepts'])} concepts, not one: {ex['concepts']}")
        for c in ex["concepts"]:
            if c in exercises:
                errors.append(f"`{c}` is taught by both `{exercises[c]['slug']}` and `{ex['slug']}`")
            exercises[c] = ex
    docs_only = {c for c, e in roadmap.items() if e["exercise"] is None}

    # The two sources agree.
    for c in sorted(config_concepts - roadmap.keys()):
        errors.append(f"concept `{c}` is in config.json but not in the roadmap")
    # An entry without a ✅ is still planned, and need not be in config.json yet.
    planned = {c for c, e in roadmap.items() if not e["done"]}
    for c in sorted(roadmap.keys() - config_concepts - planned):
        errors.append(f"concept `{c}` is in the roadmap but not in config.json")
    for c, entry in roadmap.items():
        for p in entry["prereqs"]:
            if p not in roadmap:
                errors.append(f"`{c}`: unknown prerequisite `{p}` in the roadmap")
        ex = exercises.get(c)
        if entry["exercise"] is None:
            if ex:
                errors.append(f"`{c}` is docs only in the roadmap, but `{ex['slug']}` teaches it in config.json")
            continue
        if not ex:
            if c not in planned:
                waiting.append(c)
            continue
        if ex["slug"] != entry["exercise"]:
            errors.append(f"`{c}` is taught by `{entry['exercise']}` in the roadmap, by `{ex['slug']}` in config.json")
        if set(entry["prereqs"]) != set(ex["prerequisites"]):
            errors.append(f"`{c}` ({ex['slug']}): prerequisites differ: roadmap {sorted(entry['prereqs'])}, "
                          f"config.json {sorted(ex['prerequisites'])}")
        for p in ex["prerequisites"]:
            if p in docs_only:
                errors.append(f"`{ex['slug']}` lists the docs-only concept `{p}` as a prerequisite, "
                              f"so it can never unlock")

    prereqs = {c: [p for p in e["prereqs"] if p in roadmap] for c, e in roadmap.items()}

    # Ancestors, with cycle detection.
    ancestors = {}

    def find(c, path=()):
        if c in ancestors:
            return ancestors[c]
        if c in path:
            errors.append("the prerequisite graph has a cycle: " + " -> ".join(path + (c,)))
            return set()
        result = set()
        for p in prereqs[c]:
            result |= {p} | find(p, path + (c,))
        ancestors[c] = result
        return result

    for c in order:
        find(c)

    position = {c: i for i, c in enumerate(order)}
    for c in order:
        for p in prereqs[c]:
            if position[p] > position[c]:
                errors.append(f"the roadmap lists `{c}` before its prerequisite `{p}`")

    # Links.
    def check_links(path, allowed, rule):
        if not path.exists():
            return
        for label, target in CONCEPT_LINK.findall(path.read_text()):
            if target not in roadmap:
                errors.append(f"{path}: [{label}] links to unknown concept `{target}`")
            elif allowed is not None and target not in allowed:
                errors.append(f"{path}: [{label}] links to `{target}`, which is not {rule}")

    for c in order:
        chain = ancestors.get(c, set())
        check_links(CONCEPTS_DIR / c / "introduction.md", chain, f"up the prerequisite chain of `{c}`")
        check_links(CONCEPTS_DIR / c / "about.md", None, "")
        ex = exercises.get(c)
        if ex:
            docs = EXERCISES_DIR / ex["slug"] / ".docs"
            for name in ("instructions.md", "hints.md"):
                check_links(docs / name, chain | {c}, f"`{c}` or up its prerequisite chain")

    # Features the exemplars use.
    for c in order:
        ex = exercises.get(c)
        if not ex:
            continue
        exemplar = exemplar_path(EXERCISES_DIR / ex["slug"])
        if not exemplar.exists():
            errors.append(f"{exemplar} is missing")
            continue
        chain = ancestors.get(c, set()) | {c, order[0]}
        for concept, lines in sorted(concepts_used(exemplar, roadmap).items()):
            if concept in chain or (ex["slug"], concept) in ALLOWED:
                continue
            shown = ", ".join(map(str, lines[:5])) + (", ..." if len(lines) > 5 else "")
            warnings.append(f"{exemplar}: uses `{concept}`, which is not up the chain of `{c}` (lines {shown})")

    # Shape.
    for c in order:
        for p in prereqs[c]:
            if any(p in ancestors.get(q, set()) for q in prereqs[c] if q != p):
                info.append(f"`{c}`: prerequisite `{p}` is implied by a longer path")

    for message in errors:
        print(f"error: {message}")
    for message in warnings:
        print(f"warning: {message}")
    for message in info:
        print(f"info: {message}")

    if not quiet and not any("cycle" in e for e in errors):
        depth = {}

        def find_depth(c):
            if c not in depth:
                depth[c] = 1 + max((find_depth(p) for p in prereqs[c]), default=0)
            return depth[c]

        with_exercise = [c for c in order if c not in docs_only]
        levels = defaultdict(list)
        for c in with_exercise:
            levels[find_depth(c)].append(c)
        print(f"\nTree of the {len(with_exercise)} concepts with an exercise: "
              f"depth {max(levels)}, widest level {max(len(v) for v in levels.values())}")
        for d in sorted(levels):
            print(f"  {d:2}: {', '.join(levels[d])}")

    if not quiet and waiting:
        print(f"\nWaiting for an exercise ({len(waiting)}): {', '.join(waiting)}")
    print(f"\n{len(errors)} errors, {len(warnings)} warnings")
    sys.exit(1 if errors or (strict and warnings) else 0)


if __name__ == "__main__":
    main()
