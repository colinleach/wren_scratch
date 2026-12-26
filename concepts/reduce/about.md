# About

[`reduce`][ref-core-reduce] combines all the items of a sequence into one value.
Other languages call it [*fold*][wiki-fold] or `inject`.

It calls a function again and again, with the result so far and the next item, and the function gives the new result:

```wren
[5, 2, 4].reduce(0) {|sum, n| sum + n } // => 11
```

It does the same as this loop:

```wren
var sum = 0
for (n in [5, 2, 4]) {
  sum = sum + n
}
sum // => 11
```

The result so far is often called the *accumulator*.
It is always the first parameter of the function, and the item is the second.
The order matters as soon as they are treated differently:

```wren
[1, 2, 3].reduce(10) {|result, n| result - n } // => 4
```

## Without a first value

If the first value is left out, the first item takes its place, and the function is first called with the second one:

```wren
[5, 2, 4].reduce {|smallest, n| smallest.min(n) } // => 2
[5].reduce {|smallest, n| smallest.min(n) } // => 5
```

An empty sequence has no first item, so this is an error:

```wren
[].reduce {|smallest, n| smallest.min(n) } // Error: Can't reduce an empty sequence.
```

Use this form when there is no good first value, as for the largest or smallest item, and check for an empty sequence before.
In all other cases, the form with a first value is safer.

## Any type of result

The result can have another type than the items.
In that case, the first value is needed:

```wren
["one", "two", "three"].reduce(0) {|length, word| length + word.count } // => 11
```

It can also be a list or a map that grows with each step.
Then the function must return it, since `add` and an assignment do not:

```wren
var groups = ["fig", "pear", "plum"].reduce({}) {|result, word|
  if (!result.containsKey(word.count)) result[word.count] = []
  result[word.count].add(word)
  return result
}
groups[4] // => [pear, plum]
groups[3] // => [fig]
```

If the function forgets to return the result, the next step gets `null`:

```wren
[1, 2].reduce([]) {|list, n|
  list.add(n)
} // Error: Null does not implement 'add(_)'.
```

Always begin with a fresh `[]` or `{}`.
The function changes this very object, so a list that is used elsewhere would be changed too.

## All kinds of sequences

`reduce` works on everything that is a [sequence][concept-sequences], also at the end of a chain, where no `toList` is needed:

```wren
(1..5).reduce {|product, n| product * n } // => 120
(1..5).where {|n| n % 2 == 1 }.reduce(0) {|total, n| total + n } // => 9
{"tea": 2, "coffee": 5}.reduce(0) {|total, entry| total + entry.value } // => 7
```

## When a loop is better

Wren has no `sum` or `max` for lists, so `reduce` is the usual way to write them.
For anything that takes a line or two, it is short and clear.

A loop is often easier to read when the function is long, when the result is a list or a map, or when there is more than one result.
`reduce` also cannot stop early: it always goes through all the items.
Use `any`, `all`, or a loop with `return` for that.

To turn items into a string, `join` is simpler, and faster too.

[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-core-reduce]: https://wren.io/modules/core/sequence.html#reduce(function)
[wiki-fold]: https://en.wikipedia.org/wiki/Fold_(higher-order_function)
