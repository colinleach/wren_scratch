# Introduction

## Classes

So far, classes have been a place to keep static methods.
Their main use is to describe *objects*, also called *instances*, which have data of their own.

### Constructors and fields

`construct` defines a *constructor*, a method that makes a new object:

```wren
class Kettle {
  construct new(volume) {
    _volume = volume
    _uses = 0
  }

  volume { _volume }
  uses { _uses }
}
```

A name that starts with an underscore, such as `_volume`, is a *field*: a variable that belongs to one object, and lasts as long as the object does.
There is no need to declare it first.

A constructor is called on the class, by its name:

```wren
var small = Kettle.new(0.5)
var large = Kettle.new(2)
small.volume // => 0.5
large.volume // => 2
```

There is no keyword `new`.
It is only the name of the constructor, and the usual choice.

### Methods and getters

Methods and getters without `static` belong to the objects, and are called on one of them.
They can use the fields of that object:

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
lamp.hours // => 5
lamp.energy // => 300
```

`burn` changes a field, and has nothing to give back.
A method like this can stop early with `return` alone, without a value.

Here is what happens in `energy`: `_power` is the field, and `hours` is a call to the getter of the same object.

### Fields are private

A field can only be used inside its class.
Everyone else needs a getter:

```wren
lamp.power // Error: Lamp does not implement 'power'.
```

The same goes for an object that is passed to a method of another class: use its getters and methods.

### More than one constructor

A constructor can have any name, so a class can have several:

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

Cup.new(250).size // => 250
Cup.espresso().size // => 30
```

A constructor always gives the new object, so it needs no `return`.
