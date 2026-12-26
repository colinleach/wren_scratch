# Hints

## General

- The [Randomness concept][concept-randomness] shows how to import `Random` and make a generator, and what a generator can do.
- Make only one generator, at the top level of the file, and start its name with a capital letter.
- If a test finds too few different results, check that you do not make a new generator in each call.
- The Wren documentation has all the methods of the [`Random` class][ref-module-random].

## 1. Choose the class of a planet

- One [method][ref-module-random] picks an item of a list.
- A string is not a list, but `toList` can make one from it.

## 2. Invent a registry number

- The end that you give to `int` is not included.
- Interpolation, from the [Strings concept][concept-strings], puts the number after the prefix.

## 3. Invent a stardate

- There is another method for numbers with a fraction, which also takes a start and an end.

## 4. Invent a rounded stardate

- How many different results are there?
  Think about choosing one of them as a whole number first.
- 417326 / 10 is 41732.6.

## 5. Pick some starships

- The method from task 1 can also take the number of items that you need.

## 6. Make a duty roster

- The method that changes the order does so in the list that it is given, and does not return it.
- So make a copy of the list first.

[concept-randomness]: https://exercism.org/tracks/wren/concepts/randomness
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-module-random]: https://wren.io/modules/random/random.html
