# Design

## Goal

Teach the `string-methods` concept: searching, trimming, replacing and splitting strings.

## Learning objectives

- Find the position of a text, and use it with a range.
- Remove whitespace.
- Check how a string starts, and what it contains.
- Replace every occurrence of a text.
- Split a string into a list.

## Out of scope

- Changing between upper and lower case, which needs `code-points`.
- `join`, and `trim` with an argument, which the tasks do not need.

## Concepts

- `string-methods`

## Prerequisites

- `ranges`

## Notes for maintainers

- The original returns the level in lower case, which Wren cannot do directly.
- Tasks 4 to 6 are new, since the original needs only `indexOf` and `trim`.
