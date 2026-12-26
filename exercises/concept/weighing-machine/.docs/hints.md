# Hints

## General

- The [Getters and Setters concept][concept-getters-setters] shows how to define both, also for square brackets.
- The [Classes concept][concept-classes] explains constructors and fields.

## 1. Give the machine a precision

- Keep the precision in a field.
- The constructor is also the place to set up the fields for the later tasks.

## 2. Weigh something

- The name of a [setter][ref-guide-setters] ends with `=`.
- Check the value before you store it.
- The [Errors concept][concept-errors] shows how to abort.

## 3. Adjust the tare

- The field needs its first value in the constructor.

## 4. Display the weight

- This getter has no field of its own, but works out its value.
- To round to 2 decimals, multiply by 100, round, and divide by 100.
  For 3 decimals, use 1000, so the number depends on the precision.
- The [Numbers concept][concept-numbers] shows a method for powers.

## 5. Store weights under a name

- A map in a field can be the memory.
- The setter from task 2 and the getter from task 4 can be used inside the class too.
- A name that is not in a map gives `null`.

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[concept-getters-setters]: https://exercism.org/tracks/wren/concepts/getters-setters
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[ref-guide-setters]: https://wren.io/classes.html#setters
