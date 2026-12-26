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
- In task 5, the message that is passed on starts with "call an engineer: ", since a solution that never catches the error would pass if the message stayed the same.
- The last test takes the expected message from task 2, since it depends on the operator that the student compares with.
- The stub itself uses `Fiber.abort`, so students have seen it since the first exercise.
