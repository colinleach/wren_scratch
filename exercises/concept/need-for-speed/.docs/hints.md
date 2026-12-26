# Hints

## General

- The [Classes concept][concept-classes] shows constructors, fields and getters.
- The Wren guide has a page about [classes][ref-guide-classes].
- If a test received `null`, check that the field has been given a value, and that its name is spelled the same everywhere.

## 1. Make a remote-controlled car

- The parameters are gone when the constructor ends, so keep their values in [fields][ref-guide-fields].
- The battery and the distance need fields too, although they are not parameters.
- A getter can be as short as the name of a field.

## 2. Check for a drained battery

- Compare two of the car's fields.
- A battery that has exactly as many percent as the drain is enough for one more drive.

## 3. Drive the car

- Your getter from task 2 tells whether the car can move.
- Two fields change.
  Give each one a new value that is based on the old one.

## 4. Make a nitro car

- This is a second [constructor][ref-guide-constructors], so it has to set up every field, as the first one does.

## 5. Make a race track

- This class needs only one field.

## 6. Check if a car can finish a race

- The track cannot see the fields of the car, but it can use the car's [getters][ref-guide-getters].
- First work out how many times the car can still be driven.
  Part of a drive does not count.

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
[ref-guide-classes]: https://wren.io/classes.html
[ref-guide-constructors]: https://wren.io/classes.html#constructors
[ref-guide-fields]: https://wren.io/classes.html#fields
[ref-guide-getters]: https://wren.io/classes.html#getters
