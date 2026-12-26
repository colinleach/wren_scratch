# Introduction

## Overloading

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

Wren counts the arguments of a call, and picks the method with that number of parameters.

### Signatures

The name of a method together with its number of parameters is its *signature*.
In messages, Wren writes `_` for each parameter, so the three methods above are `line(_,_)`, `line(_)` and `line()`.

If no method fits, the message shows the signature that was looked for:

```wren
Printer.line("=", 4, 2) // Error: Printer metaclass does not implement 'line(_,_,_)'.
```

"Printer metaclass" is Wren's way to say that the method was called on the class itself, not on an instance.

### Default values

In some languages, a parameter can have a default value.
Wren does not have that, but overloading does the same job.
Write the full version first, and then a shorter one that calls it with the usual value:

```wren
class Taxi {
  static fare(distance, pricePerKm) { 4 + distance * pricePerKm }
  static fare(distance) { fare(distance, 2) }
}

Taxi.fare(10, 3) // => 34
Taxi.fare(10) // => 24
```

This way, the calculation is written only once.

### Getters

A getter, which has no parentheses, is different from a method with empty parentheses:

```wren
class Clock {
  static hours { 24 }
}

Clock.hours // => 24
Clock.hours() // Error: Clock metaclass does not implement 'hours()'.
```
