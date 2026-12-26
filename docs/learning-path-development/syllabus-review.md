# Syllabus review: batches 1 and 4

## Method

- **Date and commit**: 2026-12-26, at `80d8544`, with a clean working tree.
- **Scope**: 13 of the 31 concepts, each with its exercise.
  - Batch 1: `basics`, `booleans`, `numbers`, `bitwise-operations`, `conditionals`, `strings`, `null`.
  - Batch 4: `sequences`, `reduce`, `sorting`, `errors`, `getters-setters`, `static-fields`.
- **Not reviewed**: batches 2, 3 and 5, and the structure of the syllabus as a whole.
- **Reviewers**: one new agent for each batch, playing a student who knows only the prerequisites.
  They worked from a snapshot without design notes, and saw each exemplar only after an attempt.
- **Checking**: findings about code were reproduced, and findings about missing material were looked up in the docs, before they were listed here.
  Wording findings were compared with the text.
- **Result**: 31 findings, and none dropped.
  One was corrected (`skip.test`, under `basics`), and one was raised to Must Fix (`foreign`, under `numbers`).

## Summary

The 13 concepts are in good shape: every exercise can be solved from its introductions.
The reviewers solved 11 of the 13 on the first run.
The other two failures were both caused by the material, and both are under Must Fix.

There are 3 Must Fix findings, 11 Suggestions and 17 Nits.
The three Must Fix findings should be dealt with before a launch.
Whether anything else blocks one is not known, since readiness was not reviewed.

The reviewers know more than a real student, so the number of runs says little about difficulty.

## Must Fix

| File | Problem | Fix | Confirmed by |
| ---- | ------- | --- | ------------ |
| `exercises/concept/factory-sensors/factory-sensors.spec.wren:81-85` | The last test expects exactly `String does not implement '>(_)'.`, so it rejects a correct task 2 that compares with `<=`. | Catch the error in the test, and check only that it starts with `String does not implement`. | Running the exemplar with `<=`: that test fails, and all the others pass. |
| `concepts/null/about.md:122` | "Wren has no `??` or `?.`, which do these things in JavaScript and Kotlin": Kotlin has `?.`, but its other operator is `?:`. | Leave out Kotlin. | Knowledge of Kotlin; not run. |
| `exercises/concept/currency-exchange/.docs/hints.md:33` | The hint suggests a variable for "the foreign money", but `foreign` is a reserved word, so `var foreign` stops the file from loading. The message does not say why. | Write "the amount of money that you get", and add that `foreign` cannot be the name of a variable. | `wrenc`: "Error at 'foreign': Expect variable name." |

The reviewer called the last one a Suggestion "close to Must Fix".
It is listed here because it stopped them, and no test runs until it is solved.

## Themes

1. **Methods of numbers that no introduction teaches.**
   `min`, `max` and `pow` are explained only in `concepts/numbers/about.md`.
   The introduction of `reduce` uses `min` without explaining it, and the exemplars of `librarians-ledger`, `ordering-ordeal` and `weighing-machine` use `max`, `min` and `pow`.
   A few lines in the introduction of `numbers` would solve all three.
2. **Reserved words are never mentioned** in the docs of any concept, or in those of any concept exercise.
   `basics/about.md` is the natural place.
3. **An exercise can be passed without the point of a task.**
   This was found in task 5 of `factory-sensors` only, but is worth looking for in the other batches.
4. **Branches are kept apart well.**
   No exercise needs a concept from another branch.
   The leaks are small: maps in the introduction of `sequences`, a list in the tests of `camp-badges`, and unexplained operators in the `about.md` of `strings` and `bitwise-operations`.

## Findings by concept

### basics / lasagna

**Minor fixes.** Solved on the first run, with nothing to guess.

- **Suggestion**, `concepts/basics/introduction.md:53` and `exercises/concept/lasagna/.docs/hints.md:7`: a missing `return` in task 1 makes the tests of task 2 fail with "Null does not implement '-(_)'.", which points at a correct line.
  Add that this message often means a missing `return` in a method that this one calls.
