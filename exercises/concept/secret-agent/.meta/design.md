# Design

## Goal

Teach the `functions` concept: making functions, passing them on, and calling them.

## Learning objectives

- Make a function with `Fn.new`, and return it.
- Take a function as a parameter, and call it with `call`.
- Recognize a block argument as a function.
- Call a function without arguments, only for its effect.

## Out of scope

- Functions that use the variables around them, which belong to `closures`.
- `map`, `where` and other methods of sequences, which belong to `sequences`.
- `arity`, which only `about.md` covers.

## Concepts

- `functions`

## Prerequisites

- `loops`

## Notes for maintainers

- The first task of the original returns a function that remembers a password, which needs a closure, so it is replaced.
- Tasks 3 to 5 are new.
- The blocks in the tests of task 5 are closures, but students do not have to write any.
