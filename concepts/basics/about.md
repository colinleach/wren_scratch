# About

[Wren][ref-guide-home] is a small scripting language, designed by Bob Nystrom, and meant above all to be embedded in larger programs such as games.
It is dynamically typed: a value has a type, but a variable or a parameter does not, so nothing about types has to be written down.

In this syllabus, `// => ` after a line of code shows its value.

## Classes and static methods

Code in Wren is organized into [classes][ref-guide-classes], which hold *methods*:

```wren
class Room {
  static area(width, length) { width * length }
}

Room.area(3, 4) // => 12
```

- `static` means that the method belongs to the [class itself][ref-guide-static], and is called on the name of the class.
- The names in parentheses are the *parameters*, and the values in a call are the *arguments*.
- The code between the braces is the *body*.

The [Classes concept][concept-classes] shows the other kind of method, which belongs to the objects made from a class.

The order of the methods in a class does not matter: one can call another that is defined further down.

The number of arguments must match the number of parameters:

```wren
Room.area(3) // Error: Room metaclass does not implement 'area(_)'.
```

Each underscore in the message stands for one argument, so `area(_)` is a method called `area` with one parameter.
There is an `area(_,_)`, but that is a different method.
The [Overloading concept][concept-overloading] puts this to use.

*Metaclass* is the word for the part of a class that holds its static methods.

## Returning a value

How a method returns a value depends on where the [line breaks][ref-guide-blocks] are.

If the body is on the same line as its braces, it is one *expression*, a piece of code that has a value, and the method returns that value.
`return` is an error there:

```wren
class Shed {
  static area(width, length) { return width * length } // Error: Expected expression.
}
```

If there is a line break after the `{`, the body is a series of *statements*, and only `return` gives a result:

```wren
class Garden {
  static area(width, length) {
    return width * length
  }
}

Garden.area(3, 4) // => 12
```

Without `return`, the method returns `null`, the value for "nothing here", and there is no error:

```wren
class Yard {
  static area(width, length) {
    width * length
  }
}

Yard.area(3, 4) // => null
```

This is one of the most common mistakes in Wren.
The [Null concept][concept-null] says more about `null`.

`return` leaves the method at once, so nothing after it in the same block is run.

## Getters

A method that needs no arguments can be written without parentheses, and is then called a [*getter*][ref-guide-getters]:

```wren
class House {
  static floors { 2 }
  static describe() { "A house" }
}

House.floors // => 2
House.describe() // => A house
```

The definition and the call must agree, since `floors` and `floors()` are two different methods:

```wren
House.floors() // Error: House metaclass does not implement 'floors()'.
```

By convention, a getter is for something that is simply asked for, such as a size or a name, and a method with `()` does something.

## Calling a method of the same class

Inside a class, a static method can call another one of the same class by its name alone:

```wren
class Office {
  static height { 3 }
  static area(width, length) { width * length }
  static volume(width, length) { area(width, length) * height }
}

Office.volume(4, 5) // => 60
```

`Office.height` would work there too.

When Wren meets a name in a method that starts with a lowercase letter, it first looks for a parameter or a variable of the method.
If there is none, it takes the name for a [method of the same class][ref-guide-implicit].
So a misspelled variable gives a message about a method:

```wren
class Barn {
  static area(width, length) { width * lenght }
}

Barn.area(3, 4) // Error: Barn metaclass does not implement 'lenght'.
```

The message comes only when the method is called, since Wren does not know before then that there is no such method.

## Variables

[`var`][ref-guide-variables] creates a variable, and gives it a first value:

```wren
class Lawn {
  static border { 1 }

  static framedArea(width, length) {
    var outerWidth = width + 2 * border
    var outerLength = length + 2 * border
    return outerWidth * outerLength
  }
}

Lawn.framedArea(3, 4) // => 30
```

The variable exists from there to the end of the block, which is the code between the nearest pair of braces.

`=` without `var` gives a new value to a variable that exists already, and the new value may even be of another type:

```wren
var border = 1
border = border + 1 // => 2
border = "none" // => none
```

At the top level of a file, outside any class, a variable must be created with `var` before it is used:

```wren
width = 3 // Error: Variable is used but not defined.
```