- **Suggestion**, `concepts/basics/about.md:248-252`: `skip.test` is not explained, so a student who works locally sees most tests skipped.
  `docs/TESTS.md` does explain it, which the reviewer did not see, but neither the concept docs nor `exercises/shared/.docs/tests.md` do.
  Add a sentence in one of these.
- **Suggestion**, `concepts/basics/about.md:243-246`: mention reserved words, such as `class`, `is`, `in`, `continue` and `foreign`, and the message "Expect variable name".

### booleans / annalyns-infiltration

**Ready.** Solved on the first run. No findings.

### numbers / currency-exchange

**Minor fixes.** The first run did not load, because of `var foreign`; the second passed.

- **Must Fix**: the hint about "the foreign money", above.
- **Nit**, `concepts/numbers/about.md:64`: "Any calculation with it gives `nan` again" is not true of `(0/0).pow(0)` and `(0/0).min(1)`, which both give `1`.
  Write "Arithmetic with it".
- **Nit**, `exercises/concept/currency-exchange/.docs/instructions.md:85`: write "The spread is a percentage of the exchange rate, given as a whole number."
- **Nit**, `concepts/numbers/introduction.md:39-40`: say that a number that is already whole stays as it is.

### bitwise-operations / secrets

**Ready.** Solved on the first run, with the same solution as the exemplar.

- **Nit**, `concepts/bitwise-operations/about.md:56-61` and `:107-115`: these use `&&`, `||` and `==` from other branches.
  Link the concepts there.

### conditionals / cars-assemble

**Ready.** Solved on the first run. No findings.

### strings / party-robot

**Ready.** Solved on the first run.

- **Suggestion**, `concepts/strings/about.md:58`: the example uses `==` and `? :`, which this learner has not met.
  Use another example, or link the Conditionals concept.
- **Nit**, `concepts/strings/introduction.md:36` and `about.md:48`: `Hotel.key` returns a sentence, so `describe` would be a better name.

### null / name-badges

**Minor fixes.** Solved on the first run, with the same solution as the exemplar.

- **Must Fix**: the claim about Kotlin, above.
- **Nit**, `concepts/null/introduction.md:10`: "from a method that ends without `return`" should be about a body on several lines, since a body on one line gives its value.
- **Nit**, `exercises/concept/name-badges/.docs/instructions.md:36`: say that `printNameBadge` returns the text, and prints nothing.

### sequences / cheese-club

**Ready.** Solved on the first run.

- **Nit**, `concepts/sequences/introduction.md:3,15`: maps are not in this learner's chain.
  Leave them out here; `about.md` has the remark about `Map` already.
- **Nit**, `exercises/concept/cheese-club/.docs/instructions.md:15-16`: say that every customer has rated at least one cheese.

### reduce / librarians-ledger

**Minor fixes.** Solved on the first run.

- **Suggestion**, `concepts/reduce/introduction.md:25`: explain `min` and `max` before using `min` (theme 1).
- **Nit**, `.meta/exemplar.wren:11,17`: `isEmpty` is not in any introduction.
  Use `count == 0`, or teach it.

### sorting / ordering-ordeal

**Ready.** Solved on the first run.

- **Suggestion**, `exercises/concept/ordering-ordeal/.docs/hints.md:27`: say that numbers have a method for the smaller of two (theme 1).
- **Nit**, `ordering-ordeal.spec.wren:43-69`: no test notices a comparison that ignores case.
  Add `comesBefore("Zoe", "anna")`, which is `true`.

### errors / factory-sensors

**Needs work.** The first run failed one test, with a solution that is correct by the instructions.

- **Must Fix**: the last test of task 5, above.
- **Suggestion**, `exercises/concept/factory-sensors/.docs/instructions.md:72-77`: task 5 should practise catching an error and passing it on, but a solution that only checks for `null` and calls `temperatureCheck` passes every test (confirmed).
  Make the message that is passed on differ, such as "call an engineer: overheating detected: 800 °C".
  This goes against an objective in `design.md`, "Pass on an error that cannot be dealt with", only in its wording; the exemplar, the tests and the docs would need to change with it.
