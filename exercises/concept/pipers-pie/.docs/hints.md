# Hints

## General

- The [Recursion concept][concept-recursion] shows how a method calls itself.
- For each task, first find the argument for which the answer is known.
- If the tests never finish, some argument does not lead to your base case.

## 1. Factorial

- The base case is given in the instructions.
- 4! is 4 * 3 * 2 * 1.
  Which part of that is another factorial?

## 2. Double factorial

- This time, each call skips one number.
- An odd number never reaches 0 in this way, so think about which base case works for odd and even numbers.

## 3. Come close to pi

- If you know the result for all the terms but the last one, what is left to add?
- Your methods from tasks 1 and 2 give the two parts of a term.
- The *whole* sum is doubled, so every term counts twice.

[concept-recursion]: https://exercism.org/tracks/wren/concepts/recursion
