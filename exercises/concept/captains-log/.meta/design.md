# Design

## Goal

Teach the `randomness` concept: the `Random` class.

## Learning objectives

- Import `Random`, and make one generator for the whole file.
- Get random whole numbers and numbers with a fraction, between two limits.
- Pick items from a list.
- Shuffle a copy of a list.

## Out of scope

- Seeds, which only `about.md` covers.
- `import` in general, which belongs to `modules`.

## Concepts

- `randomness`

## Prerequisites

- `ranges`

## Notes for maintainers

- The stub has neither the import nor the generator, since writing them is part of the exercise.
- The tests call each method 1000 times, or 50000 times to catch a registry number of 10000, which slips through in fewer than one in 200 runs.
- Two tests check that both limits can occur, in up to 500000 calls, and stop as soon as they have seen both.
  A solution that rounds a `float` gives 42000 only once in 20000 calls, so fewer calls would not be safe.
- With a correct solution, the chance that a test fails is far below one in a million.
- `Random.new()` takes its seed from the time in seconds, so a solution that makes a new generator in each call gives the same result every time, and fails.
