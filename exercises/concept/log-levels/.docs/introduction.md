# Introduction

## String Methods

A string never changes.
So the methods in this concept that seem to change a string return a new one, and leave the old one as it was:

```wren
var greeting = "good morning"
greeting.replace("morning", "night") // => good night
greeting // => good morning
```

### Searching

| Method             | Result                                                     |
| ------------------ | ---------------------------------------------------------- |
| `contains(text)`   | whether the text is somewhere in the string                |
| `startsWith(text)` | whether the string starts with the text                    |
| `endsWith(text)`   | whether the string ends with the text                      |
| `indexOf(text)`    | the position where the text first starts, or -1 if nowhere |

```wren
var file = "holiday.photo.png"
file.contains("photo") // => true
file.startsWith("photo") // => false
file.endsWith(".png") // => true
file.indexOf(".") // => 7
file.indexOf("?") // => -1
```

A position is useful with a range, to take a string apart:

```wren
var dot = file.indexOf(".")
file[0...dot] // => holiday
file[dot + 1..-1] // => photo.png
```

The arithmetic is done before the range is made, so `dot + 1..-1` starts one place after the dot.

### Trimming

`trim()` removes the *whitespace* at both ends: spaces, tabs and line breaks.
`trimStart()` and `trimEnd()` do so at one end only.

```wren
"  tidy up \n".trim() // => tidy up
```

### Replacing

`replace(old, new)` replaces every occurrence of a text:

```wren
"1-2-3".replace("-", "+") // => 1+2+3
"1-2-3".replace("-", "") // => 123
```

### Splitting

`split(separator)` cuts a string into a list of strings.
The separator itself is left out:

```wren
"red,green,blue".split(",") // => [red, green, blue]
"One\nTwo".split("\n") // => [One, Two]
```

`join(separator)` of a list does the opposite:

```wren
["red", "green"].join(" and ") // => red and green
```
