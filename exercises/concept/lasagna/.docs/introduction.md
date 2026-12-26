# Introduction

## Basics

Wren is a small language in which code is organized into classes.

In this syllabus, `// => ` after a line of code shows its value, and `// Error: ` shows a part of the error message.

### Classes and static methods

A *class* holds a group of *methods*, which are pieces of code with a name:

```wren
class Room {
  static area(width, length) { width * length }
}
```

`static` means that the method belongs to the class itself.
The names in parentheses, `width` and `length`, are its *parameters*.

To call a static method, write the name of the class, a dot, and the name of the method, then a value for each parameter:

```wren
Room.area(3, 4) // => 12
```

These values are called *arguments*.

### Returning a value

The code between `{` and `}` is the *body* of the method.
There are two ways to write it.

If the body is on the same line as its braces, the method returns its value, as `area` does.

If the body is on lines of its own, it needs `return`:

```wren
class Garden {
  static area(width, length) {
    return width * length
  }

  static forgetful(width, length) {
    width * length
  }
}

Garden.area(3, 4) // => 12
Garden.forgetful(3, 4) // => null
```

`null` is the value that Wren uses for "nothing here".
If a test says that it received `null`, look for a missing `return`.
A message such as `Null does not implement '-(_)'.` often has the same cause, in a method that this one calls.

The two ways do not mix: `return` is an error in a body on one line.

### Getters

A method that needs no arguments can leave out the parentheses.
It is then called a *getter*:

```wren
class House {
  static floors { 2 }
}

House.floors // => 2
```

Call it without parentheses too, since `floors` and `floors()` are different methods in Wren:

```wren
House.floors() // Error: House metaclass does not implement 'floors()'.
```

*Metaclass* is the word for the part of a class that holds its static methods.

### Calling a method of the same class

Inside a class, a static method can call another one by its name alone:

```wren
class Office {
  static height { 3 }
  static area(width, length) { width * length }
  static volume(width, length) { area(width, length) * height }
}

Office.volume(4, 5) // => 60
```

### Arithmetic

`+`, `-` and `*` add, subtract and multiply.
Multiplication comes first, and parentheses change the order:

```wren
2 + 3 * 4 // => 14
(2 + 3) * 4 // => 20
```

### Variables

`var` creates a variable, which gives a name to a value:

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

Each step goes on a line of its own, with nothing at the end: Wren has no semicolons.

### Comments

A comment starts with `//`, and goes on to the end of the line:

```wren
// The border goes all the way round.
var border = 2 // in meters
```

### The exercise files

To start with, the body of each method in an exercise is a placeholder:

```wren
class Fence {
  static length(width, depth) {
    Fiber.abort("Remove this statement and implement this function")
  }
}
```

`Fiber.abort` stops the method with an error, and the text in quotes is the message that you see in the test results.
Replace that whole line with your own code.
The braces are on different lines here, so your code needs `return`.

If something is wrong with the way the file is written, such as a missing brace, no test can run at all.
Fix the first error in the message first.
