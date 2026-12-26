# Introduction

## Errors

When something goes wrong, Wren stops the program with an error.
You have seen this happen when a string is added to a number, or when an index is out of bounds.

### Raising an error

Your own code can do the same, with `Fiber.abort` and a message.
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
It is said to *abort*.

The message should be a string, and should say what is wrong.

### Catching an error

To go on after an error, run the risky code in a *fiber* of its own.
A fiber is a piece of code that runs separately, and here you need only this about it: an error stops the fiber, but not the program around it.

`Fiber.new` takes a block, as `Fn.new` does, and `try()` runs it:

```wren
var fiber = Fiber.new { Oven.heat(500) }
var result = fiber.try()
result // => 500 degrees is too hot
fiber.error // => 500 degrees is too hot
```

If there was an error, `try()` gives its message, and so does the getter `error`.

If all went well, `try()` gives the value of the block, and `error` is `null`:

```wren
var second = Fiber.new { Oven.heat(200) }
second.try() // => Heating to 200 degrees
second.error // => null
```

So a message and a normal result can look alike.
To tell them apart, look at `error` after calling `try()`:

```wren
class Kitchen {
  static report(degrees) {
    var fiber = Fiber.new { Oven.heat(degrees) }
    var result = fiber.try()
    if (fiber.error != null) return "Problem: %(result)"
    return result
  }
}

Kitchen.report(200) // => Heating to 200 degrees
Kitchen.report(500) // => Problem: 500 degrees is too hot
```

This also works for the errors that Wren raises itself:

```wren
Fiber.new { [1, 2][5] }.try() // => Subscript out of bounds.
```

### Passing an error on

`try()` catches every error, also those that you did not expect.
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
