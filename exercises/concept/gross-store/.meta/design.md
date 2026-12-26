# Design

## Goal

Teach the `maps` concept: making, reading, changing and going through a map.

## Learning objectives

- Write a map literal, and an empty map.
- Look up a value, and deal with a missing key.
- Add, change and remove entries.
- Go through the entries in a loop.

## Out of scope

- Which values can be keys, beyond strings, which only the docs cover.
- `map`, `where` and `reduce` on maps, which belong to later concepts.

## Concepts

- `maps`

## Prerequisites

- `loops`

## Notes for maintainers

- The units have spaces in their names, not underscores as in the original.
- `addItem` takes no map of units, unlike the original, since it can use the getter from task 1.
- Task 6 is new, so that a loop over a map is needed.
  The order of a map is not to be relied on, so its last test compares the names in any order.
