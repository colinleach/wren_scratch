# Design

## Goal

Teach the `fibers` concept: fibers that pause and hand over values.

## Learning objectives

- Return a fiber that yields values, with or without an end.
- Call one fiber from another.
- Go through all the values of a fiber with `isDone`.

## Out of scope

- Passing values into a fiber, `transfer`, and errors in fibers, which only `about.md` covers.

## Concepts

- `fibers`

## Prerequisites

- `errors`
- `maps`

## Notes for maintainers

- In the original, the letters end after a given number.
  Here they never end, so that `while (true)` has a use.
- Task 3 is new, for `isDone`.
- `Fiber.yield` outside a new fiber pauses the test itself, and the test runner then stops with "Null does not implement 'error'.", and no results at all.
  The hints mention this.
