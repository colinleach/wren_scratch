#!/usr/bin/env python3
"""Run every Wren example in the concept docs, in the test runner's image.

Run from the repository root:

    scripts/check_concept_docs.py [-v] [CONCEPT ...]   # default: every concept
    scripts/check_concept_docs.py FILE.md ...          # or single files

Each block marked `wren` is a program. A block that does not work by itself is tried
again after the earlier blocks of its file, so it may use their variables and classes.
It may define their names again.

- `EXPRESSION // => VALUE` checks the value, as `System.print` shows it.
  So does `var NAME = EXPRESSION // => VALUE`.
- `System.print(...) // => TEXT` checks what is printed. More lines of output go on
  lines of their own that start with `// => `, as does the output of a loop.
- `// Error: MESSAGE` means that the block must stop with an error that contains the
  message, either before it runs (a compile error) or while it runs. Results before a
  runtime error are checked too.

The expression must be on one line: Wren has no way to end a statement but a new line,
so the last line of a longer one, such as `.toList`, cannot be printed by itself.
A block marked as anything else, such as `text` or `wren-ignore`, is not checked.
"""

import argparse
import re
import shutil
import sys
import tempfile
from pathlib import Path

sys.dont_write_bytecode = True
from wren_runner import docker  # noqa: E402

CONCEPTS = Path("concepts")
BLOCK = re.compile(r"^( *)```wren\n(.*?)^ *```$", re.MULTILINE | re.DOTALL)
RESULT = re.compile(r"^(.*?)\s*// => ?(.*)$")
VAR = re.compile(r"^\s*var\s+(\w+)\s*=")
EXPECTED = re.compile(r"[ \t]*// Error: (.*)$", re.MULTILINE)
# Lines that are not a complete expression, so their output is checked, not their value.
STATEMENT = re.compile(r"System\.(?:print|write)|(?:for|while|if|return|break|continue|import|class)\b|[.})\]]|.*[{(\[,|]$")
VARIABLE = re.compile(r"^var (\w+)\b( *=)?", re.MULTILINE)
CLASS = re.compile(r"^(?:foreign )?class (\w+)", re.MULTILINE)
IMPORT = re.compile(r"^import .*$", re.MULTILINE)
MARK = "@@{}@@"
MARKED = re.compile(r'^System\.print\("@@\d+@@"\)$', re.MULTILINE)

# Runs /mnt/in/*.wren in parallel, and prints every file they write. Modules are in /mnt/in/modules/.
SCRIPT = r"""
mkdir /work && cd /work && cp /mnt/in/*.wren . && ln -s /opt/test-runner/wren_modules wren_modules
[ -d /mnt/in/modules ] && cp /mnt/in/modules/*.wren .
cat >one.sh <<'EOF'
name=$(basename "$1" .wren)
timeout 5 wrenc "$name.wren" >"$name.out" 2>"$name.err" </dev/null; echo $? >"$name.status"
EOF
ls /mnt/in/*.wren | xargs -P 8 -n 1 sh one.sh
for f in *.out *.err *.status; do printf '\036%s\037' "$f"; cat "$f"; done
exit 0
"""


def shorten(text, limit=8):
    lines = text.splitlines()
    return "\n".join(lines[:limit] + ["    ..."] * (len(lines) > limit))


def squash(text):
    return " ".join(text.split())


def instrument(code):
    """Return the code with its results printed after marks, and a list of (line, source, expected)."""
    out, checks = [], []
    for number, line in enumerate(code.splitlines()):
        m = RESULT.match(line)
        if not m:
            out.append(line)
            continue
        source, want = m.group(1).strip(), m.group(2).rstrip()
        # A line of its own continues the result just above, or gives the output of the code before it.
        if not source and checks and checks[-1][3] == number - 1:
            line_, text, expected, _ = checks[-1]
            checks[-1] = (line_, text, expected + "\n" + want, number)
            continue
        if named := VAR.match(source):
            out += [source, f"System.print({named.group(1)})"]
        elif source and not STATEMENT.match(source):
            out.append(f"System.print({source})")
        elif source:
            out.append(source)
        out.append(f'System.print("{MARK.format(len(checks))}")')
        checks.append((number, source or "(output)", want, number))
    return "\n".join(out), [check[:3] for check in checks]


def parse(text):
    """Return the blocks of a Markdown file, as dicts."""
    blocks = []
    for m in BLOCK.finditer(text):
        code = re.sub(rf"^{m.group(1)}", "", m.group(2), flags=re.MULTILINE)
        expected = EXPECTED.search(code)
        source, checks = instrument(EXPECTED.sub("", code))
        blocks.append({"line": text.count("\n", 0, m.start()) + 2, "code": source, "checks": checks,
                       "error": expected.group(1).strip() if expected else None})
    return blocks


