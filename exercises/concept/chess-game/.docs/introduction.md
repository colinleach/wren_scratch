# Introduction

## Ranges

A *range* stands for a row of numbers, from a first one to a last one:

- `1..5` has two dots, and includes the last number;
- `1...5` has three dots, and stops before it.

`toList` turns a range into a list:

```wren
(1..5).toList // => [1, 2, 3, 4, 5]
(1...5).toList // => [1, 2, 3, 4]
```

The parentheses are needed, since a method belongs to the value just before the dot, which would be `5`.

A range can also go down:

```wren
(3..1).toList // => [3, 2, 1]
```

### Is it in there?

`contains` tells whether a number is one of those in the range:

```wren
var hours = 9..17
hours.contains(12) // => true
hours.contains(20) // => false
```

Lists and strings have `contains` as well:

```wren
[2, 3, 5].contains(4) // => false
"aeiou".contains("e") // => true
```

### Part of a list

A range in the brackets after a list gives the items at those positions, as a new list:

```wren
var days = ["Mon", "Tue", "Wed", "Thu", "Fri"]
days[1..3] // => [Tue, Wed, Thu]
days[0...2] // => [Mon, Tue]
```

Wren shows the strings in a list without quotes.

`list[0...n]` gives the first `n` items, even if `n` is 0, as long as the list has that many.

Negative numbers count from the end, so `-1` is the last item:

```wren
days[2..-1] // => [Wed, Thu, Fri]
days[-2..-1] // => [Thu, Fri]
```

A range that goes beyond the end is an error:

```wren
days[3..5] // Error: Range end out of bounds.
```

### Part of a string

The same works for the characters of a string.
A single number gives one character, which is a string too:

```wren
var word = "keyboard"
word[0] // => k
word[0..2] // => key
word[3..-1] // => board
```

Unlike the items of a list, the characters of a string cannot be replaced: a string never changes.
