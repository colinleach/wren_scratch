# Introduction

## Operator Overloading

Operators such as `+` and `<` are methods in Wren.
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
  *(factor) { Distance.new(_meters * factor) }
  <(other) { _meters < other.meters }
}

var short = Distance.new(100)
var long = Distance.new(250)
short + long // => 350 m
short * 3 // => 300 m
short < long // => true
```

An operator such as `+` should give a new object, and leave the two old ones as they are.

Each operator has to be defined by itself.
`<` alone does not give the class a `>`:

```wren
short > long // Error: Distance does not implement '>(_)'.
```

### Only the left side counts

The method belongs to the object on the left.
`short * 3` works, but `3 * short` asks the number, which knows nothing about distances:

```wren
3 * short // Error: Right operand must be a number.
```

### One operand

`-` can also stand in front of a single value.
This is another method, without a parameter and without parentheses, like a getter:

```wren
class Step {
  construct new(size) {
    _size = size
  }

  size { _size }
  - { Step.new(-_size) }
}

(-Step.new(2)).size // => -2
```

### Equality

Every object inherits `==` and `!=`, which tell whether two objects are the very same one.
A class can define them to compare the fields instead.
The argument can be anything, so check its type first.
In the example, `this` is the object that the method was called on, which is the one on the left:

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
With only `==`, `!=` would still use the old rule, and the two could both be `true`.
