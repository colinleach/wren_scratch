# Hints

## General

- The [Null concept][concept-null] shows how to check for `null`, and how to replace it.
- The Wren guide explains which values [count as true][ref-guide-truth].

## 1. Show the department

- One of the [logical operators][ref-guide-logical] gives its right side when its left side is missing.

## 2. Show the ID

- There are two cases, and each has a string as its result.
- [Interpolation][ref-guide-interpolation] puts the ID between the brackets.

## 3. Print a badge

- Your methods from tasks 1 and 2 already take care of the missing values.

## 4. Find out how to contact an employee

- The operator that helped in task 1 can be used several times in a row.

## 5. Measure a badge

- `null` has no [length][ref-core-string], so deal with it before you ask for one.
- An empty string is not `null`.

[concept-null]: https://exercism.org/tracks/wren/concepts/null
[ref-core-string]: https://wren.io/modules/core/string.html
[ref-guide-interpolation]: https://wren.io/values.html#interpolation
[ref-guide-logical]: https://wren.io/control-flow.html#logical-operators
[ref-guide-truth]: https://wren.io/control-flow.html#truth
