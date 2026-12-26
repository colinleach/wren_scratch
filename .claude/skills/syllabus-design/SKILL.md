---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism Wren track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the Wren syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.
Wren itself has none, here or upstream, so everything comes from elsewhere.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. The user's finished syllabi in sibling forks, such as `../scheme_scratch/`, `../idris_scratch/`, `../ocaml_scratch/`, `../d_scratch/` and `../rust_scratch/`.
   Their `docs/learning-path-development/` show the planning documents.
3. **Ruby**, **Python**, **JavaScript** and **Crystal**: the closest to Wren in what they teach, with classes, dynamic types (not Crystal), blocks or closures, and ranges.
   Several of their exercises teach more than one concept.
4. **Java**, **C#** and **Kotlin**: for constructors, inheritance, method overloading and operator overloading.
   **Sather**: for classes, and for iterators that work like coroutines.
   **Python** (`generators`) and **Tcl** (`coroutines`): the nearest things to fibers.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
The guide at <https://wren.io/> (the pages under "guide" in its sidebar) and the list of classes in the [core module](https://wren.io/modules/core/) are good checks that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or `scripts/check_prerequisites.py`, or are track policy:

- Concepts and concept exercises are strictly 1:1, as on the user's other tracks: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Exactly one exercise has no `prerequisites`: the first.
  It is `lasagna`, which teaches `basics`, as on the user's other tracks.
- Every other exercise has one or more `prerequisites`, each of them a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

## Wren-specific constraints

- Everything must run in the test runner, with the `wrenc` that it has: see **Wren** in `CLAUDE.md`.
- **Tests can only import a name, so every solution is a class with static methods**, or later with a constructor, as in the practice exercises.
  The first concept therefore needs: `class`, `static` methods with parameters, a body on one line that returns its value and `return` in a longer one, arithmetic, `var`, comments, and what the `Fiber.abort(...)` in the stub means.
  Leave constructors, fields and instances to a concept of their own.
- **A lowercase name inside a method is a call on `this`, unless it is a local variable or parameter**, so a constant at the top level of a file must start with a capital letter to be used in a method.
  This surprises almost everyone; decide early where it is taught, since the first exercise may already want a constant.
- Getters (`name`) and methods with no arguments (`name()`) are different things, and so are methods with different numbers of parameters.
  The stubs show both, so explain the difference before an exercise mixes them.
- Only `false` and `null` are false, and `&&` and `||` return one of their operands. Teach `null` early: a method that forgets `return` gives `null`.
- `Num` is the only number type, so numbers need one concept, or two with bitwise operators, which work on 32 bits.
- Strings are thin: no change of case, no number formatting, no regular expressions, and no ordering with `<`.
  Their methods do not fill many concepts, but code points and bytes are worth one.
- `map` and `where` are lazy and return a sequence, not a list, and `toList` is needed almost every time: teach it with them.
- Functions are called with `.call()`, and block arguments (`{|x| ... }`) are functions: put functions and closures before `map`, `where` and `reduce`.
- Tests can check errors with `toAbortWith`, so abort is testable; catching an error needs a fiber, `Fiber.new { ... }.try()`, so a little about fibers comes with error handling, and `yield` later.
- Inheritance, operator overloading, and the iterator protocol (`iterate` and `iteratorValue`) are testable, and typical of Wren.
- Concepts with no testable behaviour of their own, such as modules, foreign methods and attributes, may be better as docs only.
- Wren is a small language: do not invent concepts to match the length of another track's syllabus.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, or straight away if they asked not to be consulted, write it into the roadmap: a section on design principles, one on open questions, and `## Concepts`, with one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `scripts/check_prerequisites.py` parse:

   ```markdown
   ### `booleans`

   - **Prerequisites**: `basics`
   - **Teaches**: ...
   - **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): ...
   - **Note**: (only where needed)
   ```

   The first concept has `- **Prerequisites**: None`, and a concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A concept has ` ✅` at the end of its heading once its docs are written.
   Do not change what an entry marked ✅ teaches without changing its docs to match.
   Record undecided choices under **Open questions**, and decisions about the way of working in `STATUS.md`.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`, and `scripts/check_prerequisites.py`.
