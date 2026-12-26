# Design

## Goal

Teach the `errors` concept: raising errors, and catching them with a fiber.

## Learning objectives

- Abort with a message.
- Run code in a fiber with `try()`.
- Tell a result from an error with `error`.
- Pass on an error that cannot be dealt with.

## Out of scope

- Everything else that fibers can do, which belongs to `fibers`.

## Concepts

- `errors`

## Prerequisites

- `functions`

## Notes for maintainers

- The original writes to a log, and tells errors apart by their types.
  Here, the reports are strings, and the messages tell the errors apart.
- The stub itself uses `Fiber.abort`, so students have seen it since the first exercise.
