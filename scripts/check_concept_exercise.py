#!/usr/bin/env python3
"""Check concept exercises: the exemplar, the stub, the tests, the instructions, and trial solutions.

Run from the repository root:

    scripts/check_concept_exercise.py [-j N] [--trials DIR] [SLUG ...]    # default: every concept exercise

For each exercise:

- the exemplar passes in the test runner;
- the stub loads, and every test of it fails at its `Fiber.abort("Remove this statement ...")`;
- every test but the first is a `skip.test`, and each name starts with its task, as in `task 1: ...`,
  with the tasks in order;
- `package.wren` has the exercise's name;
- the exemplar, stub and tests are indented with spaces, in steps of two, with no trailing spaces;
- each `wren` example in the instructions gives the result shown, with the exemplar,
  under the same rules as in scripts/check_concept_docs.py;
- the hints have the same numbered headings as the instructions;
- each trial solution DIR/SLUG/ok*.wren passes, and each DIR/SLUG/bad*.wren does not.
  The failed tests of each bad*.wren are listed, to check by eye that they are the right ones.

Wren has no linter or formatter, so read the exemplar's style by eye.
"""

import argparse
import json
import re
import shutil
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.dont_write_bytecode = True
import check_concept_docs as docs  # noqa: E402
from wren_runner import describe, failed, run_tests  # noqa: E402

EXERCISES = Path("exercises/concept")
STUB = "Remove this statement"
# exercise: why the tests may find that its stub lacks a method
INCOMPLETE_STUBS = {
    "lillys-lasagna-leftovers": "the student adds the shorter versions of each method, with their signatures",
}
TEST = re.compile(r"^\s*(do|skip)\.(\w+)\(\"(.*)\"\) ?\{", re.MULTILINE)


def files_of(exercise):
    return json.loads((exercise / ".meta/config.json").read_text())["files"]


def read(exercise, kind):
    return (exercise / files_of(exercise)[kind][0]).read_text()


def check_exemplar(exercise):
    result = run_tests(exercise, read(exercise, "exemplar"))
    return [] if result["status"] == "pass" else [f"the exemplar does not pass:\n{describe(result)}"]


def check_stub(exercise):
    result = run_tests(exercise)
    if result["status"] != "fail":
        return [f"the stub does not load and fail:\n{describe(result)}"]
    expected = [STUB] + (["does not implement"] if exercise.name in INCOMPLETE_STUBS else [])
    return [f"the stub does not reach its Fiber.abort in: {test['name']}" for test in result["tests"]
            if not any(text in (test.get("message") or "") for text in expected)]


def check_text(exercise):
    problems = []
    tests = TEST.findall(read(exercise, "test"))
    for i, (receiver, method, name) in enumerate(tests):
        # The runner only turns on `skip.test`: anything else that is skipped would never run.
        want = "skip.test" if i else "do.test"
        if f"{receiver}.{method}" != want:
            problems.append(f"test {i + 1} is a {receiver}.{method}, not a {want}: {name}")
    tasks = [re.match(r"task (\d+): \S", name) for _, _, name in tests]
    problems += [f"the name of a test does not start with its task: {name}"
                 for (_, _, name), task in zip(tests, tasks) if not task]
    numbers = [int(task.group(1)) for task in tasks if task]
    if numbers != sorted(numbers):
        problems.append("the tests are not in the order of the tasks")
    if len({name for _, _, name in tests}) != len(tests):
        problems.append("two tests have the same name")

    package = exercise / "package.wren"
    if not package.exists() or f'name {{ "exercism/{exercise.name}" }}' not in package.read_text():
        problems.append(f'package.wren is missing, or its name is not "exercism/{exercise.name}"')
    for kind in ("exemplar", "solution", "test"):
        text = read(exercise, kind)
        for number, line in enumerate(text.splitlines(), 1):
            if line != line.rstrip():
                problems.append(f"{files_of(exercise)[kind][0]}:{number}: trailing spaces")
            indent = re.match(r"\s*", line).group(0)
            # A comment block may line up its stars with one more space.
            if "\t" in indent or (len(indent) % 2 and not line.lstrip().startswith("*")):
                problems.append(f"{files_of(exercise)[kind][0]}:{number}: not indented by a multiple of two spaces")
        if not text.endswith("\n"):
            problems.append(f"{files_of(exercise)[kind][0]}: no new line at the end")

    def headings(name):
        return re.findall(r"^## (\d.*)$", (exercise / ".docs" / name).read_text(), re.MULTILINE)

    tasks_in_docs = headings("instructions.md")
    if tasks_in_docs != headings("hints.md"):
        problems.append("the headings of instructions.md and hints.md differ")
    untested = set(range(1, len(tasks_in_docs) + 1)) ^ set(numbers)
    if untested:
        problems.append(f"tasks in the instructions or the tests, but not in both: {sorted(untested)}")
    return problems


def check_instructions(exercise):
    text = (exercise / ".docs/instructions.md").read_text()
    solution = files_of(exercise)["solution"][0]
    module = solution.removesuffix(".wren")
    # The examples may use the names that the tests import.
    imported = re.search(rf'^import "\./{re.escape(module)}" for (.*)$', read(exercise, "test"), re.MULTILINE)
    if not imported:
        return [f'the tests do not have a line `import "./{module}" for ...`']
    with tempfile.TemporaryDirectory() as tmp:
        modules = Path(tmp) / "modules"
        modules.mkdir()
        (modules / solution).write_text(read(exercise, "exemplar"))
        found, results = docs.check({"": text}, modules, f'import "./{module}" for {imported.group(1)}\n')
    problems = [f"instructions.md:{line}: {docs.shorten(problem)}" for line, problem in found[""]]
    return problems + ([] if results else ["instructions.md: no examples with results (`// => `)"])


def check_trial(exercise, path):
    result = run_tests(exercise, path.read_text())
    if path.name.startswith("ok"):
        return [] if result["status"] == "pass" else [f"{path} does not pass:\n{describe(result)}"]
    if result["status"] == "pass":
        return [f"{path} passes, but should not"]
    reason = "; ".join(failed(result)) or (result.get("message") or "").strip().partition("\n")[0]
    print(f"  {exercise.name}/{path.name}: {result['status']}: {reason}")
    return []


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("slugs", nargs="*")
    parser.add_argument("-j", type=int, default=6)
    parser.add_argument("--trials", type=Path)
    args = parser.parse_args()
    slugs = args.slugs or (sorted(p.name for p in EXERCISES.iterdir()) if EXERCISES.is_dir() else [])
    if not slugs:
        sys.exit("error: there are no concept exercises yet")
    for slug in slugs:
        if not (EXERCISES / slug / ".meta/config.json").exists():
            sys.exit(f"error: {EXERCISES / slug} not found")
    jobs, trials = [], 0
    with ThreadPoolExecutor(args.j) as pool:
        for slug in slugs:
            exercise = EXERCISES / slug
            for f in (check_exemplar, check_stub, check_text, check_instructions):
                jobs.append((slug, pool.submit(f, exercise)))
            found = sorted((args.trials / slug).glob("*.wren")) if args.trials else []
            trials += len(found)
            for path in found:
                jobs.append((slug, pool.submit(check_trial, exercise, path)))
    failures = 0
    for slug, job in jobs:
        for problem in job.result():
            failures += 1
            print(f"{slug}: {problem}")
    print(f"{len(slugs)} exercises, {trials} trial solutions, {failures} problems")
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
