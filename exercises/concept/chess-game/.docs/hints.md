# Hints

## General

- The [Ranges concept][concept-ranges] shows how to make a range, and how to use one on lists and strings.
- The Wren documentation lists everything that a [range][ref-core-range] can do.

## 1. Define the ranks and files

- Think about whether the range needs two dots or three.

## 2. Check if a square is valid

- Ranges and strings both have a [method][ref-core-range] that tells whether something is in them.
- Both parts of the square must be valid.

## 3. Get a player's nickname

- A [range in the brackets][ref-guide-ranges] after a string takes out a part of it.
- Negative numbers count from the end of the string.

## 4. Create a message for a move

- Take the square apart first, into its file and its rank.
- The rank can have more than one digit.
- Convert the rank to a number before you check it, since `1` and `"1"` are not equal.
- Your methods from tasks 2 and 3 do the rest.

## 5. List the ranks as a player sees them

- The [Strings concept][concept-strings] shows how to compare two strings.
- A range can go down as well as up.
- The result has to be a list, not a range.
- If you call a method on a range, put the range in parentheses.

## 6. Show the opening moves

- A range in the brackets works for [lists][ref-guide-slices] too.
- If the number is 2, you need the positions 0 and 1.
- For 0 moves, the range must be empty, so think about the number of dots.

[concept-ranges]: https://exercism.org/tracks/wren/concepts/ranges
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-core-range]: https://wren.io/modules/core/range.html
[ref-guide-ranges]: https://wren.io/values.html#ranges
[ref-guide-slices]: https://wren.io/lists.html#slices-and-ranges
