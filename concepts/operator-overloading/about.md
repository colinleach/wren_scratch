# About

[Operators][ref-guide-operators] such as `+` and `<` are methods in Wren.
`a + b` calls the method `+(_)` of `a`, with `b` as the argument.
So a class can define what an operator does with its objects:

```wren
class Distance {
  construct new(meters) {
    _meters = meters
  }

  meters { _meters }
  toString { "%(_meters) m" }

  +(other) { Distance.new(_meters + other.meters) }
  -(other) { Distance.new(_meters - other.meters) }
  - { Distance.new(-_meters) }
  *(factor) { Distance.new(_meters * factor) }
  <(other) { _meters < other.meters }
}

var short = Distance.new(100)
var long = Distance.new(250)
short + long // => 350 m
short - long // => -150 m
-short // => -100 m
short * 3 // => 300 m
short < long // => true
```

An operator such as `+` should give a new object, and leave the two old ones as they are.
Nobody expects `a + b` to change `a`.

## Which operators there are

| Kind                    | Operators                                          |
| ----------------------- | -------------------------------------------------- |
| calculation             | `+`, `-`, `*`, `/`, `%`                            |
| comparison              | `<`, `>`, `<=`, `>=`, `==`, `!=`                   |
| bits                    | `&`, `\|`, `^`, `<<`, `>>`                         |
| ranges                  | `..`, `...`                                        |
| with one operand        | `-`, `!`, `~`                                      |
| type                    | `is`                                               |

Those with one operand have no parameter and no parentheses, like a getter.
`-` can be both, and the two are different methods.

Square brackets can be defined too, as the [Getters and Setters concept][concept-getters-setters] shows.
`=`, `&&`, `||` and `?:` are not methods, and cannot be changed.

The order of operations stays the same, whatever the operators mean.

## Each one by itself

`<` alone does not give the class a `>`, or a `<=`:

```wren
short > long // Error: Distance does not implement '>(_)'.
```

With `<`, though, a list of the objects can be sorted without a function:

```wren
[long, short].sort() // => [100 m, 250 m]
```

## Only the left side counts

The method belongs to the object on the left.
`short * 3` works, but `3 * short` asks the number, which knows nothing about distances:

```wren
3 * short // Error: Right operand must be a number.
```

There is no way to add to the class `Num`, so keep your own objects on the left.

## Different types on the right

A class can have only one method `*(_)`, so if different types make sense, the method has to [check][concept-type-checking] what it was given:

```wren
class Length {
  construct new(meters) {
    _meters = meters
  }

  meters { _meters }

  /(other) {
    if (other is Length) return _meters / other.meters
    if (other is Num) return Length.new(_meters / other)
    Fiber.abort("cannot divide a length by this")
  }
}

(Length.new(6) / 2).meters // => 3
Length.new(6) / Length.new(2) // => 3
Length.new(6) / "2" // Error: cannot divide a length by this
```

## Equality

Every object inherits `==` and `!=`, which tell whether two objects are the very same one.
A class can define them to compare the fields instead.
The argument can be anything, so check its type first:

```wren
class Tile {
  construct new(letter) {
    _letter = letter
  }

  letter { _letter }

  ==(other) { other is Tile && _letter == other.letter }
  !=(other) { !(this == other) }
}

Tile.new("W") == Tile.new("W") // => true
Tile.new("W") != Tile.new("X") // => true
Tile.new("W") == "W" // => false
```

Always define both.
With only `==`, `!=` would still use the old rule:

```wren
class Careless {
  construct new() {}
  ==(other) { other is Careless }
}

Careless.new() == Careless.new() // => true
Careless.new() != Careless.new() // => true
```

`contains` of a list uses `==`, so it finds an equal object.
`indexOf` does not, and finds only the very same object.
`Object.same(a, b)` still tells whether two values are the very same object, whatever `==` does.

Even with `==`, your objects cannot be the keys of a map.

## When to define an operator

Define one if everyone can guess what it means, as for amounts, distances or vectors.
For anything else, a method with a good name is easier to understand.
What would `+` do with two customers?

[concept-getters-setters]: https://exercism.org/tracks/wren/concepts/getters-setters
[concept-type-checking]: https://exercism.org/tracks/wren/concepts/type-checking
[ref-guide-operators]: https://wren.io/classes.html#operators
