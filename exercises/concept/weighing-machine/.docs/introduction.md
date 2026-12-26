# Introduction

## Getters and Setters

Fields are private, so other code can only see what the methods of a class show.
A *getter* lets others read a value, as you know from the [Classes concept][concept-classes].
A *setter* lets them change it.

### Setters

The name of a setter ends with `=`, and it has exactly one parameter, in parentheses:

```wren
class Heater {
  construct new() {
    _degrees = 18
  }

  degrees { _degrees }

  degrees=(value) {
    _degrees = value
  }
}

var heater = Heater.new()
heater.degrees = 21
heater.degrees // => 21
```

`heater.degrees = 21` looks like an assignment to a variable, but it calls the method `degrees=(_)` with the argument 21.

The getter and the setter are separate methods.
If there is no setter, the value can be read but not changed from outside:

```wren
class Room {
  construct new(name) {
    _name = name
  }

  name { _name }
}

Room.new("kitchen").name = "hall" // Error: Room does not implement 'name=(_)'.
```

### Checking a value

Since a setter is a method, it can check the value before it is stored:

```wren
class SafeHeater {
  construct new() {
    _degrees = 18
  }

  degrees { _degrees }

  degrees=(value) {
    if (value > 30) Fiber.abort("too hot")
    _degrees = value
  }

  warmer() {
    degrees = degrees + 1
  }
}

var safe = SafeHeater.new()
safe.degrees = 25
safe.degrees // => 25
safe.warmer()
safe.degrees // => 26
safe.degrees = 90 // Error: too hot
```

Methods of the class can use the setter too, as `warmer` does.
There is no variable called `degrees` in that method, so `degrees = degrees + 1` calls the setter, and the new value is checked as well.

### Getters that calculate

A getter does not need a field of its own.
It can work out its value from other fields, and is always up to date:

```wren
class Rectangle {
  construct new(width, height) {
    _width = width
    _height = height
  }

  width=(value) {
    _width = value
  }

  area { _width * _height }
}

var rectangle = Rectangle.new(2, 5)
rectangle.width = 4
rectangle.area // => 20
```

### Subscripts

Lists and maps use square brackets to get and set their items.
Your own classes can do so too, with a *subscript getter* and a *subscript setter*:

```wren
class Phonebook {
  construct new() {
    _numbers = {}
  }

  [name] { _numbers[name] || "unknown" }

  [name]=(number) {
    _numbers[name] = number
  }
}

var book = Phonebook.new()
book["Ana"] = "555-0101"
book["Ana"] // => 555-0101
book["Ben"] // => unknown
```

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
