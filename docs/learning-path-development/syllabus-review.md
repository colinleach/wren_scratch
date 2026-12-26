# Syllabus review

The syllabus was reviewed in two rounds.
The first, on batches 1 and 4, comes first; the second, on batches 2, 3 and 5, starts at "Second round" below.
A review of the structure and the readiness for a launch followed, and is at the end, under "Structure review".

## Method

- **Date and commit**: 2026-12-26, at `80d8544`, with a clean working tree.
- **Scope**: 13 of the 31 concepts, each with its exercise.
  - Batch 1: `basics`, `booleans`, `numbers`, `bitwise-operations`, `conditionals`, `strings`, `null`.
  - Batch 4: `sequences`, `reduce`, `sorting`, `errors`, `getters-setters`, `static-fields`.
- **Not reviewed in this round**: batches 2, 3 and 5, and the structure of the syllabus as a whole.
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

## Second round: batches 2, 3 and 5

- **Date and commit**: 2026-12-26, at `258dc9e`, with a clean working tree.
- **Scope**: the other 18 concepts, 17 of them with an exercise.
  - Batch 2: `classes`, `lists`, `overloading`, `ranges`, `string-methods`, `loops`.
  - Batch 3: `maps`, `recursion`, `code-points`, `randomness`, `functions`, `closures`.
  - Batch 5: `inheritance`, `type-checking`, `operator-overloading`, `custom-sequences`, `fibers`, `modules` (docs only).
- **Not reviewed**: the structure of the syllabus as a whole.
- **Method**: as in the first round, with three new reviewers.
- **Result**: 63 findings, and none dropped: 7 Must Fix, 30 Suggestions and 26 Nits.
  Two were raised to Must Fix, under `lists` and `ranges`, since the docs say something that is not true.

Every exercise can be solved from the introductions, and the reviewers solved 16 of the 17 on the first run.
The exception was `recycling-robot`, where `&&` gave `null` instead of `false`.
One reviewer read the hints and the files of several exercises together before starting, which makes their first runs weaker evidence.

"Confirmed" below means that the claim was reproduced by running code.

### Must Fix in the second round

| File | Problem | Fix | Confirmed by |
| ---- | ------- | --- | ------------ |
| `concepts/lists/about.md:106` | "The right side of `+` must be a list as well": any sequence will do, and a string is split into characters. | "A single item must be put in a list first: `list + [item]`." | `[1] + (2..3)` gives `[1, 2, 3]`, and `[1] + "ab"` gives `[1, a, b]`. |
| `concepts/ranges/about.md:15` | "Rust and Kotlin do not" use the dots in the same way: in Kotlin, `1..5` includes 5, as in Wren. | "In Rust, `1..5` stops before 5", without Kotlin. | Knowledge of Kotlin; not run. |
| `concepts/recursion/about.md:120` | "`slow(60)` would take many years": it would take a few days. | "would take days". | `slow(30)` takes 0.11 s, which makes `slow(60)` about 2.5 days. |
| `concepts/code-points/introduction.md:8-9` | "An index picks one of them" is wrong after a character that is not ASCII, since the index counts bytes. | "The index 0 gives the first of them, and `toList` makes a list of them all." | `"éa".codePoints[1]` gives `-1`. |
| `exercises/concept/captains-log/captains-log.spec.wren:28-36` | `int(1000, 9999)`, which never gives 9999, passes, though the end of a range is the main trap of the concept. | Test that both 1000 and 9999 appear in about 200,000 numbers. | Running the exemplar with 9999: every test passes. |
| `concepts/closures/about.md:138` | "Different from JavaScript, where `this` depends on how a function is called": arrow functions work as in Wren. | Say that it is like an arrow function, but not like one written with `function`. | Knowledge of JavaScript; not run. |
| `concepts/custom-sequences/introduction.md:42` | It does not say that the iterator `0` does not end a loop, so a student whose `iterate` stops at 0 gets a `timeout`, and no results at all. | "`0` does not end the loop, since it counts as true: only `false` does, and `null`." Say so in hint 4 as well. | A sequence whose `iterate` counts down goes on past 0; the reviewer's run gave `timeout`. |

### Themes of the second round

1. **`==` on strings is not in any introduction**, but `lillys-lasagna-leftovers` and `chess-game` need it.
   `conditionals` says that the operators compare numbers, and only `strings/about.md` mentions text.
