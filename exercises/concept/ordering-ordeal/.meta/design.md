# Design

## Goal

Teach the `sorting` concept: `sort`, with and without a function that compares.

## Learning objectives

- Sort a list, or a copy of it.
- Sort by a part of each item.
- Compare two strings.
- Use a second criterion for items that are equal in the first.

## Out of scope

- Sorting objects that define `<`, which belongs to `operator-overloading`.
- Sorting positions, which only `about.md` covers.

## Concepts

- `sorting`

## Prerequisites

- `sequences`
- `code-points`

## Notes for maintainers

- The original works with permutations, which Wren has no methods for.
  Tasks 3 to 5 sort whole orders instead.
- Wren's `sort` is not stable, so the tests have no items that are equal for the function, except for equal numbers.
