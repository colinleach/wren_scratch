# About

Fields are private, so other code can only see what the methods of a class show.
A [*getter*][ref-guide-getters] lets others read a value, and a [*setter*][ref-guide-setters] lets them change it.
The user of an object cannot tell whether there is a field behind them.

## Setters

The name of a setter ends with `=`, and it has exactly one parameter, in parentheses:

```wren
class Heater {
  construct new() {
    _degrees = 18
  }

  degrees { _degrees }

  degrees=(value) {
    if (value > 30) Fiber.abort("too hot")
    _degrees = value
  }
}

var heater = Heater.new()
heater.degrees = 21
heater.degrees // => 21
```

```wren
heater.degrees = 90 // Error: too hot
```

`heater.degrees = 21` looks like an assignment to a variable, but it calls the method `degrees=(_)` with the argument 21.

The getter and the setter are separate methods, and each can exist without the other:

- without a setter, the value can be read but not changed from outside;
- without a getter, it can be changed but not read, which is rarely useful.

```wren
class Room {
  construct new(name) {
    _name = name
  }

  name { _name }
}

Room.new("kitchen").name = "hall" // Error: Room does not implement 'name=(_)'.
```

## Changing a value based on the old one

An assignment can use the getter on its right side, and then call the setter:

```wren
heater.degrees = heater.degrees + 2
heater.degrees // => 23
```

## Setters inside the class

Methods of the class can use the setter too, so that the value is checked in only one place.
Write `this` in front of the name, to show that it is not a variable:

```wren
class Lift {
  construct new(floor) {
    this.floor = floor
  }

  floor { _floor }

  floor=(value) {
    if (value < 0 || value > 9) Fiber.abort("there is no floor %(value)")
    _floor = value
  }

  up() {
    floor = floor + 1
  }
}

var lift = Lift.new(8)
lift.up()
lift.floor // => 9
lift.up() // Error: there is no floor 10
```

In `up`, Wren finds no variable called `floor`, so it calls the setter, even without `this`.
In the constructor, `this` cannot be left out, since the parameter has the same name.

Within the setter itself, assign to the field.
An assignment to `this.floor` there would call the same setter again, without end.

## Getters that calculate

A getter does not need a field of its own.
It can work out its value from other fields, and is always up to date:

```wren
class Temperature {
  construct new(celsius) {
    _celsius = celsius
  }

  celsius { _celsius }
  fahrenheit { _celsius * 1.8 + 32 }

  fahrenheit=(value) {
    _celsius = (value - 32) / 1.8
  }
}

var temperature = Temperature.new(100)
temperature.fahrenheit // => 212
temperature.fahrenheit = 50
temperature.celsius // => 10
```

There is only one field, so the two values can never disagree.

A getter should be quick, and should not change anything.
Otherwise, a method with parentheses tells the reader more.

## Subscripts

Lists and maps use square brackets to get and set their items.
Your own classes can do so too, with a *subscript getter* and a [*subscript setter*][ref-guide-operators]:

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

There can be more than one parameter in the brackets, which suits anything with rows and columns:

```wren
class Board {
  construct new(width, height) {
    _width = width
    _cells = List.filled(width * height, ".")
  }

  [x, y] { _cells[y * _width + x] }

  [x, y]=(value) {
    _cells[y * _width + x] = value
  }
}

var board = Board.new(3, 3)
board[1, 2] = "X"
board[1, 2] // => X
board[2, 1] // => .
```

## When to leave them out

A getter and a setter for every field, which do nothing but pass the value on, make the fields public in a roundabout way.
Add a setter only if others really have to change the value.

[ref-guide-getters]: https://wren.io/classes.html#getters
[ref-guide-operators]: https://wren.io/classes.html#operators
[ref-guide-setters]: https://wren.io/classes.html#setters
