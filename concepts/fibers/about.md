# About

A [*fiber*][ref-guide-fibers] is a piece of code that can pause, and go on later from the same place.
Other languages have similar things, called *coroutines* or *generators*.

## Pausing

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

`yield` is a static method, and always pauses the fiber that is running.
So a method that is called from the block can use it too, however deep the calls go.

## Making values one by one

With a loop, a fiber can make a whole series of values, each one only when it is asked for:

```wren
class Numbers {
  static powers(base) {
    return Fiber.new {
      var power = 1
      while (true) {
        Fiber.yield(power)
        power = power * base
      }
    }
  }
}

var powers = Numbers.powers(3)
powers.call() // => 1
powers.call() // => 3
powers.call() // => 9
```

The loop has no end, but the fiber only runs as far as the next `yield`.

A method that contains `Fiber.new` returns the fiber at once.
A common mistake is to write `Fiber.yield` straight into the method, without a fiber of its own.
That pauses the whole program, which then just ends.
In the tests of an exercise, all the results are lost, and there is only the message `Null does not implement 'error'.`

## The end of a fiber

When the block comes to its end, the fiber is finished, and the last `call()` gives the value of the block:

```wren
var two = Fiber.new {
  for (n in 1..2) Fiber.yield(n)
}

two.call() // => 1
two.call() // => 2
two.isDone // => false
two.call() // => null
two.isDone // => true
two.call() // Error: Cannot call a finished fiber.
```

After the second number, the fiber is still paused in the loop, so `isDone` is `false` until the next call.
To go through all the values, call the fiber first, and then check whether it is finished:

```wren
class Collect {
  static all(fiber) {
    var values = []
    while (true) {
      var value = fiber.call()
      if (fiber.isDone) return values
      values.add(value)
    }
  }
}

var abc = Fiber.new {
  for (letter in "abc") Fiber.yield(letter)
}
Collect.all(abc) // => [a, b, c]
```

A fiber can be used only once.
A `for` loop does not work with it either, since a fiber is not a [sequence][concept-custom-sequences].

## Passing values in

Values can go the other way as well.
The argument of the first `call` becomes the parameter of the block, and the argument of each later one becomes the result of the `yield` where the fiber is waiting:

```wren
var total = Fiber.new {|first|
  var sum = first
  while (true) sum = sum + Fiber.yield(sum)
}

total.call(5) // => 5
total.call(2) // => 7
total.call(10) // => 17
```

## Errors in a fiber

With `call()`, an error in the fiber stops the caller too.
With [`try()`][concept-errors], it does not, and the fiber can pause and go on in the same way:

```wren
var shaky = Fiber.new {
  Fiber.yield(1)
  Fiber.abort("out of numbers")
}

shaky.try() // => 1
shaky.try() // => out of numbers
shaky.error // => out of numbers
```

## Taking turns

Fibers never run at the same time.
Only one of them is running, and it goes on until it pauses or ends, so nothing can change behind its back.
This is called *cooperative* multitasking:

```wren
var tick = Fiber.new {
  while (true) {
    System.print("tick")
    Fiber.yield()
  }
}
var tock = Fiber.new {
  while (true) {
    System.print("tock")
    Fiber.yield()
  }
}

for (i in 1..2) {
  tick.call()
  tock.call()
}
// => tick
// => tock
// => tick
// => tock
```

Fibers need very little memory, so a program can have thousands of them.

## Going elsewhere

A `call` always comes back to the caller, like the call of a method.
There is also [`transfer()`][ref-core-transfer], which switches to another fiber without coming back.
It is meant for programs that decide for themselves which fiber runs next, and is rarely needed.

## When to use a fiber

Use a fiber when values are made step by step, and it would be hard to keep track of where you are, for example in loops inside loops.
If the values should work with `for`, `map` and the others, write a class that extends `Sequence`, as the [Custom Sequences concept][concept-custom-sequences] shows.
If you need all the values anyway, a list is simpler.

[concept-custom-sequences]: https://exercism.org/tracks/wren/concepts/custom-sequences
[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[ref-core-transfer]: https://wren.io/modules/core/fiber.html#transfer()
[ref-guide-fibers]: https://wren.io/concurrency.html
