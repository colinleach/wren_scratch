# Introduction

## Type Checking

Variables and parameters in Wren have no fixed type, so a method can be given anything.
Sometimes it has to find out what it got.

### The operator `is`

`is` tells whether a value is an instance of a class:

```wren
42 is Num // => true
"42" is Num // => false
[1, 2] is List // => true
```

The most common classes are `Num`, `String`, `Bool`, `Null`, `List`, `Map`, `Range` and `Fn`.

An instance of a subclass counts too, so everything is an `Object`:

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
```

`!` comes before `is`, so the opposite needs parentheses:

```wren
!("42" is Num) // => true
```

### Checking before asking

`&&` stops at the first `false`, so a check of the type can protect what comes after it:

```wren
class Check {
  static isLongText(value) { value is String && value.count > 10 }
}

Check.isLongText("Hello, world!") // => true
Check.isLongText(42) // => false
```

Without the check, `42.count` would be an error.

`&&` also stops at `null`, and then its value is `null`, not `false`.
If the result must be a boolean, write `value != null && ...`.

### Special numbers

Dividing by zero gives a value that is a `Num`, but not a useful one.
These getters of a number find out more about it:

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

`Num.fromString` turns text into a number, and gives `null` if it cannot:

```wren
Num.fromString("3.5") // => 3.5
Num.fromString("three") // => null
```

### The exact class

The getter `type` gives the class of a value.
A class is a value too, so it can be compared with `==`, or be the key of a map:

```wren
var names = {Num: "a number", String: "a text"}
names[7.type] // => a number
names["seven".type] // => a text
7.type == Num // => true
```

Unlike `is`, this looks only at the class itself, not at its superclasses:

```wren
Bus.new().type == Vehicle // => false
```
