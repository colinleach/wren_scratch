# Design

## Goal

Teach the `overloading` concept: methods with the same name and different numbers of parameters.

## Learning objectives

- Define several methods with one name.
- Call the full version from a shorter one, to supply a default value.
- Read a signature in an error message.

## Out of scope

- Overloaded constructors, which only `about.md` covers.
- Telling the types of arguments apart, which belongs to `type-checking`.

## Concepts

- `overloading`

## Prerequisites

- `lists`
- `strings`

## Notes for maintainers

- The stub leaves out the shorter versions on purpose, since writing their signatures is what the exercise is about.
  The instructions say so, and show the message that the tests give until then.
  `INCOMPLETE_STUBS` in `scripts/check_concept_exercise.py` allows this.
- The tests cannot tell whether a shorter version calls the full one or repeats its calculation.