2. **What `&&` gives back, and what counts as true.**
   The introduction of `null` teaches that `||` gives one of its sides, but not that `&&` does.
   This cost a run in `recycling-robot`, and is close to the problem with `0` in `custom-sequences`.
3. **A lowercase name in a method is a call on `this`.**
   This explains the messages that students see in `loops`, `classes` and `randomness`, but no introduction of theirs says so.
4. **Warnings that are only in `about.md`**, although the exercise can run into them: forgetting `super`, `0` as an iterator, and `Fiber.yield` outside a fiber.
5. **Tests that miss a rule of the instructions**: in `captains-log`, and in `elyses-enchantments`, where returning a changed copy passes in tasks 4 to 7.
6. **Branches** are kept apart well again: the slips are maps in the introduction of `custom-sequences`, `Random` in that of `modules`, and several `about.md` files without a link.

### Findings by concept in the second round

#### classes / need-for-speed

**Minor fixes.**

- **Suggestion**, `concepts/classes/about.md:150`: "a lowercase name that is not a variable is looked up on `this`" is wrong for a variable at the top level of the file (confirmed).
  Write "that is not a parameter or a variable of the method itself", and mention the capital letter.
- **Nit**, exemplar and `concepts/classes/introduction.md:65`: `return` without a value is not taught in any introduction.

#### lists / elyses-enchantments

**Minor fixes.**

- **Must Fix**: the claim about `+`.
- **Suggestion**, `elyses-enchantments.spec.wren:45-83`: test in tasks 4 to 7 too that the stack itself has changed.
  A solution that returns a copy there passes (the reviewer ran it).
- **Nit**, `concepts/lists/introduction.md:49-53` and `about.md:63-72`: a table row does not line up.

#### overloading / lillys-lasagna-leftovers

**Minor fixes.**

- **Suggestion**, `.docs/instructions.md:29`: task 2 needs `==` on strings (theme 1).
  Add it to `concepts/strings/introduction.md`.
- **Suggestion**, `concepts/overloading/about.md:38,49,105-126`: it uses instances, constructors and fields; link the Classes concept.
- **Nit**, `lillys-lasagna-leftovers.spec.wren:49`: call the test "the usual number of alien containers".
- **Nit**, exemplar, `remainingMinutesInOven(_)`: it never mentions `"normal"`, although hint 2 says that every style needs its own `return`.

#### ranges / chess-game

**Minor fixes.**

- **Must Fix**: the claim about Kotlin.
- **Suggestion**, `concepts/ranges/introduction.md:50`: "`list[0...n]` always gives the first `n` items" fails if the list is shorter: "Range end out of bounds." (confirmed).
- **Suggestion**, `.docs/instructions.md:69`: task 5 needs `==` on strings (theme 1).
- **Nit**, `.docs/instructions.md:72-74`: add an example for `"black"`.

#### string-methods / log-levels

**Minor fixes.**

- **Suggestion**, `.docs/instructions.md:40`: "the word `disk`" leaves open whether "Disk almost full", the example of task 1, is urgent.
  It is not, as `"Disk".contains("disk")` is `false` (confirmed).
  Say that it must be in lower case, and use another message in task 1.
- **Nit**, `concepts/string-methods/introduction.md:35`: say that in `dot + 1..-1` the arithmetic is done first.

#### loops / bird-watcher

**Minor fixes.**

- **Suggestion**, `concepts/loops/introduction.md:51` and `about.md:71-79`: in a method, using a variable after its loop gives "Shop metaclass does not implement 'sum'.", which does not look like a problem of scope (confirmed).
- **Suggestion**, `.docs/instructions.md:27-35`: `contains(0)` solves task 3 without the loop that `design.md` wants practised.
  Accept it and say so in the hints, or ask for a day with fewer than a given number of birds.

#### maps / gross-store

**Ready.**

- **Suggestion**, `concepts/maps/introduction.md:82-83` and `about.md:13,107-108,126`: `{"apple": 3}.keys.toList` is an error as a line of its own (confirmed); the script that checks the docs hides this.
  Use a variable.
- **Suggestion**, `concepts/maps/introduction.md:6-12`: show a method that returns a map on several lines, since task 1 needs one.

#### recursion / pipers-pie

**Minor fixes.**

