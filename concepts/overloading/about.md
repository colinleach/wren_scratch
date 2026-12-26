# About

A class can have several methods with the same name, as long as they have different numbers of parameters.
This is called *overloading*:

```wren
class Printer {
  static line(symbol, width) { symbol * width }
  static line(symbol) { symbol * 10 }
  static line() { "----------" }
}

Printer.line("=", 4) // => ====
Printer.line("*") // => **********
Printer.line() // => ----------
```

## Signatures

What tells methods apart is their [*signature*][ref-guide-signature]: the name together with the number of parameters.
In messages, Wren writes `_` for each parameter.
The names of the parameters are not part of it:

| Definition              | Signature   | Call                  |
| ----------------------- | ----------- | --------------------- |
| `line(symbol, width)`   | `line(_,_)` | `Printer.line("=", 4)` |
| `line(symbol)`          | `line(_)`   | `Printer.line("=")`   |
| `line()`                | `line()`    | `Printer.line()`      |
| `line`                  | `line`      | `Printer.line`        |

If no method fits a call, the message shows the signature that was looked for:

```wren
Printer.line("=", 4, 2) // Error: Printer metaclass does not implement 'line(_,_,_)'.
```

A *metaclass* is the class of a class, which holds its static methods.
So this message is about a static method, and one that begins with only `Printer` would be about an instance, as the [Classes concept][concept-classes] explains.

Two methods with the same signature in one class are an error:

```wren
class Pen {
  static draw(length) { "-" * length }
  static draw(text) { text } // Error: Class Pen already defines a static method 'draw(_)'.
}
```

A static method and an instance method can share a signature, since they are called on different things.

## Getters

A [getter][ref-guide-getters], which has no parentheses, has a different signature from a method with empty parentheses.
Neither can stand in for the other:

```wren
class Clock {
  static hours { 24 }
  static reset() { 0 }
}

Clock.hours // => 24
Clock.reset() // => 0
Clock.hours() // Error: Clock metaclass does not implement 'hours()'.
```

A class could define both, but that would only confuse its users.
The custom is to use a getter for something that belongs to the object, such as `count`, and a method when something is done, such as `clear()`.

## Default values

In languages such as Python and JavaScript, a parameter can have a default value.
Wren does not have that, but overloading does the same job.
A shorter version calls the full one with the usual value:

```wren
class Taxi {
  static fare(distance, pricePerKm, passengers) {
    var price = 4 + distance * pricePerKm
    return price / passengers
  }

  static fare(distance, pricePerKm) { fare(distance, pricePerKm, 1) }
  static fare(distance) { fare(distance, 2) }
}

Taxi.fare(10, 3, 2) // => 17
Taxi.fare(10, 3) // => 34
Taxi.fare(10) // => 24
```

The calculation is written only once, so there is only one place to change.

Arguments are matched by their position.
There is no way to leave out `pricePerKm` and still give `passengers`.

## Types play no part

In languages such as Java and C#, methods can also be told apart by the types of their parameters.
In Wren, parameters have no types, so only their number counts.
To treat different kinds of values differently, check the value inside the method, as the [Type Checking concept][concept-type-checking] shows.

`null` is an argument like any other, so `Taxi.fare(null)` calls `fare(_)`, not `fare()`.

## Constructors

[Constructors][ref-guide-constructors], which the [Classes concept][concept-classes] covers, can be overloaded too:

```wren
class Rectangle {
  construct new(width, height) {
    _width = width
    _height = height
  }

  construct new(side) {
    _width = side
    _height = side
  }

  area { _width * _height }
}

Rectangle.new(2, 3).area // => 6
Rectangle.new(4).area // => 16
```

## Functions are different

[Functions][concept-functions], which are objects and not methods, cannot be overloaded, and they ignore any arguments that they do not need.

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
[concept-functions]: https://exercism.org/tracks/wren/concepts/functions
[concept-type-checking]: https://exercism.org/tracks/wren/concepts/type-checking
[ref-guide-constructors]: https://wren.io/classes.html#constructors
[ref-guide-getters]: https://wren.io/classes.html#getters
[ref-guide-signature]: https://wren.io/method-calls.html#signature
