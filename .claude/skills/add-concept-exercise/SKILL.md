---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism Wren track, given a concept slug. Creates exercises/concept/<slug>/ with the stub, tests, exemplar, package file and all docs, adds the entry to config.json, then verifies it. Use when asked to add, write, scaffold or port a concept exercise for a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

`exercises/concept/lasagna/` (concept `basics`) is the model for every concept exercise, once it exists: read it before starting, and copy its structure.
Until then, follow **Exercise layout** in `CLAUDE.md`, and `../rust_scratch/exercises/concept/lasagna/` for the docs.
If an exercise teaches you something that this skill or `CLAUDE.md` has wrong or leaves out, correct them.

## Before starting

- The concept must already exist in `concepts/<concept>/`, in `concepts[]` of `config.json`, and with a ✅ in the roadmap.
  If it does not, follow the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Read the source exercise that the roadmap names, or find one with the `find-concept-exercises` skill.
- Read **Wren**, **Exercise layout** and **The test runner** in `CLAUDE.md`, and `docs/learning-path-development/STATUS.md`.
- Decide which items of the concept's **Teaches** list the tasks will practise.
  An exercise need not practise everything in `about.md`.
- Plan the tasks so that each adds new methods, rather than changing one from an earlier task.
- The author is `colinleach`, unless the user says otherwise.

## Files to create

`scripts/new_concept_exercise.py` creates `package.wren`, `.docs/introduction.md.tpl` and `.meta/config.json`, and adds the entry to `config.json`.
The rest is written by hand.

In `exercises/concept/<slug>/`:

- `<slug>.wren`: the stub.
  It has the class that the tests import, with every method that they use, and its parameters.
  Each body is the line that the practice exercises have too:

  ```wren
  class Lasagna {
    static preparationTime(layers) {
      Fiber.abort("Remove this statement and implement this function")
    }
  }
  ```

  Put the `Fiber.abort` in every body, including those of constructors, getters, setters and operators: an empty body gives `null`, and a method left out gives a confusing message.
  A constructor that aborts makes every test fail, so give it to the first task, or write it in the stub if it is not what the exercise teaches.
- `.meta/exemplar.wren`: the reference solution, using only the concept and its prerequisites, without the stub's `Fiber.abort` or its comments for students.
- `<slug>.spec.wren`, in task order:

  ```wren
  import "./lasagna" for Lasagna
  import "wren-testie/testie" for Testie, Expect

  Testie.test("Lasagna") { |do, skip|
    do.test("task 1: two layers take four minutes") {
      Expect.value(Lasagna.preparationTime(2)).toEqual(4)
    }

    skip.test("task 1: no layers take no time") {
      Expect.value(Lasagna.preparationTime(0)).toEqual(0)
    }
  }
  ```

  Start each name with its task, since the runner reports no tasks.
  Every test but the first is a `skip.test`, never `skip.should`, which the runner does not turn on.
  The value to check goes in `Expect.value(...)`, and the expected one in `toEqual(...)`.
  `toEqual` looks inside lists and maps, and compares anything else with `==`.
  There is no matcher for floating-point results: use values that are exact, or `toBeGreaterThan` and `toBeLessThan`.
  For an error, use `Expect.that { ... }.toAbortWith("message")`, and give the exact message in the instructions, since the whole of it is compared.
  Never depend on the order of a `Map`.
  Aim for 3 or more tests per task, including the edge cases from the instructions.
- `.docs/introduction.md.tpl`: `# Introduction`, a blank line, and `%{concept:<concept>}`.
  Generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit it by hand.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the method, says what each argument means and what it returns, and shows an example with its result:

  ```wren
  Lasagna.preparationTime(3) // => 6
  ```

- `.docs/hints.md`: a `# Hints` heading, a `## General` section, then a section per task with the same headings as the instructions.
  Hints point towards the right idea and link to documentation, and never give a line that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
- `.meta/config.json`: `authors`, `contributors` if there are any, `files` (`solution`, `test` and `exemplar`), `forked_from` if adapted from another track, and `blurb`, in that order.

The entry in `exercises.concept[]` of `config.json` has `slug`, `name`, `uuid`, `difficulty`, `concepts`, `prerequisites` and `"status": "wip"`, in syllabus order.
The script writes `"difficulty": 1`; change it where the exercise is harder.

## Verify

Run each of these from the repository root, and fix anything that fails.
`scripts/check_concept_exercise.py --trials DIR <slug>` does steps 1 to 4 in one run, and `scripts/check_links.py <slug>` checks the links in the hints.
Put trial solutions in the scratchpad, never in the exercise directory.

1. The exemplar passes, and reads well: Wren has no linter or formatter, so check its style by eye against `CLAUDE.md`.
2. The stub loads, and every test of it fails at a `Fiber.abort`.
3. Trial solutions, as `DIR/<slug>/ok*.wren` and `bad*.wren`:
   - a few plausible mistakes, which should fail the tests that you expect: a missing `return` in a longer body, a `map` without `toList`, or a getter in place of a method;
   - a correct solution written differently from the exemplar, which should pass;
   - for each task but the last, a solution with the later tasks still as in the stub, as `bad_after_1.wren` and so on: only the tests of the unfinished tasks should fail.
4. Each example in the instructions gives the result shown.
5. Each learning objective in `.meta/design.md` is taught in the introduction, and practised in a task.
6. `bin/configlet fmt -e <slug> -u -y`, then `bin/configlet lint`, `bin/configlet generate` and `scripts/check_prerequisites.py`.
   Add or correct the pattern for the concept in `FEATURES` in `scripts/check_prerequisites.py`, if one can be written.
7. `git status` shows changes only where you expect them, and no `.tmp/`, `vendor` or `wren_modules/`.

## Finish

Correct the concept's entry in the roadmap if the exercise turned out different from the plan, and run the `flowchart` skill.
Summarize the exercise for the user: the tasks, the source it was adapted from, what changed, and the checks that ran.
If the story is new, mention that it needs an icon (`request-exercise-icon`), but request one only if asked.
