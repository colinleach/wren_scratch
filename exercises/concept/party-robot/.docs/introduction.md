# Introduction

## Strings

A *string* is a piece of text, between double quotes:

```wren
"Hello, Wren!" // => Hello, Wren!
```

The quotes are not part of the string, so they do not appear in the result.
Single quotes do not work.

### Joining strings

`+` joins two strings, and `*` repeats one:

```wren
"butter" + "fly" // => butterfly
"ha" * 3 // => hahaha
```

`+` does not turn a number into text:

```wren
"Room " + 12 // Error: Right operand must be a string.
```

The *right operand* is the value to the right of the operator.

### Interpolation

`%(...)` inside a string puts the value of an expression there, whatever its type.
This is called *interpolation*:

```wren
class Hotel {
  static describe(name, floor) { "%(name) sleeps on floor %(floor), above floor %(floor - 1)." }
}

Hotel.describe("Ana", 3) // => Ana sleeps on floor 3, above floor 2.
```

It is usually easier to read than a row of `+`.

A percent sign that is only a percent sign needs a backslash in front of it:

```wren
"100\% cotton" // => 100% cotton
```

### Special characters

A backslash also starts the other *escape sequences*, which stand for characters that are hard to type inside quotes:

| Sequence | Meaning        |
| -------- | -------------- |
| `\n`     | a line break   |
| `\"`     | a double quote |
| `\\`     | a backslash    |
| `\%`     | a percent sign |

```wren
System.print("One\nTwo")
// => One
// => Two
```

`System.print` shows a value on the screen.
You will see it when you run code on your own computer, but the Exercism website does not show it.

### Length

The getter `count` gives the number of characters:

```wren
"hello".count // => 5
"".count // => 0
```

### Comparing

`==` tells whether two strings have the same text, and gives `true` or `false`.
Upper and lower case are different:

```wren
"tea" == "tea" // => true
"tea" == "Tea" // => false
```
