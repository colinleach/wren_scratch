# Hints

## General

- The [Functions concept][concept-functions] shows how to make functions, and how to call them.
- A function is called with `.call(...)`, whatever the name of the variable that holds it.
- The Wren guide has a page about [functions][ref-guide-functions].

## 1. Write down the function for the safes

- The body of the getter makes the function, but does not call it.
- [`Fn.new`][ref-core-fn] makes a function from a block.
- The parameter goes between vertical bars at the start of the block.

## 2. Generate the combination of a safe

- Call the function that you were given, not the one from task 1.
- Keep each number in a variable, since the next call needs it.

## 3. Decode a message

- This is a loop over the characters of a string, as in the [Loops concept][concept-loops].
- The function may return more than one character, or none.

## 4. Find the right file

- The function returns a boolean, which can be the condition of an `if`.
- You know that there is no such file only after the loop.

## 5. Get out again

- A function without parameters is still called with parentheses: `call()`.
- Think about which range is empty if `times` is 0.

[concept-functions]: https://exercism.org/tracks/wren/concepts/functions
[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[ref-core-fn]: https://wren.io/modules/core/fn.html
[ref-guide-functions]: https://wren.io/functions.html
