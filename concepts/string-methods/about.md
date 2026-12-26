# About

A string never changes.
So the methods of [`String`][ref-core-string] that seem to change a string return a new one, and leave the old one as it was:

```wren
var greeting = "good morning"
greeting.replace("morning", "night") // => good night
greeting // => good morning
```

To keep the result, assign it: `greeting = greeting.replace("morning", "night")`.

## Searching

| Method                 | Result                                                      |
| ---------------------- | ----------------------------------------------------------- |
| `contains(text)`       | whether the text is somewhere in the string                 |
| `startsWith(text)`     | whether the string starts with the text                     |
| `endsWith(text)`       | whether the string ends with the text                       |
| `indexOf(text)`        | the position where the text first starts, or -1 if nowhere  |
| `indexOf(text, start)` | the same, but the search begins at the position `start`     |

```wren
var file = "holiday.photo.png"
file.contains("photo") // => true
file.startsWith("photo") // => false
file.endsWith(".png") // => true
file.indexOf(".") // => 7
file.indexOf(".", 8) // => 13
file.indexOf("?") // => -1
```

All of them take upper and lower case as different.

A position is useful with a [range][concept-ranges], to take a string apart:

```wren
var dot = file.indexOf(".")
file[0...dot] // => holiday
file[dot + 1..-1] // => photo.png
```

Check for -1 first if the text may be missing.
It is a valid position, that of the last character, so forgetting it gives a wrong result, not an error:

```wren
"holiday"[0...-1] // => holida
```

## Trimming

`trim()` removes the *whitespace* at both ends: spaces, tabs and line breaks.
`trimStart()` and `trimEnd()` do so at one end only.
With an argument, they remove the characters in it instead, in any order:

```wren
"  tidy up \n".trim() // => tidy up
"--= title =--".trim("-= ") // => title
"007".trimStart("0") // => 7
```

## Replacing

`replace(old, new)` replaces every occurrence of a text:

```wren
"1-2-3".replace("-", "+") // => 1+2+3
"1-2-3".replace("-", "") // => 123
```

There is no method to replace only the first one, and there are no regular expressions in Wren.

## Splitting and joining

`split(separator)` cuts a string into a list of strings, and leaves out the separator.
Two separators in a row have an empty string between them:

```wren
"red,green,blue".split(",") // => [red, green, blue]
"1,,2".split(",") // => [1, , 2]
"none".split(",") // => [none]
```

`join(separator)` of a list does the opposite, and also accepts items that are not strings:

```wren
["red", "green"].join(" and ") // => red and green
[1, 2, 3].join() // => 123
```

The separator of `split` may not be empty.
For a list of the characters, use `toList`:

```wren
"abc".toList // => [a, b, c]
"abc".split("") // Error: Delimiter must be a non-empty string.
```

## Text and numbers

`Num.fromString` turns text into a number, and gives `null` if it is not one:

```wren
Num.fromString("42") // => 42
Num.fromString("42 cats") // => null
```

In the other direction, there are `toString` and interpolation.

## What is missing

Strings cannot be changed to upper or lower case, at least not by a method:

```wren
"loud".toUpperCase // Error: String does not implement 'toUpperCase'.
```

The [Code Points concept][concept-code-points] shows how to do it yourself for English letters.

Strings also have no order, so `"a" < "b"` is an error, and a list of strings has no simple way to be sorted.
The [Sorting concept][concept-sorting] has more about this.

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-ranges]: https://exercism.org/tracks/wren/concepts/ranges
[concept-sorting]: https://exercism.org/tracks/wren/concepts/sorting
[ref-core-string]: https://wren.io/modules/core/string.html
