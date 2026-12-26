# Hints

## General

- The [Code Points concept][concept-code-points] shows how to compare and change characters.
- The same comparison is needed several times, so a method of your own that does it can save work.

## 1. Recognize a digit

- The digits have [code points][ref-core-codepoints] that follow each other.
- Compare the code point of the character with those of the first and the last digit.
- The code point of `0` is not 0.

## 2. Recognize a small Greek letter

- This works like task 1, with other limits.
- You do not need to know the code points: ask Wren for that of `α`.

## 3. Change a capital letter to a small one

- Check first that it is one of the letters to change.
- All the capital letters have the same distance to their small letters.
- [`String.fromCodePoint`][ref-core-fromcodepoint] gives the character back.

## 4. Transform a character

- Go through the table row by row, and return as soon as one of them fits.
- The [String Methods concept][concept-string-methods] shows a method that removes whitespace.
  What is left of a space after that?

## 5. Clean a string

- A `for` loop gives the characters of a string one by one.
- Start with an empty string, and add to it.

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-string-methods]: https://exercism.org/tracks/wren/concepts/string-methods
[ref-core-codepoints]: https://wren.io/modules/core/string.html#codepoints
[ref-core-fromcodepoint]: https://wren.io/modules/core/string.html#string.fromcodepoint(codepoint)