- **Must Fix**: the claim about `slow(60)`.
- **Suggestion**, `concepts/recursion/introduction.md:37-38`: say that endless recursion shows no error, but goes on until the memory runs out.

#### code-points / squeaky-clean

**Minor fixes.**

- **Must Fix**: the claim about an index.
- **Suggestion**, `concepts/code-points/about.md:87-103`: add that `codePoints[i]` counts bytes too.
- **Suggestion**, `concepts/code-points/introduction.md:32-36`: `isFirstHalf` is the solution of tasks 1 and 2 with other letters; use an example of another shape.
- **Nit**, `.docs/instructions.md:47`: a table row does not line up.
- **Nit**, `squeaky-clean.wren:2`: remove the blank line.

#### randomness / captains-log

**Minor fixes.**

- **Must Fix**: the test for the registry numbers.
  `design.md` chose 50,000 numbers to catch 10000, but does not mention 9999.
- **Suggestion**, `concepts/randomness/introduction.md:34-44`: the table uses the lowercase name `random`, right after saying that the name needs a capital letter; use `Dice`.
- **Suggestion**, `concepts/randomness/introduction.md:18`: show the error for a lowercase name: "Game metaclass does not implement 'dice'." (a message of this form is confirmed).
- **Suggestion**, `captains-log.spec.wren:54-57`: no test checks that 42000 can occur in task 4.
- **Nit**, `.docs/instructions.md:29`: say "both included".
- **Nit**, `concepts/randomness/about.md:39`: a `for` loop is not in this learner's chain.
- **Nit**, `concepts/randomness/about.md:82`: `sample("ABC")` works (confirmed), so write "is meant for lists".

#### functions / secret-agent

**Ready.**

- **Nit**, `concepts/functions/introduction.md:76`: a `for` loop without braces has not been taught.

#### closures / coordinate-transformation

**Minor fixes.**

- **Must Fix**: the comparison with JavaScript.
- **Suggestion**, `concepts/closures/introduction.md:48`: say that a closure can assign to a parameter as well (confirmed), which task 5 relies on.

#### inheritance / wizards-and-warriors

**Ready.**

- **Suggestion**, `concepts/inheritance/introduction.md:36-37`: say that without `super` the fields of the superclass stay `null`, with no error (confirmed).
- **Suggestion**, `.docs/instructions.md:7`: "leave out the methods that a class can inherit" sounds as if something must be deleted.
- **Nit**, `introduction.md:42` and `about.md:80`: add "or, if it has none, that of the nearest superclass".
- **Nit**, `about.md:79`: "signature" is not in this learner's chain.
- **Nit**, `about.md:121`: `super.name` can be read as the getter `name`.
- **Nit**, `about.md:92,143,170-176`: link the concepts of lists and loops.
- **Nit**, `wizards-and-warriors.spec.wren:34,42,84`: these tests use `is`, which is taught later; add a hint.

#### type-checking / recycling-robot

**Minor fixes.** The first run failed two tests, with `null` in place of `false`.

- **Suggestion**, `concepts/type-checking/introduction.md:44`: `&&` also stops at `null`, and then gives `null` (confirmed).
  Say so here, or in the introduction of `null` (theme 2), and in hint 3.
- **Suggestion**, `introduction.md:74` and `about.md:97`: `Num.fromString("1e400")` aborts with "Number literal is too large." (confirmed).
- **Suggestion**, `.docs/instructions.md:7`: so "no value may lead to an error" is not true of the exemplar (confirmed).
- **Suggestion**, `.docs/instructions.md:80`: say whether `0 / 0` counts as a number in task 6; the exemplar says yes, though task 2 says no.
- **Nit**, exemplar, `isNonEmptyList`: `isEmpty` is not in any introduction; use `count > 0`.
- **Nit**, `about.md:29`: link the Sequences concept.

#### operator-overloading / hyperia-forex

**Ready.**

- **Suggestion**, `.docs/instructions.md:8-9`: the rule about different currencies leaves out division, which a test checks.
- **Nit**, `concepts/operator-overloading/introduction.md:79,90`: explain `this` before the example that uses it.
- **Nit**, `about.md:139`: `contains` uses `==`, but `indexOf` does not (confirmed).

#### custom-sequences / lucas-numbers

**Minor fixes.**

