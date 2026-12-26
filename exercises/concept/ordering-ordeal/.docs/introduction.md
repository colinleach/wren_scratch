# Introduction

## Sorting

`sort` puts a list of numbers in order, from the smallest to the largest:

```wren
var numbers = [8, 3, 5]
numbers.sort()
numbers // => [3, 5, 8]
```

It changes the list itself, and also returns it.
To keep the old order, sort a copy, which `toList` makes:

```wren
var original = [8, 3, 5]
original.toList.sort() // => [3, 5, 8]
original // => [8, 3, 5]
```

### Another order

`sort` can take a function that decides about the order.
It gets two items, and returns `true` if the first one must come before the second:

```wren
[8, 3, 5].sort {|a, b| a > b } // => [8, 5, 3]
```

The function can compare anything about the items, such as their length:

```wren
["kiwi", "fig", "banana"].sort {|a, b| a.count < b.count } // => [fig, kiwi, banana]
```

If the two items are equal, the function must return `false`, so use `<` or `>`, not `<=` or `>=`.

### Items that are equal in one respect

If two items are equal for the function, they can end up in either order, whatever it was before.
When that matters, compare something else in this case:

```wren
var scores = [["Ana", 7, 2], ["Ben", 9, 1], ["Cem", 7, 1]]
scores.sort {|a, b|
  if (a[1] != b[1]) return a[1] > b[1]
  return a[2] < b[2]
}
scores // => [[Ben, 9, 1], [Cem, 7, 1], [Ana, 7, 2]]
```

### Strings

Strings cannot be compared with `<`, so `sort()` does not work for them:

```wren
["pear", "fig"].sort() // Error: String does not implement '<(_)'.
```

They need a function that compares their characters by their code points.
For the first letter only, that is short:

```wren
["pear", "fig"].sort {|a, b| a.codePoints[0] < b.codePoints[0] } // => [fig, pear]
```

To compare whole words, look for the first position where they differ.
