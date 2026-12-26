# Design

## Goal

Teach the `operator-overloading` concept: defining operators for a class.

## Learning objectives

- Define `==` and `!=`, for any argument.
- Define comparisons and calculations.
- Define `-` with one operand.
- Treat different types of the right operand differently.

## Out of scope

- Operators for bits and ranges, and `!`, which only `about.md` mentions.
- Square brackets, which belong to `getters-setters`.

## Concepts

- `operator-overloading`

## Prerequisites

- `type-checking`
- `errors`

## Notes for maintainers

- In the original, `==` raises an error for different currencies.
  Here it gives `false`, as Wren's own `==` does for values that have nothing in common.
- The conversions of the original are left out, since Wren has none.
- The tests of tasks 4 and 5 use `toString`, so that they do not depend on `==`.
