# Design

## Goal

Teach the `type-checking` concept: finding out what a value is.

## Learning objectives

- Use `is` with built-in classes and with a superclass.
- Check the type before using a method that not every value has.
- Recognize the special values of `Num`.
- Convert a string to a number, and check whether that worked.
- Use the class of a value as the key of a map.

## Out of scope

- `name` and `supertype` of a class, which only `about.md` covers.

## Concepts

- `type-checking`

## Prerequisites

- `inheritance`
- `maps`

## Notes for maintainers

- The tasks of the original that ask an object for its properties are left out, since Wren cannot do that.
- `Num.fromString` also accepts `"0x1f"`, `"1e3"` and spaces around the number, so the instructions define a numeric string by what can be converted, and the tests leave out these cases.
- Task 6 is new, for `type`.
