# Hints

## General

- The [Strings concept][concept-strings] shows how to put values into a string.
- Every space and punctuation mark counts, so compare your result carefully with the expected one.

## 1. Welcome a new guest to the party

- [Interpolation][ref-guide-interpolation] puts the name in the middle of the text.

## 2. Welcome a guest whose birthday is today

- Interpolation works for numbers too.
- A string can contain more than one interpolation.

## 3. Show a line of the guest list

- Work out how many dots are needed, from the [number of characters][ref-core-string] in the name.
- One of the operators [repeats a string][ref-core-string].

## 4. Give directions

- Your method from task 1 returns the first line.
- An [escape sequence][ref-guide-strings] stands for a line break.
- Rounding works on whole numbers only, so multiply first, and divide afterwards.
  The [Numbers concept][concept-numbers] shows how to round.
- If the message is long, build it in parts.
  A line of code may end with `+`, but the next one may not start with it.

[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-core-string]: https://wren.io/modules/core/string.html
[ref-guide-interpolation]: https://wren.io/values.html#interpolation
[ref-guide-strings]: https://wren.io/values.html#strings
