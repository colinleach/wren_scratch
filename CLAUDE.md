# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A hard fork of the Exercism Wren track, used for experimentation, mainly to develop a concept syllabus.
Its repository on GitHub, `colinleach/wren_scratch`, is public.
Work goes directly on `main`; there is no PR workflow here, and no `.github/` (so no CI runs on push).
Commit and push new content at each stage without asking, for example after each concept and its exercise (the user's decision, 2026-12-26).
Leave alone any changes that you did not make, and mention them.

Upstream has 122 practice exercises, and no concepts or concept exercises at all.
Each concept is written together with its exercise.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../rust_scratch/`, `../idris_scratch/`, `../ocaml_scratch/`, `../j_scratch/` | the same kind of fork for other languages, with finished syllabi; the skills and scripts here are adapted from Rust's |
| `../d_scratch/`, `../free-pascal_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../fortran_scratch/` | the same kind of fork for other languages |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `wren/` is upstream |

The test runner is `exercism/wren-test-runner` on GitHub; there is no local clone, but the scripts below use the Docker image of the same name.
Edit only this repository unless asked to work on another.

## Commands

Wren Console, `wrenc`, is installed locally, in the same version as in the test runner's image (the command says 0.3, with Wren 0.4).
It is a fork of the official `wren_cli`, which this track does not use.
The Python scripts run everything in the image, and need only Docker and Python.

```sh
# Run every example in the concept docs: all of them, some concepts, or single files
scripts/check_concept_docs.py [-v] [CONCEPT | FILE.md ...]

# Check that every link in the docs of concepts and concept exercises loads, and that anchors exist
scripts/check_links.py [CONCEPT | EXERCISE ...]

# Create the package file and metadata of a concept exercise, and add it to config.json
scripts/new_concept_exercise.py CONCEPT NAME BLURB [FORKED_FROM ...]

# Check concept exercises in full: exemplar, stub, layout, examples in the instructions, and trial solutions
# (DIR/<slug>/ok*.wren should pass, and bad*.wren should fail)
scripts/check_concept_exercise.py [-j N] [--trials DIR] [<slug> ...]

# Run an exercise's tests in the real test runner, on its exemplar (concept) or example (practice),
# on another solution, or on the stub; works in a temporary directory
scripts/test_exercise.py exercises/concept/<slug> [SOLUTION.wren | --stub] [-v]

# After changing prerequisites: check config.json against the roadmap, and the concept- link rules
scripts/check_prerequisites.py [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate
```

For a quick trial, write a small file and run `wrenc FILE.wren`, or write a Markdown file with `wren` blocks in the scratchpad and run `scripts/check_concept_docs.py FILE.md`.

These come from upstream, and know only about practice exercises: `scripts/ci`, `scripts/update_testie.sh`, `scripts/vendor.sh`, `bin/create-exercise` and `bin/generate-tests`.
`scripts/ci` needs `wrenc package.wren install` to have been run in the root; use `scripts/test_exercise.py` instead.

## Wren

Write idiomatic Wren: two spaces of indentation, `{` on the same line, `lowerCamelCase` for methods and variables, `UpperCamelCase` for classes, and no semicolons, which Wren does not have.
There is no linter or formatter.
<https://wren.io/> has the guide and the methods of the core classes, but where it and `wrenc` differ, `wrenc` is right.

### Traps

All of these were checked with `wrenc`. They matter in docs, exemplars and tests alike.

- **A body on one line returns its value; a longer one gives `null`** unless it has `return`.
  This goes for methods, functions and block arguments: `map` with a longer block and no `return` gives a list of `null`s.
  `return` is a syntax error in a body on one line, and `return` with its value on the next line gives `null`.
- **In a method, a lowercase name that is not a local variable or parameter is a call on `this`**, even if there is a variable of that name at the top level of the file: "A metaclass does not implement 'limit'."
  Names that start with a capital letter are looked up in the file, so write `var Limit = 5`.
- `name` and `name()` are different methods, and neither stands in for the other: "String does not implement 'count()'."
  Methods with different numbers of parameters are different methods too.
- Calling a function with too few arguments is an error, but extra ones are ignored. `f(1)` does not work: use `f.call(1)`.
- `super(...)` in a constructor calls the parent's constructor of the same name: in `construct nitro()`, `super(2)` looks for `nitro(_)`, not `new(_)`.
- A class that defines `==` must define `!=` as well: otherwise `!=` still compares identity, and `a == b` and `a != b` can both be `true`.
- `Random.new()` takes its seed from the time in whole seconds, so generators made within the same second give the same numbers: make one for the whole file.
- `sort` is not stable, and its function must be a strict comparison that returns a boolean.
- Fields (`_x`) belong to the class that uses them, so a subclass cannot see them. A field that was never set is `null`.
  Static methods cannot use them, but they can use static fields (`__x`).
- `construct new() {}` is needed even when it does nothing: without it, a class has no `new()`.
- **A line break ends a statement.** An operator or `&&` goes at the end of a line, not the start of the next, where `- 2` is even a statement of its own, with no error; `else` goes on the same line as the `}` before it.
  A chained call can start a line after a name or another call, but not after a literal: `[1, 2]` and then `.count` on the next line is an error.
  A block with more than one statement cannot start on the line of its `{`.
- Only `false` and `null` are false: `0`, `""` and `[]` are true. `&&` and `||` give one of their operands.
- `Num` is a double. `7 / 2` is `3.5`, and `%` takes the sign of the left side: `-7 % 2` is `-1`.
  A minus sign binds less tightly than a method call: `-3.7.floor` is `-3`, and `(-3.7).floor` is `-4`. `-2.abs` is `-2`.
- Bitwise operators work on unsigned 32-bit integers: `~0` is `4294967295`.
- Numbers print with 14 digits, so `0.1 + 0.2` prints `0.3`, though it is not equal to `0.3`, and `2.pow(53)` prints as `9.007199254741e+15`. `1.0` prints `1`.
- `+` does not convert: `"a" + 1` gives "Right operand must be a string.". Use interpolation, `"a%(1)"`.
  A `%` in a string that is not the start of an interpolation must be written `\%`.
- `System.print` shows strings in lists without quotes: `["a", "b"]` prints `[a, b]`.
- Strings have no `<`, so `["b", "a"].sort()` fails, and no methods to change case.
  `count` and `[i]` do not agree on text that is not ASCII: `"é".count` is `1`, but `[i]` counts bytes, and gives rubbish in the middle of a character.
- `==` on lists and maps compares identity: `[1, 2] == [1, 2]` is `false`. Ranges compare by value. `Expect.value(...).toEqual(...)` does look inside lists and maps.
- `map`, `where`, `take`, `skip`, and the `keys` and `values` of a map are lazy sequences, which print as "instance of MapSequence", and equal no list: add `.toList`.
- `List.filled(3, [])` holds the same list three times.
- The order of a `Map` is not that of insertion, so never show it in docs or rely on it in tests.
  Only numbers, strings, booleans, `null`, ranges and classes can be keys: "Key must be a value type."
- A second `var` for the same name at the top level of a file is an error, but a nested block may hide an outer name.
- There is no `++`, `+=`, `switch` or `??`. `if (a = b)` is allowed, and assigns.
- Errors are caught with a fiber: `var error = Fiber.new { ... }.try()`. If nothing went wrong, `try()` gives the fiber's own result, so check `fiber.error`.
  `Fiber.abort(null)` does nothing at all: it is no error, and the code after it runs.

## Exercise layout

Each exercise is a directory:

- `<slug>.wren`: the student's solution, the only file in `files.solution`.
- `<slug>.spec.wren`: the tests, which start with `import "./<slug>" for <Class>` and `import "wren-testie/testie" for Testie, Expect`.
- `package.wren`: the same as in the root, but for its name, `exercism/<slug>`. Students need it to install the test library.
- `.meta/exemplar.wren` (concept) or `.meta/proof.ci.wren` (practice): the reference solution.
- `.meta/config.json` (files and authors), `.meta/tests.toml` and `.meta/template.j2` (practice only), `.meta/design.md` (concept only) and `.docs/`.

The practice exercises have a `LICENSE` each too; the concept exercises do without, since the one in the root covers them.

Rules for the concept exercises, which `scripts/check_concept_exercise.py` checks:

- Every test but the first is a `skip.test`.
- The body of every method in the stub is `Fiber.abort("Remove this statement and implement this function")`, as in the practice exercises.
- The name of every test starts with its task, as in `task 1: no layers take no time`.
- No trailing spaces.

### The test runner

It writes `results.json` version 2, with a result for each test, in the order of the file, but no `task_id`, and no code of the tests.

- It turns every `skip.test` into a `do.test`. It does not know `skip.should`, which it would report as passed without running it.
- `context` and `describe` group tests in a terminal, but the website never sees their names, so put the task in the name of the test.
- Each test runs by itself, so a `Fiber.abort` in the stub fails only the tests that reach it.
  A syntax error, or a class that is missing, gives `error`, with no results at all.
- What the solution prints with `System.print` is not reported, whether the tests pass or not.
- An error that is not a string, as from `Fiber.abort(42)`, stops the whole runner with "Num does not implement 'error'.": always abort with a string.
- So does a `Fiber.yield` outside a fiber of the solution's own, with "Null does not implement 'error'.".
- It has no time limit of its own. The scripts here stop it after 20 seconds, and report `timeout`.
- The matchers are `toEqual`, `toNotEqual`, `toBe` (the same as `toEqual`), `toBeGreaterThan`, `toBeGreaterThanOrEqual`, `toBeLessThan`, `toBeLessThanOrEqual`, `toIncludeSameItemsAs`, `toBeNull()`, `toBeDefined()`, `toAbortWith` and `toNotAbort()`. There is none for "close to".

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown written for the syllabus. Exercism's guide is at <https://exercism.org/docs/building/markdown>.
The files that come from upstream break many of them: leave those alone.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces, and no HTML.
- Put a blank line before and after every heading, list and code block.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time.
- Give every code block a language.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-guide-` for the pages of the Wren guide, such as <https://wren.io/lists.html>;
  - `ref-core-` for the core classes, <https://wren.io/modules/core/>;
  - `ref-module-` for the other modules, such as <https://wren.io/modules/random/>;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.

### Code in docs

`scripts/check_concept_docs.py` runs every code block marked `wren`.
Each block is a program, and it may use the variables and classes of earlier blocks in the file.

- **Results** go after `// => `, exactly as `System.print` shows the value:

  ```wren
  var list = [1, 2, 3]
  list.count // => 3
  var doubled = list.map {|n| n * 2 }.toList // => [2, 4, 6]
  System.print("%(list.count) items") // => 3 items
  ```

  Further lines of output, and the output of a loop, go on lines of their own that start with `// => `.
  The expression must be on one line: for a longer one, use a variable, and show it on the next line.
- **Errors** show part of the message, whether they come before the program runs or while it runs:

  ```wren
  "1" + 1 // Error: Right operand must be a string.
  ```

  Nothing after an error is run, so it goes last in its block.

Mark anything that cannot be checked as `text`, `shell` or another language, or `wren-ignore` for Wren code that is not a whole program.

### Wording

Everything students read avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They confuse students with weaker English.
Possessives, such as "the list's length", are fine, and so are Wren's own messages.

Use Wren's own terms, and explain each one where it is first taught: *method*, *getter* and *setter*, *signature*, *static method*, *constructor*, *field* and *static field*, *function* (an object of class `Fn`, not a method), *block argument*, *sequence*, *map* (not "dictionary"), *fiber*, *abort* (not "throw"), *module* and *interpolation*.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
The [Null concept][concept-null] covers values that may be missing.

[concept-null]: https://exercism.org/tracks/wren/concepts/null
```

These links stay broken until the syllabus is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
- In `about.md`, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Concepts and concept exercises

The plan for the syllabus is `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill.
Keep it in step with `concepts/` and `config.json`.
A ✅ there means that the concept's **docs** are written; whether its exercise exists is recorded only in `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, open questions and deferred work; keep it up to date.
The syllabus is strictly one concept per concept exercise.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` has the files above, with `introduction.md`, `instructions.md` and `hints.md` in `.docs/`.
- An exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.
- Never reuse a `uuid`.

## Finishing a task

Before finishing, look at `git status` and `git diff` (untracked files do not show in `git diff`), and run the checks that fit the change.
Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.
