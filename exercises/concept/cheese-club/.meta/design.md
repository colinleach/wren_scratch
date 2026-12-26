# Design

## Goal

Teach the `sequences` concept: the methods that work on every item of a sequence.

## Learning objectives

- Change items with `map`, and choose them with `where`.
- Use `toList` to turn a lazy sequence into a list.
- Ask about all the items with `all` and `count`.
- Chain several methods, with `take` and `join`.

## Out of scope

- `reduce`, which belongs to a concept of its own.
- Writing a sequence, which belongs to `custom-sequences`.

## Concepts

- `sequences`

## Prerequisites

- `functions`
- `string-methods`

## Notes for maintainers

- The customers are a list, not a map as in the original, since `where` on a map does not give a map.
- Tasks 5 and 6 are new.
