# Hints

## General

- The [Sequences concept][concept-sequences] shows the methods that you need.
- The Wren documentation has all the methods of [sequences][ref-core-sequence].
- If the tests find an "instance of" something instead of a list, something is missing at the end.

## 1. Recognize emphatic customers

- One [method][ref-core-sequence] tells whether something is true for every item.

## 2. Choose the emphatic customers

- Each item of the list is itself a list, with the ratings of one customer.
- Your method from task 1 can decide which ones to keep.

## 3. Change the ratings to 0 and 1

- The result has as many items as before, and each depends only on the old one.
- `?:`, from the [Conditionals concept][concept-conditionals], chooses between two values.

## 4. Prepare all the data

- Your methods from tasks 2 and 3 do most of the work.
- The one from task 3 is for one customer, so call it for each of them.

## 5. Count the favorites

- `count` can also take a function.

## 6. Advertise the best cheeses

- Do it in three steps: choose the available cheeses, take the first ones, and make a string of them.
- The order of the steps matters.
- The [String Methods concept][concept-string-methods] shows how to check the end of a name.

[concept-conditionals]: https://exercism.org/tracks/wren/concepts/conditionals
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[concept-string-methods]: https://exercism.org/tracks/wren/concepts/string-methods
[ref-core-sequence]: https://wren.io/modules/core/sequence.html