- **Must Fix**: the iterator `0`.
- **Suggestion**, `.docs/hints.md:7`: add "or `iterate` never gives `false`".
- **Nit**, `lucas-numbers.wren:4,8`: the parameter name `pair` gives away a decision that the instructions leave to the student; use `iterator`.
- **Nit**, `introduction.md:3` and `about.md:3`: maps are not in this learner's chain.

#### fibers / plane-tickets

**Minor fixes.**

- **Suggestion**, `concepts/fibers/introduction.md:73-79`: the last example is the solution of task 3; let it do something else.
- **Suggestion**, `about.md:55-56`: in the test runner, a `Fiber.yield` outside a fiber loses all the results, with "Null does not implement 'error'."; say so here, and in the introduction.
- **Nit**, `introduction.md:36`: `1..count` goes wrong for a count of 0, and no test calls `seats(0)`.
- **Nit**, `about.md:90`: `each` is not in this learner's chain.
- **Nit**, `about.md:169`: link the Custom Sequences concept.

#### modules (docs only)

**Ready.** It fits anywhere after `classes`.

- **Suggestion**, `concepts/modules/introduction.md:39-42`: explain `Random.new()` and `int(10)`.
- **Suggestion**, `introduction.md:17`: say why `MaxSide` starts with a capital letter.

### Checks of the second round

| Command | Result |
| ------- | ------ |
| `review_tool.py verify` | 30 exemplars pass, 30 stubs load and fail as they should |
| `scripts/check_concept_docs.py` | 62 files, 470 blocks, 800 results checked, 0 files with problems |
| `scripts/check_concept_exercise.py` | 30 exercises, 0 trial solutions, 0 problems |
| `scripts/check_links.py` | 102 links on 51 pages, 0 problems |
| `scripts/check_prerequisites.py` | 0 errors, 0 warnings |
| `bin/configlet lint` | passed |
| `bin/configlet generate` | every introduction is up to date |

### Decisions of the second round

On 2026-12-26, the user decided to apply all 63 findings.
All of them have been applied; the line numbers above are those of the commit that was reviewed.

The user made these two choices:

- **`bird-watcher`, task 3**: `contains` is accepted as a solution, and the hints mention it.
- **`recycling-robot`, task 6**: every `Num` goes into the bin for metal, even `0 / 0`, as in the exemplar; the instructions say so, and a test checks it.

These were made by Claude, where a finding left more than one way:

- **`captains-log`**: the new tests check that both limits can occur, in tasks 2 and 4, with up to 500,000 calls each.
  They stop as soon as they have seen both, and the whole run still takes less than a second with the exemplar.
- **`==` on strings**: taught in the introduction of `strings`, and the hints of `lillys-lasagna-leftovers` and `chess-game` link there.
- **`&&`**: the introductions of `null` and `type-checking` both say that it can give `null`.
- **`lillys-lasagna-leftovers`**: the hint about `return` was changed, not the exemplar.
- **`recycling-robot`**: the instructions say that no string holds a number that is too large; the exemplar does not catch that error.
- **`lucas-numbers`**: the parameter is called `iterator` in both classes of the stub, not only in `LucasNumbers`.
- **`plane-tickets`**: a new test calls `seats(0)`.

## Structure review

- **Date and commit**: 2026-12-26, at `875ca8f`, with a clean working tree.
- **Scope**: the order of the concepts, `modules`, the track files, consistency, difficulty and readiness.
- **Method**: one new reviewer, who read all the introductions, instructions, stubs and exemplars, and parts of the other files, but solved no exercises.
  They saw `STATUS.md` before reading the rule against it, so they were not quite free of the maintainers' view.
- **Result**: 22 findings, and none dropped: 2 Must Fix, 14 Suggestions and 6 Nits.

**The lessons are ready for a `beta`, but the configuration of the track is not.**
The order is sensible, functions and block arguments come before everything that needs them, and the difficulty rises steadily.

### Must Fix in the structure

| When | Problem | Fix | Confirmed by |
| ---- | ------- | --- | ------------ |
| Before any merge upstream | None of the 31 concepts has a `status`, which then counts as `active`, so they would be announced while their exercises are still `wip`. `STATUS.md` says wrongly that they are `wip`. | Add `"status": "wip"` to each, and correct `STATUS.md`. | `config.json`, and Exercism's page about it. The clones of Rust, Python and Julia leave it out as well, so it matters only while a syllabus is unfinished. |
| Before a launch | All 122 practice exercises have empty `practices` and `prerequisites`, so no concept has practice exercises, and none is unlocked by a concept. | Fill them in; the reviewer names 3 to 8 exercises for each concept as Exercism's advice. | `config.json`. The advice was not checked. |

