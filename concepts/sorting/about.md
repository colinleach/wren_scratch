# About

[`sort`][ref-core-sort] puts a list of numbers in order, from the smallest to the largest:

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

Only lists have `sort`.
For a range, a map or a lazy sequence, use `toList` first:

```wren
var ages = {"Ana": 31, "Ben": 25}
ages.values.toList.sort() // => [25, 31]
```

## Another order

`sort` can take a function that decides about the order.
It gets two items, and returns `true` if the first one must come before the second:

```wren
[8, 3, 5].sort {|a, b| a > b } // => [8, 5, 3]
["kiwi", "fig", "banana"].sort {|a, b| a.count < b.count } // => [fig, kiwi, banana]
```

This is different from JavaScript and Java, where the function returns a negative number, zero or a positive one.
In Wren, every number counts as true, so `a - b` does not work.

If the two items are equal, the function must return `false`, so use `<` or `>`, not `<=` or `>=`.

`sort()` without a function uses the operator `<` of the items.
Objects of your own classes can define it, as the [Operator Overloading concept][concept-operator-overloading] shows.

## Items that are equal in one respect

Wren's `sort` is not [*stable*][wiki-stability]: if two items are equal for the function, they can end up in either order, whatever it was before.
When that matters, compare something else in this case:

```wren
var scores = [["Ana", 7, 2], ["Ben", 9, 1], ["Cem", 7, 1]]
scores.sort {|a, b|
  if (a[1] != b[1]) return a[1] > b[1]
  return a[2] < b[2]
}
scores // => [[Ben, 9, 1], [Cem, 7, 1], [Ana, 7, 2]]
```

Here, more points come first, and with the same number of points, fewer mistakes.

## Strings

Strings cannot be compared with `<`, so `sort()` does not work for them:

```wren
["pear", "fig"].sort() // Error: String does not implement '<(_)'.
```

They need a function that compares their [code points][concept-code-points], from the start to the first position where they differ.
If there is none, the shorter word comes first:

```wren
class Words {
  static isBefore(word, other) {
    var a = word.codePoints.toList
    var b = other.codePoints.toList
    for (i in 0...a.count.min(b.count)) {
      if (a[i] != b[i]) return a[i] < b[i]
    }
    return a.count < b.count
  }
}

["pear", "fig", "peach", "pea"].sort {|a, b| Words.isBefore(a, b) } // => [fig, pea, peach, pear]
```

By code points, all capital letters come before all small ones, and letters with accents after both.
This is not the order of a dictionary, but Wren has nothing for that.

## Finding only the first

To find just the largest or smallest item, there is no need to sort.
[`reduce`][concept-reduce] is faster:

```wren
[8, 3, 5].reduce {|a, b| a.max(b) } // => 8
```

## Sorting positions

Sometimes it is useful to know where the items were before.
Sort a list of positions, and compare the items at them:

```wren
var weights = [8, 3, 5]
(0...weights.count).toList.sort {|i, j| weights[i] < weights[j] } // => [1, 2, 0]
```

The smallest weight is at position 1, the next at 2, and the largest at 0.

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-operator-overloading]: https://exercism.org/tracks/wren/concepts/operator-overloading
[concept-reduce]: https://exercism.org/tracks/wren/concepts/reduce
[ref-core-sort]: https://wren.io/modules/core/list.html#sort(),-sort(comparer)
[wiki-stability]: https://en.wikipedia.org/wiki/Sorting_algorithm#Stability
