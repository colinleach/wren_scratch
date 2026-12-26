# Design

## Goal

Teach the `ranges` concept: making ranges, and using them to take part of a list or a string.

## Learning objectives

- Tell `..` from `...`.
- Check whether a value is in a range or a string, with `contains`.
- Take part of a string or a list, also from the end.
- Make a range that goes down, and turn a range into a list.

## Out of scope

- Loops over ranges, which belong to `loops`.
- Text that is not ASCII, which belongs to `code-points`.
- `from`, `to`, `min`, `max` and `isInclusive`, which only `about.md` covers.

## Concepts

- `ranges`

## Prerequisites

- `lists`
- `strings`

## Notes for maintainers

- The files are a string, since Wren has no ranges of letters.
- The original changes the nickname to upper case, which Wren cannot do directly.
- Tasks 5 and 6 are new, for ranges that go down, `toList`, and parts of lists.
