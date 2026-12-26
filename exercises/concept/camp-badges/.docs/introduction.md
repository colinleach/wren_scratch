# Introduction

## Static Fields

A field, such as `_name`, belongs to one object.
Sometimes a value belongs to the class as a whole, for example the number of objects that have been made.

A *static field* starts with **two** underscores.
There is only one of it, which all the objects of the class share:

```wren
class Ticket {
  static start() {
    __sold = 0
  }

  static sold { __sold }

  construct new(name) {
    _name = name
    __sold = __sold + 1
  }

  text { "%(_name), one of %(__sold)" }
}

Ticket.start()
var ana = Ticket.new("Ana")
ana.text // => Ana, one of 1
var ben = Ticket.new("Ben")
ana.text // => Ana, one of 2
Ticket.sold // => 2
```

Static methods, constructors and normal methods can all use a static field.
Static methods cannot use normal fields, since they do not belong to any object.

As with normal fields, others can only reach a static field through the methods of the class.

### The first value

A static field is `null` until it gets a value.
There is no constructor for the class itself, so there are two ways to deal with this:

- a static method that sets the first values, such as `start()` above, which must be called before anything else;
- `||`, which puts something else in place of `null`:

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

Inside a constructor, a name alone is looked up on the new object, so it has to write `Visit.total` to call the static getter, not just `total`.

### It lasts as long as the program

A static field keeps its value until the program ends.
That can be a problem for tests, since one test may see what another one has left behind.
A static method that puts everything back to the start helps with this.
