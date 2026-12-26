# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-26.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `scripts/`, adapted from the Rust fork.
- `LEARNING_PATH_ROADMAP.md` plans 30 concepts with an exercise, and one that is docs only; `flowchart.md` is generated from it.
- The roadmap marks the concepts that are written with a ✅, and `config.json` has their exercises, all with status `wip`.
  They have been checked with the scripts and reviewed by Claude, but not by a person.
  The skill `concept-cycle` does the next one.

## Decisions

- **Commit and push at each stage** (2026-12-26, by the user), without asking.
- **The order of the roadmap** (2026-12-26, by the user), with one concept on fibers, and `modules` as docs only.
- **Test names** (2026-12-26, by the user): `task 1: ...` for now, since the test runner reports no tasks.

These were made by Claude on 2026-12-26, while adapting the skills, and are open to change:

- **Stubs**: the same `Fiber.abort` line as in the practice exercises.
- **Checked code in docs**: results are written as `// => 12`, and expected errors as `// Error: ...`, so that `scripts/check_concept_docs.py` can run every example.
- **No `LICENSE`** in each concept exercise, unlike the practice exercises.

## Deferred work

- **Icons**: the website has none for `currency-exchange`, `lillys-lasagna-leftovers`, `chess-game`, `pipers-pie`, `librarians-ledger`, `ordering-ordeal`, `camp-badges`, `lucas-numbers` and `plane-tickets`.
  The skill `request-exercise-icon` asks for one, in a public issue.
- **The test runner** gives no `task_id`, so the website cannot group tests by task.
  It will need to be changed later to handle tasks, in `exercism/wren-test-runner`; then look again at the names of the tests.
- `status.concept_exercises` in `config.json` is `false`, and new exercises should be `wip`, until the syllabus is ready.