A variable at the top level needs a name that starts with a capital letter if methods are to use it.
The [Static Fields concept][concept-static-fields] explains why.

## Arithmetic

| Operator | Meaning        | Example | Result |
| -------- | -------------- | ------- | ------ |
| `+`      | addition       | `2 + 3` | 5      |
| `-`      | subtraction    | `2 - 3` | -1     |
| `*`      | multiplication | `2 * 3` | 6      |

Multiplication comes before addition and subtraction, and parentheses change the [order][ref-guide-precedence]:

```wren
2 + 3 * 4 // => 14
(2 + 3) * 4 // => 20
```

The [Numbers concept][concept-numbers] covers division, and numbers with a fractional part.

## Line breaks

Wren has no semicolons: a [line break][ref-guide-newlines] ends a statement.

A long expression can go on over several lines, but the operator must come at the end of a line, not at the start of the next:

```wren
var total = 1 +
  2
total // => 3
```

Otherwise, the first line is a complete statement.
With most operators, the second line is then an error:

```wren
var total = 1
  + 2 // Error: Expected expression.
```

`-` is worse, since `- 2` is a complete statement too, so there is no message:

```wren
var total = 1
  - 2
total // => 1
```

In the same way, `return` with its value on the next line returns `null`.

## Comments

A [comment][ref-guide-comments] starts with `//`, and goes on to the end of the line.
`/*` and `*/` go around a longer one, and one of these may contain another:

```wren
// The number of tiles along the longer wall.
var tiles = 12 // tiles, not meters

/* This is not needed yet:
   var spare = 3 /* in case some break */
*/
```

## Printing

[`System.print`][ref-core-system] shows a value, which helps to find out what a program does:

```wren
System.print(Lawn.framedArea(3, 4)) // => 30
```

You will see this when you run code on your own computer.
On the Exercism website, printed text is not shown.

## Names and layout

By convention, methods, parameters and variables are named in [camelCase][wiki-camel-case], as in `framedArea`, and classes start with a capital letter, as in `Lawn`.
Most Wren code is indented by two spaces.

Some words belong to the language, and cannot be used as names: `class`, `is`, `in`, `continue` and `foreign`, for example.
The message is then `Expect variable name`.

## The exercise files

Your solution goes in a file such as `lasagna.wren`, and the tests are in `lasagna.spec.wren`.
The tests ask for your class by its name, so do not change the names in the file.
The [Modules concept][concept-modules] explains the `import` at the top of the tests.
You may add other methods to the class.

On the Exercism website, all the tests are run.
On your own computer, only the first one is run, until you change `skip.test` to `do.test` for the others.

The body of each method in an exercise is a placeholder:

```wren
class Fence {
  static length(width, depth) {
    Fiber.abort("Remove this statement and implement this function")
  }
}

Fence.length(3, 4) // Error: Remove this statement and implement this function
```

`Fiber.abort` stops the program with an error, whose message is the text in quotes.
The [Errors concept][concept-errors] shows how to use it in your own code.

If a file breaks the rules of the language, for example because a brace is missing, nothing in it can run, and no test gives a result.
Fix the first error first, since the others are often caused by it.

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[concept-modules]: https://exercism.org/tracks/wren/concepts/modules
[concept-null]: https://exercism.org/tracks/wren/concepts/null
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-overloading]: https://exercism.org/tracks/wren/concepts/overloading
[concept-static-fields]: https://exercism.org/tracks/wren/concepts/static-fields
[ref-core-system]: https://wren.io/modules/core/system.html
[ref-guide-blocks]: https://wren.io/syntax.html#blocks
[ref-guide-classes]: https://wren.io/classes.html
[ref-guide-comments]: https://wren.io/syntax.html#comments
[ref-guide-getters]: https://wren.io/classes.html#getters
[ref-guide-home]: https://wren.io/
[ref-guide-implicit]: https://wren.io/classes.html#implicit-this
[ref-guide-newlines]: https://wren.io/syntax.html#newlines
[ref-guide-precedence]: https://wren.io/syntax.html#precedence-and-associativity
[ref-guide-static]: https://wren.io/classes.html#metaclasses-and-static-members
[ref-guide-variables]: https://wren.io/variables.html
[wiki-camel-case]: https://en.wikipedia.org/wiki/Camel_case
