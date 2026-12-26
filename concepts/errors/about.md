# About

When something goes wrong while a program runs, Wren stops it with a [*runtime error*][ref-guide-errors], and shows the message and the place:

```wren
"Room " + 12 // Error: Right operand must be a string.
```

Other languages speak of exceptions, which are thrown or raised, and caught.
Wren has no `throw`, `try` block or `catch`.
Its errors work with *fibers* instead.

## Raising an error

[`Fiber.abort`][ref-core-abort] stops the program with a message of your own.
Use it when a method cannot do its job, for example because of a bad argument:

```wren
class Oven {
  static heat(degrees) {
    if (degrees > 300) Fiber.abort("%(degrees) degrees is too hot")
    return "Heating to %(degrees) degrees"
  }
}

Oven.heat(200) // => Heating to 200 degrees
```

```wren
Oven.heat(500) // Error: 500 degrees is too hot
```

Nothing after `Fiber.abort` is run, neither in this method nor in the one that called it.

There are no kinds of errors, as there are classes of exceptions in other languages.
The error is just the value that `abort` was given.
It could be something else than a string, but a program that stops then shows no useful message, and the test runner of this track cannot deal with it, so always use a string.

`Fiber.abort(null)` is a special case: it does not count as an error at all, and the code after it is run as usual.

## Catching an error

To go on after an error, run the risky code in a fiber of its own.
A [fiber][ref-core-fiber] is a piece of code that runs separately, and an error stops only the fiber in which it happens.

`Fiber.new` takes a block, or any other function, and `try()` runs it:

```wren
var fiber = Fiber.new { Oven.heat(500) }
fiber.try() // => 500 degrees is too hot
fiber.error // => 500 degrees is too hot
```

If all went well, `try()` gives the value of the block, and `error` is `null`:

```wren
var second = Fiber.new { Oven.heat(200) }
second.try() // => Heating to 200 degrees
second.error // => null
```

So a message and a normal result can look alike.
To tell them apart, look at `error` after calling `try()`:

```wren
class Safely {
  static run(function, fallback) {
    var fiber = Fiber.new(function)
    var result = fiber.try()
    return fiber.error == null ? result : fallback
  }
}

Safely.run(Fn.new { [1, 2][0] }, "nothing") // => 1
Safely.run(Fn.new { [1, 2][5] }, "nothing") // => nothing
```

A few things to remember:

- `Fiber.new` alone does not run anything, and `error` is `null` until `try()` has been called.
- A fiber can be used only once: for another attempt, make a new one.
- With `call()` in place of `try()`, an error in the fiber stops the program as well.
- A block on more than one line needs `return` to give a value.
- `return` in the block leaves only the block, not the method around it.

## Errors that cannot be caught

Mistakes that Wren finds before the program starts are *compile errors*.
An example is a missing brace.
Since nothing has run yet, no fiber can catch them.

A misspelled name of a variable is a compile error too, if it is at the top level of the file or starts with a capital letter.
In a method, a lowercase name that Wren does not know is a call on `this`, so it fails only when it is run, and `try()` does catch that error.

## Passing an error on

`try()` catches every error, also those that you did not expect, such as a misspelled name of a method.
If you can only deal with some of them, abort again with the message of the others, so that they are not lost.
The new message can also say more than the old one.
This example keeps the message as it is:

```wren
class Backup {
  static heat(degrees) {
    var fiber = Fiber.new { Oven.heat(degrees) }
    var result = fiber.try()
    if (fiber.error == null) return result
    if (degrees < 400) return Oven.heat(300)
    Fiber.abort(fiber.error)
  }
}

Backup.heat(350) // => Heating to 300 degrees
Backup.heat(900) // Error: 900 degrees is too hot
```

Since the error is a string, `==` and `startsWith` can tell which one it is.

## Cleaning up

There is no `finally`.
Code that must run in any case comes after `try()`, and before the check for an error:

```wren
var log = []
var risky = Fiber.new { Oven.heat(1000) }
risky.try()
log.add("oven is off")
if (risky.error != null) log.add("there was a problem")
log // => [oven is off, there was a problem]
```

## Error or null?

Return `null` when a missing result is nothing special, as for a search that finds nothing.
Abort when the caller has made a mistake, or when it makes no sense to go on.
`null` can be overlooked, and leads to a confusing error much later.

Fibers can do much more than catch errors, as the [Fibers concept][concept-fibers] shows.

[concept-fibers]: https://exercism.org/tracks/wren/concepts/fibers
[ref-core-abort]: https://wren.io/modules/core/fiber.html#fiber.abort(message)
[ref-core-fiber]: https://wren.io/modules/core/fiber.html
[ref-guide-errors]: https://wren.io/error-handling.html#runtime-errors
