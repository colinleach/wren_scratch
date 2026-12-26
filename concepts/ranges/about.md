# About

A [*range*][ref-guide-ranges] stands for a row of numbers, from a first one to a last one:

- `1..5` has two dots, and is *inclusive*: it includes the last number;
- `1...5` has three dots, and is *exclusive*: it stops before the last number.

`toList` turns a range into a list:

```wren
(1..5).toList // => [1, 2, 3, 4, 5]
(1...5).toList // => [1, 2, 3, 4]
```

Ruby uses the dots in the same way.
In Rust, `1..5` stops before 5.

A range is a value of its own, of the class [`Range`][ref-core-range].
It keeps only its two ends, so `1..1000000` takes no more memory than `1..2`:

```wren
1..5 // => 1..5
```

## Order of operations

`..` is worked out after the arithmetic, but a method call comes before it.
So parentheses are needed to call a method on a range, but not around its ends:

```wren
var n = 4
(1..n * 2).toList // => [1, 2, 3, 4, 5, 6, 7, 8]
```

```wren
1..5.toList // Error: Num does not implement 'toList'.
```

## Ranges that go down

If the first number is larger than the last, the range goes down:

```wren
(3..1).toList // => [3, 2, 1]
(3...1).toList // => [3, 2]
```

This can be a surprise when the ends are calculated.
`1..n` has two numbers if `n` is 0, not none:

```wren
var none = 0
(1..none).toList // => [1, 0]
(0...none).toList // => []
```

The steps are always 1 or -1.
There is no other step, and the ends must be numbers, so there is no range of letters:

```wren
"a".."e" // Error: String does not implement '..(_)'.
```

## Asking about a range

| Getter        | Result                             | `(1...5)` | `(5..1)` |
| ------------- | ---------------------------------- | --------- | -------- |
| `from`        | the first number                   | 1         | 5        |
| `to`          | the last number, included or not   | 5         | 1        |
| `min`         | the smaller of the two             | 1         | 1        |
| `max`         | the larger of the two              | 5         | 5        |
| `isInclusive` | whether the last one is included   | false     | true     |
| `count`       | how many numbers there are         | 4         | 5        |

`contains` tells whether a number is one of those in the range:

```wren
var hours = 9..17
hours.contains(12) // => true
hours.contains(12.5) // => false
```

It looks for a number that is equal, so 12.5 does not count, although it lies between the ends.
It also tries the numbers one by one, which takes time for a long range.
If either matters, compare instead: `x >= 9 && x <= 17`.

Two ranges are equal if they have the same ends and the same kind of dots:

```wren
(1..5) == (1..5) // => true
(1..5) == (1...6) // => false
```

## Part of a list

A range in the brackets after a list gives the items at those positions, as a [new list][ref-guide-slices]:

```wren
var days = ["Mon", "Tue", "Wed", "Thu", "Fri"]
days[1..3] // => [Tue, Wed, Thu]
days[0...2] // => [Mon, Tue]
```

`list[0...n]` gives the first `n` items, and `list[n..-1]` gives the rest.
Negative numbers count from the end, so `-1` is the last item:

```wren
days[2..-1] // => [Wed, Thu, Fri]
days[-2..-1] // => [Thu, Fri]
days[0...-1] // => [Mon, Tue, Wed, Thu]
```

A range that goes down gives the items in reverse order:

```wren
days[-1..0] // => [Fri, Thu, Wed, Tue, Mon]
```

A range that goes beyond the end is an error, unlike in Python and Ruby:

```wren
days[3..5] // Error: Range end out of bounds.
```

To take up to `n` items, choose the smaller number first:

```wren
days[0...days.count.min(8)] // => [Mon, Tue, Wed, Thu, Fri]
```

Changing the new list does not change the old one, and it is not possible to assign to a range of positions.

## Part of a string

The same works for the characters of a string.
A single number gives one character, which is a string too:

```wren
var word = "keyboard"
word[0] // => k
word[0..2] // => key
word[3..-1] // => board
word[-1..0] // => draobyek
```

A string never changes, so a character cannot be replaced by an assignment:

```wren
word[0] = "K" // Error: String does not implement '[_]=(_)'.
```

Build a new string instead: `"K" + word[1..-1]`.

The positions in a string count *bytes*, and only the characters of plain English text take one byte each.
With other characters, the positions are not what they seem:

```wren
"héllo"[0..2] // => hé
```

The [Code Points concept][concept-code-points] explains this.

## Ranges in loops

Their most common use is to count in a loop, which is the subject of the [Loops concept][concept-loops].

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[ref-core-range]: https://wren.io/modules/core/range.html
[ref-guide-ranges]: https://wren.io/values.html#ranges
[ref-guide-slices]: https://wren.io/lists.html#slices-and-ranges
