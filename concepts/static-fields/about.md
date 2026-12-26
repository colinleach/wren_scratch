# About

A field, such as `_name`, belongs to one object.
A [*static field*][ref-guide-static], with **two** underscores, belongs to the class as a whole, and all its objects share it:

```wren
class Ticket {
  static start() {
    __sold = 0
  }

  static sold { __sold }

  construct new(name) {
    _name = name
    __sold = __sold + 1
    _number = __sold
  }

  text { "%(_name) has ticket %(_number) of %(__sold)" }
}

Ticket.start()
var ana = Ticket.new("Ana")
ana.text // => Ana has ticket 1 of 1
var ben = Ticket.new("Ben")
ana.text // => Ana has ticket 1 of 2
Ticket.sold // => 2
```

`_number` is a copy of the count at the time when the ticket was made, and does not change later.
`__sold` always shows the newest value.

## Who can use it

| Used in         | `_field` | `__field` |
| --------------- | -------- | --------- |
| normal methods  | yes      | yes       |
| constructors    | yes      | yes       |
| static methods  | no       | yes       |

A static method that uses a normal field is an error, even before the program runs:

```wren
class Broken {
  construct new() {
    _size = 1
  }

  static size { _size } // Error: Cannot use an instance field in a static method.
}
```

As with normal fields, others can only reach a static field through the methods of the class.
A subclass cannot use it either: the same name there is another field.

## Calling static methods

A static method is called on the class, also from inside the class's own objects.
In a normal method, a name without a class in front is looked up on the object:

```wren
class Visit {
  static total { __total || 0 }

  construct new() {
    __total = Visit.total + 1
  }
}

Visit.total // => 0
Visit.new()
Visit.total // => 1
```

## The first value

A static field is `null` until it gets a value, and a class has no constructor for itself.
There are three ways to deal with this:

- `||` puts something else in place of `null`, as in `Visit.total` above;
- a static method sets the first values, such as `Ticket.start()`;
- the line after the class calls that method, so that nobody can forget it.

## It lasts as long as the program

A static field keeps its value until the program ends, and every part of the program sees the same one.
This makes it easy to use, and also easy to misuse:

- One test may see what another one has left behind, so tests often need a static method that puts everything back to the start.
- There can never be two independent counts.

If you may need a second one some day, make a class for it, such as `TicketOffice`, whose objects have normal fields.

## Variables at the top level

A variable outside all classes lasts as long as the program too, and suits values that several classes need, or that never change:

```wren
var MaxGuests = 3

class Party {
  static isFull(guests) { guests >= MaxGuests }
}

Party.isFull(4) // => true
```

It needs a name that starts with a **capital letter**.
In a method, Wren takes a lowercase name that is not a local variable for a call on the object or class itself:

```wren
var maxGuests = 3

class Dinner {
  static isFull(guests) { guests >= maxGuests }
}

Dinner.isFull(4) // Error: Dinner metaclass does not implement 'maxGuests'.
```

Wren has no constants, so nothing prevents an assignment to `MaxGuests`.
A static getter, such as `static maxGuests { 3 }`, cannot be changed.

[ref-guide-static]: https://wren.io/classes.html#static-fields
