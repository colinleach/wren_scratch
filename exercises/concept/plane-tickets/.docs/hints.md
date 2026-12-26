# Hints

## General

- The [Fibers concept][concept-fibers] shows how a fiber hands over one value after another.
- Each method that returns a fiber needs `Fiber.new`, with `Fiber.yield` inside its block.
- If all the tests are gone, and there is only the message `Null does not implement 'error'.`, a `Fiber.yield` is outside such a block.
- The Wren documentation has all the methods of [fibers][ref-core-fiber].

## 1. Generate the seat letters

- One loop goes through the four letters, and another one around it repeats this forever.

## 2. Generate the seats

- A fiber can call another one, so the letters can come from task 1.
- The row changes after every `D`.
- Think about what comes after row 12.

## 3. Collect the values of a fiber

- You only know that the fiber has ended after you have called it.
- `null` can be a normal value, so ask the [fiber][ref-core-fiber] itself whether it is done.

## 4. Assign seats to passengers

- For each passenger, ask for the next seat.
- The [Maps concept][concept-maps] shows how to fill a map.

## 5. Generate the ticket codes

- Join the seat and the ID first, and count how many characters are missing.
- The [Strings concept][concept-strings] shows how to repeat a string.

[concept-fibers]: https://exercism.org/tracks/wren/concepts/fibers
[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-strings]: https://exercism.org/tracks/wren/concepts/strings
[ref-core-fiber]: https://wren.io/modules/core/fiber.html
