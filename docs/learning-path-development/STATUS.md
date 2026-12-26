# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-26.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `scripts/`, adapted from the Rust fork.
- `LEARNING_PATH_ROADMAP.md` plans 30 concepts with an exercise, and one that is docs only; `flowchart.md` is generated from it.
- All 31 concepts are written, 30 of them with an exercise, and `config.json` has them all, the exercises with status `wip`.
  They have been checked with the scripts, and read through once by Claude while writing them, but not by a person.
  The skill `review-syllabus` has reviewed all of them, in two rounds (2026-12-26), and all its findings were applied; `syllabus-review.md` has the details.
  Its structure and readiness for a launch were reviewed on the same day.
  The lessons were found ready for a `beta`, but not the configuration of the track: see "Deferred work".

## Decisions

- **Commit and push at each stage** (2026-12-26, by the user), without asking.
- **The order of the roadmap** (2026-12-26, by the user), with one concept on fibers, and `modules` as docs only.
- **Test names** (2026-12-26, by the user): `task 1: ...` for now, since the test runner reports no tasks.

These were made by Claude on 2026-12-26, while adapting the skills, and are open to change:

- **Stubs**: the same `Fiber.abort` line as in the practice exercises.
- **Checked code in docs**: results are written as `// => 12`, and expected errors as `// Error: ...`, so that `scripts/check_concept_docs.py` can run every example.
- **Prerequisites** that differ from the first plan, because the exercises needed them: `strings` for `overloading`, `null` for `loops`, `string-methods` for `sequences`, `sequences` and `code-points` for `sorting`, and `maps` for `getters-setters`.
- **Incomplete stubs**: `lillys-lasagna-leftovers` leaves out the shorter versions of the methods, `wizards-and-warriors` and `lucas-numbers` leave out superclasses, and `captains-log` leaves out the import, since writing these is what the exercises are about.
  The instructions say so.
- **No `LICENSE`** in each concept exercise, unlike the practice exercises.

## Deferred work

- **Icons**: the website has none for `currency-exchange`, `lillys-lasagna-leftovers`, `chess-game`, `pipers-pie`, `librarians-ledger`, `ordering-ordeal`, `camp-badges`, `lucas-numbers` and `plane-tickets`.
  The skill `request-exercise-icon` asks for one, in a public issue.
- **The test runner** gives no `task_id`, so the website cannot group tests by task.
  It will need to be changed later to handle tasks, in `exercism/wren-test-runner`; then look again at the names of the tests.
- `status.concept_exercises` in `config.json` is `false`, and new exercises should be `wip`, until the syllabus is ready.
- **The concepts have no `status`** in `config.json`, which Exercism counts as `active`.
  The user decided on 2026-12-26 not to add `wip` for now; look at this again before any merge upstream.
- **Practice exercises**: all 122 have empty `practices` and `prerequisites`, which must be filled in before a launch.
- **At a launch**: set `status.concept_exercises` to `true` and the exercises to `beta`, and mention the syllabus in `docs/LEARNING.md`.
- **A trial by a person** who does not know Wren, of the first ten or so exercises, would be useful before a launch.
- **`modules`** has no exercise, so the website may never show its `about.md`; ask Exercism how it treats such concepts.
