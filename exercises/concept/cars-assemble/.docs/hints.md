# Hints

## General

- The [Conditionals concept][concept-conditionals] shows the comparisons, and the ways to choose.
- The Wren guide has a page about [control flow][ref-guide-control].

## 1. Calculate the success rate

- Turn each percentage into a fraction first.
- Start with one end of the table, and use [`if`][ref-guide-if] for each row.
- The conditions are tried in order, so each one needs only one limit.
- If a test received `null`, there is a speed for which no `return` is reached.

## 2. Calculate the production rate per hour

- Work out how many cars are produced at this speed, whether they work or not.
- Your method from task 1 says which fraction of them to keep.

## 3. Calculate the number of working items per minute

- You know how many cars are produced in an hour, and how many minutes an hour has.
- The [Numbers concept][concept-numbers] shows how to leave out the part of a car that is not finished.

[concept-conditionals]: https://exercism.org/tracks/wren/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[ref-guide-control]: https://wren.io/control-flow.html
[ref-guide-if]: https://wren.io/control-flow.html#if-statements