def program(block, earlier, prelude):
    """The source of a block's program, after the earlier blocks that it may use.

    They are joined at the top level of one module, since a class in a nested scope
    is not visible in the methods of another. Wren does not allow a name to be defined
    twice there, so an older class gets another name, a second `var` becomes an
    assignment, and a repeated import is left out.
    """
    parts = []
    for i, part in enumerate([*earlier, block]):
        code = part["code"]
        if part is not block:
            # A mark of an earlier block must not be taken for one of this block.
            code = MARKED.sub("", code)
        for name in CLASS.findall(code):
            parts = [re.sub(rf"\b{name}\b", f"{name}_{i}", old) for old in parts]
        parts.append(code)
    seen = set()

    def once(m):
        if m.group(0) not in seen:
            seen.add(m.group(0))
            return m.group(0)
        return ""

    def assign(m):
        name, value = m.groups()
        if name not in seen:
            seen.add(name)
            return m.group(0)
        return f"{name}{value or ' = null'}"

    return prelude + VARIABLE.sub(assign, IMPORT.sub(once, "\n".join(parts))) + "\n"


def judge(block, out, err, status):
    """Return a list of problems with one program of a block."""
    problems = []
    if status == 124:
        problems.append((block["line"], "takes too long"))
    elif block["error"] is not None:
        if status == 0:
            problems.append((block["line"], "gives no error, but should"))
        elif squash(block["error"]) not in squash(err):
            problems.append((block["line"], f"gives another error than the docs say:\n{err}"))
    elif status != 0:
        problems.append((block["line"], f"stops with an error:\n{err}"))
    rest = out
    for i, (line, source, want) in enumerate(block["checks"]):
        got, found, after = rest.partition(MARK.format(i) + "\n")
        if not found:
            problems.append((block["line"] + line, f"{source}\n    never ran, so its result is not checked"))
            continue
        rest = after
        got = got.rstrip("\n")
        lines = got.split("\n")[-(want.count("\n") + 1):]
        # System.write leaves the mark on the same line, so spaces at the ends do not count.
        if [x.strip() for x in lines] != [x.strip() for x in want.split("\n")]:
            problems.append((block["line"] + line, f"{source}\n    docs: {want}\n    wren: {got}"))
    return problems


def run(sources, modules):
    """Run programs, a dict from names; return the files that this wrote, by name."""
    with tempfile.TemporaryDirectory() as tmp:
        Path(tmp).chmod(0o755)
        for name, source in sources.items():
            (Path(tmp) / f"{name}.wren").write_text(source)
        if modules:
            shutil.copytree(modules, Path(tmp) / "modules")
        done = docker(tmp, SCRIPT, memory="4g")
    if done.returncode or not done.stdout:
        sys.exit(f"error: the test runner's image did not run:\n{done.stderr[-2000:]}")
    return dict(part.split("\x1f", 1) for part in done.stdout.split("\x1e")[1:])


def check(texts, modules=None, prelude=""):
    """Check Markdown texts, a dict from names; return {name: [(line, problem)]} and the number of results.

    modules is a directory of .wren files that the programs can import, and prelude goes before each program.
    """
    parsed = {name: parse(text) for name, text in texts.items()}
    todo = [(name, i) for name, blocks in parsed.items() for i in range(len(blocks))]
    results = sum(len(b["checks"]) + (b["error"] is not None) for blocks in parsed.values() for b in blocks)
    problems, passed, context = {}, set(), {}
    # First each block alone, then those that failed after the earlier ones that passed,
    # for as long as that gives them something new to use.
    while todo:
        sources = {f"p{n}": program(parsed[name][i], [parsed[name][j] for j in context.get((name, i), [])], prelude)
                   for n, (name, i) in enumerate(todo)}
        files = run(sources, modules)
        for n, key in enumerate(todo):
            problems[key] = judge(parsed[key[0]][key[1]], files[f"p{n}.out"], files[f"p{n}.err"],
                                  int(files[f"p{n}.status"]))
            if not problems[key]:
                passed.add(key)
        again = []
        for name, i in todo:
            usable = [j for j in range(i) if (name, j) in passed and parsed[name][j]["error"] is None]
            if (name, i) not in passed and usable != context.get((name, i), []):
                context[name, i] = usable
                again.append((name, i))
        todo = again
    return {name: [found for i in range(len(blocks)) for found in problems[name, i]]
            for name, blocks in parsed.items()}, results


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("names", nargs="*")
    parser.add_argument("-v", action="store_true", help="show whole error messages")
    args = parser.parse_args()
    concepts = sorted(p.name for p in CONCEPTS.iterdir() if p.is_dir()) if CONCEPTS.is_dir() else []
    texts = {}
    for name in args.names or concepts:
        found = [Path(name)] if name.endswith(".md") else sorted((CONCEPTS / name).glob("*.md"))
        if not found:
            sys.exit(f"error: no Markdown files for {name}")
        texts |= {str(path): path.read_text() for path in found}
    if not texts:
        sys.exit("error: there are no concepts yet")
    problems, results = check(texts)
    for name, found in problems.items():
        for line, problem in found:
            print(f"{name}:{line}: {problem if args.v else shorten(problem)}")
    blocks = sum(len(BLOCK.findall(text)) for text in texts.values())
    bad = sum(bool(found) for found in problems.values())
    print(f"{len(texts)} files, {blocks} blocks, {results} results checked, {bad} files with problems")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
