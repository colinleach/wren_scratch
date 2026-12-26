# About

A [class][ref-guide-classes] describes a kind of *object*, with its data and the methods that work with it.
An object that is made from a class is an *instance* of it.

## Constructors

`construct` defines a [*constructor*][ref-guide-constructors], which makes a new instance and sets it up:

```wren
class Kettle {
  construct new(volume) {
    _volume = volume
    _uses = 0
  }

  volume { _volume }
  uses { _uses }
}

var small = Kettle.new(0.5)
var large = Kettle.new(2)
small.volume // => 0.5
large.volume // => 2
```

It is called on the class, like a static method.
`new` is not a keyword, but the usual name for a constructor.
A class can have others, with names that say what they make:

```wren
class Cup {
  construct new(size) {
    _size = size
  }

  construct espresso() {
    _size = 30
  }

  size { _size }
}

Cup.espresso().size // => 30
```

A constructor always gives the new object, and cannot return anything else.

There is no constructor unless you write one.
Even a class that needs no setting up must have `construct new() {}`:

```wren
class Empty {}
Empty.new() // Error: Empty metaclass does not implement 'new()'.
```

## Fields

A name that starts with an underscore is a [*field*][ref-guide-fields], a variable that belongs to one object.
Fields are not declared: a field exists because some method of the class mentions it.

A field that has not been given a value is `null`.
This makes a spelling mistake hard to notice:

```wren
class Lid {
  construct new(width) {
    _width = width
  }

  width { _widht }
}

Lid.new(10).width // => null
```

Setting every field in the constructor shows a reader which ones there are.

### Fields are private

A field can only be used in the methods of its own class.
There is no way around this, and `object._field` is not even valid Wren.
Everyone else needs a getter:

```wren
small.color // Error: Kettle does not implement 'color'.
```

Even a method of the same class cannot reach the fields of another object, only those of its own, so it needs the getters too:

```wren
class Box {
  construct new(side) {
    _side = side
  }

  side { _side }
  isLargerThan(other) { _side > other.side }
}

Box.new(3).isLargerThan(Box.new(2)) // => true
```

Methods that write to a field from outside, as in `box.side = 4`, are the subject of the [Getters and Setters concept][concept-getters-setters].

## Methods and getters

Methods and getters without `static` belong to the instances, and are called on one of them:

```wren
class Lamp {
  construct new(power) {
    _power = power
    _hours = 0
  }

  hours { _hours }
  energy { _power * hours }

  burn(time) {
    _hours = _hours + time
  }
}

var lamp = Lamp.new(60)
lamp.burn(2)
lamp.burn(3)
lamp.energy // => 300
```

A getter can return a field, or work something out, as `energy` does, and the caller sees no difference.

Static methods belong to the class, and have no fields:

```wren
class Fan {
  construct new() {
    _speed = 0
  }

  static describe() { _speed } // Error: Cannot use an instance field in a static method.
}
```

Nor can they be called on an instance, or the other way round.

## This

Inside a method, [`this`][ref-guide-this] is the object that the method was called on.
It is rarely needed, because a lowercase name that is not a parameter or a variable of the method itself is looked up on `this` anyway: `hours` in `energy` is short for `this.hours`.
So a method cannot use a variable at the top level of the file, unless the name of the variable starts with a capital letter.
The [Modules concept][concept-modules] shows how to use a class or a variable from another file.

It is needed to pass the object itself on, or to return it.
A method that returns `this` can be followed by another call:

```wren
class Counter {
  construct new() {
    _count = 0
  }

  count { _count }

  add(number) {
    _count = _count + number
    return this
  }
}

Counter.new().add(2).add(3).count // => 5
```

## Objects are shared

Assigning an object to another variable, or passing it to a method, does not copy it.
Both names stand for the same object:

```wren
var first = Counter.new()
var second = first
second.add(1)
first.count // => 1
```

For the same reason, `==` tells whether two values are the same object, not whether their fields are equal:

```wren
first == second // => true
Counter.new() == Counter.new() // => false
```

The [Operator Overloading concept][concept-operator-overloading] shows how to change this.

## Showing an object

By default, an object is shown only with the name of its class:

```wren
Counter.new() // => instance of Counter
```

A class can define its own getter `toString`, which `System.print` and interpolation use:

```wren
class Player {
  construct new(name) {
    _name = name
  }

  toString { "Player %(_name)" }
}

Player.new("Ada") // => Player Ada
```

[concept-getters-setters]: https://exercism.org/tracks/wren/concepts/getters-setters
[concept-modules]: https://exercism.org/tracks/wren/concepts/modules
[concept-operator-overloading]: https://exercism.org/tracks/wren/concepts/operator-overloading
[ref-guide-classes]: https://wren.io/classes.html
[ref-guide-constructors]: https://wren.io/classes.html#constructors
[ref-guide-fields]: https://wren.io/classes.html#fields
[ref-guide-this]: https://wren.io/classes.html#this
