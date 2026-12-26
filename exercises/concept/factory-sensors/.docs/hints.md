# Hints

## General

- The [Errors concept][concept-errors] shows how to raise an error, and how to catch one.
- The Wren guide has a page about [error handling][ref-guide-errors].

## 1. Check the humidity

- [`Fiber.abort`][ref-core-abort] takes the message.
- A percent sign in a string needs a backslash, as the [Strings concept][concept-strings] explains.

## 2. Check the temperature

- `null` cannot be compared with `>`, so the order of the checks matters.

## 3. Report the result of a check

- Run the function in a [fiber][ref-core-fiber] of its own.
- `try()` gives the message or the result, but does not say which of them it is.
- The fiber knows whether there was an error, after `try()` has been called.

## 4. Monitor the machine

- Your method from task 3 takes a function, so wrap each check in one.
- The function should call the check only when it is itself called.

## 5. Decide what to do

- Catch the error as in task 3.
- The error is a string, which can be compared with `==`, or put into a longer string.
- Do not forget the errors that you do not know about.

[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-core-abort]: https://wren.io/modules/core/fiber.html#fiber.abort(message)
[ref-core-fiber]: https://wren.io/modules/core/fiber.html
[ref-guide-errors]: https://wren.io/error-handling.html
