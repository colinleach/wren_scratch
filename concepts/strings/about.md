# About

A [*string*][ref-guide-strings] is a piece of text, between double quotes.
Its class is [`String`][ref-core-string]:

```wren
"Hello, Wren!" // => Hello, Wren!
```

Single quotes do not work, and Wren has no separate type for a single character.

A string never changes.
Every method and operator that seems to change one gives a new string.

## Joining strings

`+` joins two strings, and `*` repeats one:

```wren
"butter" + "fly" // => butterfly
"ha" * 3 // => hahaha
"-" * 0 + "|" // => |
```

`*` is worked out before `+`, as with numbers.
The string must be on the left side of `*`, and the number may not be negative or have a fractional part.

## Other values in a string

`+` accepts only strings, unlike in JavaScript and Java, where it turns the other value into text:

```wren
"Room " + 12 // Error: Right operand must be a string.
```

There are two ways to do this.
Every value has a getter `toString`:

```wren
"Room " + 12.toString // => Room 12
```

[*Interpolation*][ref-guide-interpolation] is usually easier to read.
`%(...)` inside a string puts the value of an expression there, whatever its type:

```wren
class Hotel {
  static key(name, floor) { "%(name) sleeps on floor %(floor), above floor %(floor - 1)." }
}

Hotel.key("Ana", 3) // => Ana sleeps on floor 3, above floor 2.
```

Any expression will do, even one with quotes in it:

```wren
var guests = 1
"%(guests) guest%(guests == 1 ? "" : "s")" // => 1 guest
```

The parentheses are always needed.
A percent sign that is only a percent sign needs a backslash:

```wren
"100\% cotton" // => 100% cotton
```

Forgetting it gives an error, often with a list of others that are caused by it:

```wren
"100% cotton" // Error: Expect '(' after '%'.
```

## No formatting

Wren cannot show a number with a fixed width, or with a fixed number of decimals.
You can round it before it goes into the string, and fill up the space with `*` and `count`:

```wren
var price = 2.3456
"%((price * 100).round / 100) euros" // => 2.35 euros

var name = "Ana"
name + "." * (8 - name.count) + "12" // => Ana.....12
```

A price of 2.5 would still be shown as `2.5`, not `2.50`.

## Escape sequences

A backslash starts an *escape sequence*:

| Sequence     | Meaning                                       |
| ------------ | --------------------------------------------- |
| `\n`         | a line break                                  |
| `\t`         | a tab                                         |
| `\"`         | a double quote                                |
| `\\`         | a backslash                                   |
| `\%`         | a percent sign                                |
| `\u00e9`     | the character with this number in [Unicode][wiki-unicode], `é` |

```wren
System.print("One\nTwo")
// => One
// => Two
"caf\u00e9" // => café
```

## Raw strings

Three double quotes at each end make a *raw string*, in which nothing is special: no escape sequences, and no interpolation.
It can contain quotes, and line breaks:

```wren
"""She said "100% \n" to me.""" // => She said "100% \n" to me.
```

If there is nothing else on the first or the last line, that line break is left out.

## Length and equality

The getter `count` gives the number of characters:

```wren
"hello".count // => 5
"café".count // => 4
```

`==` compares the text itself, and upper and lower case are different:

```wren
"Wren" == "Wren" // => true
"Wren" == "wren" // => false
```

There is no `<` for strings.

The [String Methods concept][concept-string-methods] shows how to search in strings and take them apart, and the [Code Points concept][concept-code-points] looks at single characters.

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-string-methods]: https://exercism.org/tracks/wren/concepts/string-methods
[ref-core-string]: https://wren.io/modules/core/string.html
[ref-guide-interpolation]: https://wren.io/values.html#interpolation
[ref-guide-strings]: https://wren.io/values.html#strings
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
