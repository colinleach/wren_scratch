# Design

## Goal

Teach the `custom-sequences` concept: the iterator protocol, and subclasses of `Sequence`.

## Learning objectives

- Write `iterate` and `iteratorValue`.
- Choose an iterator that holds what the next step needs.
- Use a sequence without an end with `take`, and in a loop that is left early.
- End a sequence with `false`.

## Out of scope

- Fibers as generators, which belong to `fibers`.

## Concepts

- `custom-sequences`

## Prerequisites

- `inheritance`
- `sequences`

## Notes for maintainers

- In the stub, `Halving` has no superclass, since adding it is part of task 4.
  `LucasNumbers` has one, so that students can start with the two methods.
