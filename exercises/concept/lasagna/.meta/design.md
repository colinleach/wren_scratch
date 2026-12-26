# Design

## Goal

Teach the `basics` concept: enough Wren to understand the files of an Exercism exercise, and to complete its methods.

## Learning objectives

- Write a static method that returns a value, on one line, or on several with `return`.
- Tell a getter from a method with parameters.
- Use parameters, and `+`, `-` and `*`.
- Call another static method of the same class.
- Name a value with `var`.
- Replace a `Fiber.abort` placeholder with working code.

## Out of scope

- Division, `%` and fractions, which belong to `numbers`.
- Booleans and conditionals.
- Text, beyond the placeholder's message.
- Constructors, fields and instances, which belong to `classes`.
- Line breaks in expressions, `System.print`, and a new value for a variable, which only `about.md` covers.

## Concepts

- `basics`: classes with static methods and getters, `return`, `var`, arithmetic, comments, and the exercise files.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- `expectedMinutesInOven` is a getter, so that no variable at the top level of the file is needed: a method could only see one whose name starts with a capital letter.
- The bodies in the stub are on several lines, so a student who writes only an expression there gets `null`. The introduction and the hints warn about it.
- `var` is taught, shown by the exemplar, and optional in every task.
- The expected oven time is 40 minutes, as on most tracks; `julia/lasagna` uses 60.
