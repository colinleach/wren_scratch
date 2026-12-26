# Introduction

## Inheritance

A class can be based on another one with the word `is`.
It *inherits* the methods and getters of that class, so there is no need to write them again:

```wren
class Animal {
  construct new(name) {
    _name = name
  }

  name { _name }
  sound { "..." }
  speak() { "%(name) says %(sound)" }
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

### Constructors

Constructors are not inherited, so each class needs its own.
`super(...)` calls the constructor of the superclass, to set up its part of the object.
It should come first.
If you forget it, Wren does not complain, but the fields of the superclass stay `null`.

### Overriding

`Dog` has its own `sound`, which *overrides* the one of `Animal`.
Wren looks for a method in the object's own class first, and then in the nearest superclass that has it, even when the call is in a method of the superclass:

```wren
rex.speak() // => Rex says woof
Animal.new("Nemo").speak() // => Nemo says ...
```

### The method of the superclass

A method that overrides another one can still use it.
`super` followed by the arguments calls the method with the same name in the superclass:

```wren
class Puppy is Dog {
  construct new(name) {
    super(name)
  }

  sound { super + ", " + super }
  speak() { super() + " (very quietly)" }
}

Puppy.new("Bo").speak() // => Bo says woof, woof (very quietly)
```

`sound` is a getter, so `super` has no parentheses there, but `speak()` is a method, so they are needed.

### Fields

Fields are private to the class that uses them, even from its subclasses.
`Dog` cannot use `_name`, but it can use the getter `name`.

If `Dog` did mention `_name`, that would be a new field of its own, with the value `null`.

### Showing an object

Every class without `is` has the superclass `Object`.
That is where all objects get the getter `toString` from, which tells how an object is shown.
Override it to show something better than "instance of Cat":

```wren
class Cat is Animal {
  construct new(name) {
    super(name)
  }

  toString { "%(name) the cat" }
}

Cat.new("Tom") // => Tom the cat
```
