# Hints

## General

- The [Overloading concept][concept-overloading] shows how a shorter version of a method can call the full one.
- A message such as "does not implement 'preparationTime(_)'" says which [signature][ref-guide-signature] is still missing: here, the one with one parameter.
- The shorter versions need `static` too.

## 1. Allow changing the preparation time

- The shorter version has to fill in only one number.

## 2. Allow changing the time in the oven

- The [Conditionals concept][concept-conditionals] shows how to choose between several cases.
- The [Strings concept][concept-strings] shows how to compare two strings.
- Every style needs its own `return`, but the last one does not need a condition.
- The shorter version has empty parentheses.

## 3. Split the leftovers

- Each container takes away one unit of weight.
- The version with one parameter can call the one with two, which can call the one with three.

## 4. Share the leftovers

- The [Numbers concept][concept-numbers] shows how to round down, and how to get what is left over after a division.
- The items of a [list][concept-lists] can be expressions.

## 5. Work out the total cooking time

- Leave out the arguments that have their usual values.

[concept-conditionals]: https://exercism.org/tracks/wren/concepts/conditionals
[concept-lists]: https://exercism.org/tracks/wren/concepts/lists
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-overloading]: https://exercism.org/tracks/wren/concepts/overloading
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-guide-signature]: https://wren.io/method-calls.html#signature
