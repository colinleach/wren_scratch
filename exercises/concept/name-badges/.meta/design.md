# Design

## Goal

Teach the `null` concept: checking for a missing value, and replacing it.

## Learning objectives

- Compare a value with `null`.
- Replace `null` with another value, with `||`.
- Know that only `false` and `null` count as false.
- Avoid calling a method on `null`.

## Out of scope

- Raising errors, which belongs to `errors`.
- `&&` with values other than booleans, which only `about.md` covers.

## Concepts

- `null`

## Prerequisites

- `conditionals`
- `strings`

## Notes for maintainers

- The original story puts the department in upper case, which Wren cannot do directly.
- Tasks 1 and 2 split what the original does in one function, so that no task changes the method of an earlier one.
- The task about salaries is left out, since lists and loops come later.
