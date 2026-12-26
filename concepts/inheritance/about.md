# About

A class can be based on another one with the word [`is`][ref-guide-inheritance].
It *inherits* the methods and getters of that class:

```wren
class Animal {
  construct new(name) {
    _name = name
  }

  name { _name }
  sound { "..." }
  speak() { "%(name) says %(sound)" }
  static kingdom { "animals" }
}

class Dog is Animal {
  construct new(name) {
    super(name)
  }

  sound { "woof" }
  fetch() { "%(name) brings the ball" }
}

var rex = Dog.new("Rex")
rex.name // => Rex
rex.fetch() // => Rex brings the ball
```

`Animal` is the *superclass* of `Dog`, and `Dog` is a *subclass* of `Animal`.
A class has only one superclass, but that can be a subclass itself.
At the top is `Object`, which every class without `is` is based on.

## What is not inherited

- **Constructors**: each class needs its own.
- **Static methods**: they belong to one class only.
- **Fields**: they are part of every object, but only the class that uses them can see them.

```wren
Dog.kingdom // Error: Dog metaclass does not implement 'kingdom'.
```

## Constructors

`super(...)` calls the constructor of the superclass that has the **same name** and number of parameters, to set up its part of the object.
It should come first:

```wren
class Shape {
  construct new(sides) {
    _sides = sides
  }

  construct round() {
    _sides = 0
  }

  sides { _sides }
}

class Coin is Shape {
  construct round() {
    super()
  }
}

Coin.round().sides // => 0
```

Here, `super()` calls `Shape.round()`, since it stands in a constructor called `round`.

If a constructor forgets `super`, Wren does not complain, but the fields of the superclass stay `null`.

## Overriding

A method with the same name and number of parameters as one of the superclass *overrides* it.
Wren looks for a method in the object's own class first, and then in the nearest superclass that has it, even when the call is in a method of the superclass:

```wren
rex.speak() // => Rex says woof
Animal.new("Nemo").speak() // => Nemo says ...
```

`speak` is written only once, and works for every animal.
Code that works with objects does not have to know which class they are.
This is called [*polymorphism*][wiki-polymorphism].
Here, a [`for` loop][concept-loops] goes through a [list][concept-lists] of animals:

```wren
for (animal in [rex, Animal.new("Nemo")]) System.print(animal.sound)
// => woof
// => ...
```

A method with another number of parameters does not override anything, but is an additional method.

## The method of the superclass

A method that overrides another one can still use it.
[`super`][ref-guide-super] followed by the arguments calls the method with the same name in the superclass:

```wren
class Puppy is Dog {
  construct new(name) {
    super(name)
  }

  sound { super + ", " + super }
  speak() { super() + " (very quietly)" }
  growl() { super.sound + "!" }
}

Puppy.new("Bo").speak() // => Bo says woof, woof (very quietly)
Puppy.new("Bo").growl() // => woof!
```

- In a getter, `super` has no parentheses.
- In a method, they are needed, even if they are empty.
- `super.sound`, as in `growl`, calls another method of the superclass.

## Fields

Fields are private to the class that uses them, even from its subclasses.
A subclass can use the getters, but if it mentions `_name`, that is a new field of its own:

```wren
class Cat is Animal {
  construct new(name) {
    super(name)
  }

  wrong { _name }
  toString { "%(name) the cat" }
}

Cat.new("Tom").wrong // => null
```

## Showing an object

`System.print`, interpolation and `join`, a method of [lists][concept-lists], all use the getter `toString`.
Every object inherits one from `Object`, which can be overridden, as `Cat` does:

```wren
rex // => instance of Dog
Cat.new("Tom") // => Tom the cat
```

## Methods that a subclass must have

Wren has no abstract classes and no interfaces.
A method that only makes sense in the subclasses can abort in the superclass, so that nobody forgets to override it:

```wren
class Tool {
  construct new() {}
  use() { Fiber.abort("every tool must define use()") }
}

Tool.new().use() // Error: every tool must define use()
```

## Built-in classes

Most of the classes of Wren itself cannot have subclasses:

```wren
class Stack is List {} // Error: Class 'Stack' cannot inherit from built-in class 'List'.
```

`Sequence` can, which is the subject of the [Custom Sequences concept][concept-custom-sequences].

For the others, keep the object in a field instead.
A `Stack` can *have* a [list][concept-lists], and offer only the methods that a stack needs.
This is often better than inheritance, which is best kept for things that really are a special kind of something else.

[concept-custom-sequences]: https://exercism.org/tracks/wren/concepts/custom-sequences
[concept-lists]: https://exercism.org/tracks/wren/concepts/lists
[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[ref-guide-inheritance]: https://wren.io/classes.html#inheritance
[ref-guide-super]: https://wren.io/classes.html#super
[wiki-polymorphism]: https://en.wikipedia.org/wiki/Polymorphism_(computer_science)
