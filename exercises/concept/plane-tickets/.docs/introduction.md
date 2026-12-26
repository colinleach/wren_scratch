# Introduction

## Fibers

In the [Errors concept][concept-errors], a fiber was a way to run code that may fail.
But fibers can do more: a fiber can *pause*, and go on later from the same place.

### Pausing

`Fiber.yield(value)` pauses the fiber, and hands the value over to the code that called it.
The next `call()` goes on after the `yield`:

```wren
var fiber = Fiber.new {
  Fiber.yield("ready")
  Fiber.yield("steady")
  return "go"
}

fiber.call() // => ready
fiber.call() // => steady
fiber.call() // => go
```

`Fiber.new` alone does not run anything: the block starts with the first `call()`.
The variables of the block keep their values while it is paused.

`call()` runs a fiber in the same way as `try()`, but does not catch errors.

### Making values one by one

With a loop, a fiber can make a whole series of values, each one only when it is asked for:

```wren
class Numbers {
  static squares(count) {
    return Fiber.new {
      var n = 1
      while (n <= count) {
        Fiber.yield(n * n)
        n = n + 1
      }
    }
  }
}

var squares = Numbers.squares(3)
squares.call() // => 1
squares.call() // => 4
squares.call() // => 9
```

A fiber that is used like this is often called a *generator*.

It may even contain `while (true)`, since it only runs as far as the next `yield`.

`Fiber.yield` must be inside the block of `Fiber.new`.
Outside one, it pauses the program itself, and the tests give no results, but only the message `Null does not implement 'error'.`

### The end of a fiber

When the block comes to its end, the fiber is finished.
The last `call()` gives the value of the block, which is `null` here:

```wren
squares.isDone // => false
squares.call() // => null
squares.isDone // => true
squares.call() // Error: Cannot call a finished fiber.
```

After the third number, the fiber is still paused in the loop.
It does not know yet that nothing more will follow, so `isDone` is `false` until the next call.

To go through all the values, call the fiber first, and then check whether it is finished:

```wren
var numbers = Numbers.squares(3)
var sum = 0
while (true) {
  var number = numbers.call()
  if (numbers.isDone) break
  sum = sum + number
}
sum // => 14
```

A fiber can be used only once.
To get the values again, make a new one.

[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
