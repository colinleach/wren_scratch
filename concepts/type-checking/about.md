# About

Variables and parameters in Wren have no fixed type, so a method can be given anything.
Every value has a class, though, and a program can ask for it.

## The operator `is`

`is` tells whether a value is an instance of a class:

```wren
42 is Num // => true
"42" is Num // => false
[1, 2] is List // => true
```

| Class    | Values                         |
| -------- | ------------------------------ |
| `Num`    | all numbers                    |
| `String` | strings                        |
| `Bool`   | `true` and `false`             |
| `Null`   | `null`                         |
| `List`   | lists                          |
| `Map`    | maps                           |
| `Range`  | ranges                         |
| `Fn`     | functions                      |
| `Class`  | the classes themselves         |

An instance of a [subclass][concept-inheritance] counts too, so everything is an `Object`.
Strings, lists, maps and ranges, and the results of `map` and `where`, which the [Sequences concept][concept-sequences] covers, are all instances of `Sequence`:

```wren
class Vehicle {
  construct new() {}
}

class Bus is Vehicle {
  construct new() {
    super()
  }
}

Bus.new() is Vehicle // => true
Vehicle.new() is Bus // => false
Bus.new() is Object // => true
(1..3) is Sequence // => true
```

`!` comes before `is`, so the opposite needs parentheses:

```wren
!("42" is Num) // => true
```

The right side must be a class:

```wren
42 is "Num" // Error: Right operand must be a class.
```

## Checking before asking

`&&` stops at the first `false`, so a check of the type can protect what comes after it:

```wren
class Check {
  static isLongText(value) { value is String && value.count > 10 }
}

Check.isLongText("Hello, world!") // => true
Check.isLongText(42) // => false
```

## Special numbers

Some values are a `Num`, but not a useful one:

| Getter       | Whether the number is              |
| ------------ | ---------------------------------- |
| `isInteger`  | a whole number                     |
| `isNan`      | "not a number", such as `0 / 0`    |
| `isInfinity` | infinite, such as `1 / 0`          |

```wren
3.5.isInteger // => false
(0 / 0).isNan // => true
(1 / 0).isInfinity // => true
```

`isNan` is needed because `nan` is not even equal to itself:

```wren
0 / 0 == 0 / 0 // => false
```

## From text to number

[`Num.fromString`][ref-core-fromstring] turns text into a number, and gives `null` if it cannot.
It accepts everything that Wren itself reads as a number, and spaces around it:

```wren
Num.fromString("3.5") // => 3.5
Num.fromString(" -12 ") // => -12
Num.fromString("1e3") // => 1000
Num.fromString("12 cats") // => null
Num.fromString("") // => null
```

A number that is too large for a `Num` is an error, not `null`:

```wren
Num.fromString("1e400") // Error: Number literal is too large.
```

Its argument must be a string, so check that first if you are not sure.

## The exact class

The getter [`type`][ref-core-type] gives the class of a value.
A class is a value too, so it can be kept in a variable, compared with `==`, or be the key of a map:

```wren
var names = {Num: "a number", String: "a text"}
names[7.type] // => a number
names["seven".type] // => a text
7.type == Num // => true
```

Classes have a few getters of their own:

```wren
var bus = Bus.new()
bus.type // => Bus
bus.type.name // => Bus
bus.type.supertype // => Vehicle
```

Unlike `is`, a comparison with `type` looks only at the class itself, not at its superclasses:

```wren
bus is Vehicle // => true
bus.type == Vehicle // => false
```

So `is` is the better choice in most cases, since a subclass should be welcome wherever its superclass is.

## Is the check needed at all?

In Wren, it matters more what an object can *do* than what it *is*.
If two classes both have a method `drive()`, code can call it on either of them, whether they have a common superclass or not.
This is known as [*duck typing*][wiki-duck].

A long series of `if` with `is` often means that each class should have a method of its own instead, so that the right one is chosen automatically.

There is no way to ask an object whether it has a certain method.
If it does not, the call is an error, which can be [caught][concept-errors].

Good places for a check of the type are:

- methods that accept several types on purpose, such as a number or a list of numbers;
- data from outside, whose shape is not known;
- the operator `==` of your own classes, which can be given anything.

[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[concept-inheritance]: https://exercism.org/tracks/wren/concepts/inheritance
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-core-fromstring]: https://wren.io/modules/core/num.html#num.fromstring(value)
[ref-core-type]: https://wren.io/modules/core/object.html#type
[wiki-duck]: https://en.wikipedia.org/wiki/Duck_typing
