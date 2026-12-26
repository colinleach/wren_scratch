# Introduction

## Reduce

`reduce` combines all the items of a sequence into one value.
It calls a function again and again, with the result so far and the next item, and the function gives the new result:

```wren
[5, 2, 4].reduce(0) {|sum, n| sum + n } // => 11
```

These are the steps:

| `sum` | `n` | Result |
| ----- | --- | ------ |
| 0     | 5   | 5      |
| 5     | 2   | 7      |
| 7     | 4   | 11     |

The value in parentheses is the first result, and is also the answer for an empty sequence.

### Without a first value

If the first value is left out, the first item takes its place.
Here, `min` gives the smaller of two numbers:

```wren
[5, 2, 4].reduce {|smallest, n| smallest.min(n) } // => 2
```

An empty sequence has no first item, so this is an error:

```wren
[].reduce {|smallest, n| smallest.min(n) } // Error: Can't reduce an empty sequence.
```

### Any type of result

The result can have another type than the items, and so can the first value.
Here the items are strings, and the result is a number:

```wren
["one", "two", "three"].reduce(0) {|length, word| length + word.count } // => 11
```

It can also be a list or a map that grows with each step.
Then the function must return it, since `add` and an assignment do not:

```wren
var lengths = ["fig", "pear", "plum"].reduce({}) {|groups, word|
  groups[word.count] = (groups[word.count] || 0) + 1
  return groups
}
lengths[4] // => 2
lengths[3] // => 1
```

Always begin with a fresh `[]` or `{}`, not with a list or map that someone else is using.
