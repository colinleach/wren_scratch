# Hints

## General

- The [String Methods concept][concept-string-methods] shows the methods that you need.
- The Wren documentation has all the methods of [strings][ref-core-string].

## 1. Get the message from a log line

- The message starts after the first colon.
- Find the position of the colon, and use a [range][concept-ranges] to take everything after it.
- There is a [method][ref-core-string] that removes the whitespace at both ends.

## 2. Get the level from a log line

- The level starts at the same position in every line, but its length is different.
- The position of the first closing bracket tells where the level ends.

## 3. Reformat a log line

- Your methods from tasks 1 and 2 return the two parts.
- Interpolation, from the [Strings concept][concept-strings], puts them together.

## 4. Find the urgent lines

- Where in the line the level stands matters, so do not just look for it anywhere.
- The word `disk` can be anywhere.

## 5. Hide a secret

- One [method][ref-core-string] changes every occurrence of a text at once.

## 6. Split a log into lines

- One [method][ref-core-string] cuts a string at every line break.
- If the log ends with a line break, an empty string comes last, so remove that line break first.

[concept-ranges]: https://exercism.org/tracks/wren/concepts/ranges
[concept-string-methods]: https://exercism.org/tracks/wren/concepts/string-methods
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-core-string]: https://wren.io/modules/core/string.html
