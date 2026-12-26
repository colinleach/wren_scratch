# Design

## Goal

Teach the `static-fields` concept: values that belong to the class.

## Learning objectives

- Set static fields in a static method.
- Change a static field in a constructor.
- Decide whether a value belongs to one object or to the class.

## Out of scope

- Variables at the top level of a file, which only `about.md` covers.

## Concepts

- `static-fields`

## Prerequisites

- `classes`

## Notes for maintainers

- The static fields last from one test to the next, so each test calls `reset()` first.
- The original calls the method of task 3 `set_camp`.
  Here it is `reveal`, since setters belong to `getters-setters`.