### Order

- **Suggestion**, `concepts/ranges/introduction.md`, "Part of a list": `days[1..3] // => [Tue, Wed, Thu]` is the first printed list of strings; say that the quotes are left out.
- **Suggestion**, `concepts/strings/introduction.md:67`: say that the website does not show what `System.print` prints; only `basics/about.md` does.
- **Nit**, `concepts/basics/introduction.md:5`: explain `// Error: ` as well as `// => `.
- **Nit**: no introduction up to `party-robot` shows how to continue a long expression on the next line, but the hint of its task 4 does.

### The concept without an exercise

- **Suggestion**: only `concepts/randomness/about.md` links to `modules` (confirmed); link it from the `about.md` of `basics` and `classes` too.
- **Suggestion**: the website shows `about.md` only after the exercise is done, so students may never see that of `modules`.
  How it treats a concept without an exercise is not known; ask Exercism.

### Track files

The five below are the same as upstream, or come from there, so they could be fixed here or there.

- **Suggestion**, `exercises/shared/.docs/tests.md`: it does not mention `skip.test`, so a student who works locally sees "10 skipped, 1 passed", and can think that all is well.
- **Suggestion**, `docs/TESTS.md`: it leaves out `wrenc package.wren install`.
- **Suggestion**, `docs/LEARNING.md`: at the launch, mention the syllabus.
- **Suggestion**, `docs/INSTALLATION.md`: remove "No idea if any of this is correct" and the text about Node.
- **Nit**, `docs/INSTALLATION.md`: the version is shown in another form than `wrenc` prints here.
- **Nit**, `config.json`, `key_features`: "on it's feet" should be "on its feet" (confirmed).

### Consistency

- **Suggestion**: the stubs say "implement this function", but `functions` teaches that methods are not functions.
  This is on purpose, to match the practice exercises (see `STATUS.md`).
- **Suggestion**, `weighing-machine/.meta/exemplar.wren:26`: `+ 0 // turns -0 into 0` was added in the first round, for a Nit, but nothing asks for it.
  Remove it.
- **Nit**: the website may not highlight blocks marked `wren-ignore`; look at a rendered page.
- **Nit**: "static method" becomes "method" after `lasagna`, which is clear up to `classes`.

### Difficulty

- **Suggestion**: no exercise needs to move.
  `elyses-enchantments`, `recycling-robot` and `camp-badges` are easy for their place, and `pipers-pie`, task 4 of `ordering-ordeal` and task 4 of `coordinate-transformation` are hard.
  If one is changed, `recycling-robot` could have a harder last task.

### Readiness

- **At the launch**: set `status.concept_exercises` to `true`, and the exercises to `beta`.
- **Suggestion**: nine icons are missing, as `STATUS.md` lists; the requests are public issues.
- **Suggestion**: the test runner gives no `task_id` and no `test_code`, which does not block a launch.
- **Suggestion**: let a person who does not know Wren try the first ten or so exercises.

### Checks of the structure review

`bin/configlet lint` and `bin/configlet generate` passed.
`check_prerequisites.py`, `check_links.py` (102 links), `check_concept_exercise.py` (30 exercises) and `check_concept_docs.py` (805 results) found no problems.
None of them notices a missing `status`.

### Decisions of the structure review

On 2026-12-26, the user decided to apply these, and they have been applied:

- the wording in the introductions of `basics`, `strings` and `ranges`;
- links to `modules` from the `about.md` of `basics` and `classes`;
- the exemplar of `weighing-machine`, without `+ 0`, which undoes a fix of the first round;
- `skip.test` in `exercises/shared/.docs/tests.md`;
- the inherited pages `docs/TESTS.md` and `docs/INSTALLATION.md`, and "its feet" in `config.json`, fixed here and not upstream;
- `STATUS.md`, which now says that only the exercises are `wip`.

**Not applied, by the user's decision**: a `status` for the concepts.

The other findings were left for later.
`STATUS.md` lists the main ones under "Deferred work".