- **Suggestion**, `concepts/errors/about.md:89`: "a variable that does not exist" is not always a compile error.
  A lowercase name in a method fails while the program runs, and `try()` catches it: "A metaclass does not implement 'nope'." (confirmed).
- **Nit**, `concepts/errors/about.md:39`: add that the code after `Fiber.abort(null)` is run as usual (confirmed).
  `CLAUDE.md:115` says that it ends the fiber, which is wrong.
- **Nit**, `factory-sensors.spec.wren:47-49`: compare a list of two reports, rather than two joined strings.

### getters-setters / weighing-machine

**Minor fixes.** Solved on the first run, after guessing how to call a setter from inside the class.

- **Suggestion**, `concepts/getters-setters/introduction.md`, after line 68: only `about.md` shows a setter called from inside the class, but task 5 needs it to reuse the check.
  Add a short example.
- **Suggestion**, `exercises/concept/weighing-machine/.docs/instructions.md:51`: "Decimals that are 0 do not have to be shown" sounds optional, but the tests insist on it.
  Write "Decimals that are 0 at the end are not shown: 55 kg, not 55.000 kg."
- **Nit**, `.meta/exemplar.wren:24-28`: with precision 0 and weight 4.9, it shows "-0 kg" (confirmed).
- **Nit**, `.docs/hints.md:28`: name `pow`, or link its section.

### static-fields / camp-badges

**Minor fixes.** Solved on the first run.

- **Suggestion**, `exercises/concept/camp-badges/.docs/instructions.md:60-61`: after a reset, an old badge can have the same number as the newest, and the exemplar's `isLatest` is `true` for both (confirmed).
  Say that badges from before a reset do not matter, or keep the newest badge in a static field, and test it.
- **Nit**, `camp-badges.spec.wren:23-24`: the test uses a list, which is not in this learner's chain.
- **Nit**, `concepts/static-fields/introduction.md:60`: "The method `new` belongs to an object" is confusing.
  Write "Inside a constructor, a name alone is looked up on the new object, so it has to write `Visit.total`, not just `total`."

## Structure and readiness

Not reviewed: the structure reviewer was not part of this round.
Within the two batches, the order works, later tasks build on earlier ones, and the difficulty suits each place.
`STATUS.md` already lists the missing icons, the missing `task_id`s, and the `wip` and `status.concept_exercises` settings.

## Checks

| Command | Result |
| ------- | ------ |
| `review_tool.py verify` | 30 exemplars pass, 30 stubs load and fail as they should |
| `scripts/check_concept_docs.py`, 13 concepts | 26 files, 207 blocks, 333 results, 0 files with problems |
| `scripts/check_concept_exercise.py`, 13 exercises | 0 problems |
| `scripts/check_links.py`, 13 concepts | 50 links on 27 pages, 0 problems |
| `scripts/check_prerequisites.py` | 0 errors, 0 warnings |
| `bin/configlet lint` | passed |
| `bin/configlet generate` | every introduction is up to date |

## Decisions

On 2026-12-26, the user decided to apply all 31 findings, and to correct `CLAUDE.md`.
All of them have been applied; the line numbers above are those of the commit that was reviewed.

These choices were made where a finding left more than one way, or where the fix differs from the one above:

- **`factory-sensors`, last test**: it takes the expected message from the student's own `temperatureCheck`, rather than checking how the message starts.
  This also accepts `500 < temperature`, whose message is another one again.
- **`factory-sensors`, task 5**: the message that is passed on starts with "call an engineer: ".
  Trial solutions that never catch the error, or that make up the message, now fail.
- **`camp-badges`**: the instructions say that badges from before a reset do not matter; the exemplar is unchanged.
- **`min`, `max` and `pow`**: taught in the introduction of `numbers`, and the hints of `ordering-ordeal` and `weighing-machine` link there.
- **`isEmpty`**: replaced by `count == 0` in the exemplar of `librarians-ledger`.
  The exemplar of `recycling-robot`, in batch 5, uses `isEmpty` too, and was left alone.
- **`skip.test`**: explained in `concepts/basics/about.md`.
