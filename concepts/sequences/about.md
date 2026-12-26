# About

Everything that a `for` loop can go through is a *sequence*: lists, ranges, strings, and maps.
They share the methods of the class [`Sequence`][ref-core-sequence].
Many of these take a [block argument][concept-functions], and call it for each item, so that you do not have to write the loop.

## Changing and choosing

| Method           | Result                                              |
| ---------------- | --------------------------------------------------- |
| `map(function)`  | the results of the function for each item           |
| `where(function)` | the items for which the function gives `true`       |
| `take(n)`        | the first `n` items, or fewer if there are not enough |
| `skip(n)`        | everything after the first `n` items                |

```wren
[1, 2, 3].map {|n| n * 10 }.toList // => [10, 20, 30]
(1..10).where {|n| n % 3 == 0 }.toList // => [3, 6, 9]
"abcdef".take(2).toList // => [a, b]
[5, 6, 7].skip(1).toList // => [6, 7]
[5, 6, 7].take(9).toList // => [5, 6, 7]
```

`map` has nothing to do with the class `Map`, and `where` is called `filter` or `select` in many other languages.

## Lazy sequences

These four methods do not give a list, but another sequence, which is *lazy*: it works out its items only when they are needed, one by one.

```wren
var tens = [1, 2, 3].map {|n| n * 10 }
tens // => instance of MapSequence
tens.toList // => [10, 20, 30]
```

A lazy sequence has all the methods of a sequence, and works in a `for` loop, but it is not a list.
It has no index in brackets, and no `add`:

```wren
tens[0] // Error: MapSequence does not implement '[_]'.
```

There are some consequences:

- If nobody asks for the items, the function is never called.
- If the items are asked for twice, the function is called twice for each.
- `take` can stop early, so the rest of the items are never worked out.

```wren
var calls = 0
var doubled = (1..1000).map {|n|
  calls = calls + 1
  return n * 2
}
calls // => 0
doubled.take(2).toList // => [2, 4]
calls < 5 // => true
```

Unless you want this, put `toList` at the end.

A block on more than one line needs `return`, as here.
Without it, `map` gives a list of `null`, and `where` keeps nothing.

## Questions about all the items

These methods give an answer at once:

| Method            | Result                                                  |
| ----------------- | ------------------------------------------------------- |
| `any(function)`   | whether the function gives `true` for at least one item |
| `all(function)`   | whether the function gives `true` for every item        |
| `count(function)` | for how many items the function gives `true`            |
| `contains(item)`  | whether an item is equal to this one                    |
| `isEmpty`         | whether there are no items                              |
| `count`           | the number of items                                     |

```wren
var ages = [12, 35, 8]
ages.any {|age| age < 10 } // => true
ages.all {|age| age < 10 } // => false
ages.count {|age| age > 10 } // => 2
```

`any` and `all` stop as soon as the answer is known.
For an empty sequence, `any` gives `false` and `all` gives `true`.

There is no method that finds the first item for which something is true.
`where` and `take` can do it, or a loop with `return`.

## Joining

`join` makes a string from the items, with a separator between them, or with nothing if there is no argument.
The items do not have to be strings:

```wren
(1..4).join(" + ") // => 1 + 2 + 3 + 4
["w", "r", "e", "n"].join() // => wren
```

This is the way back from a changed string:

```wren
"wren".map {|char| char * 2 }.join() // => wwrreenn
```

## Chains

One method can follow another.
A new line can start with the dot, which makes a long chain easier to read:

```wren
var words = ["apple", "fig", "banana", "kiwi"]
var result = words
  .where {|word| word.count > 3 }
  .map {|word| word[0] }
  .join()
result // => abk
```

The first line must not end with a literal, such as `]`, for this to work.
Give the list a name first, as here.

## Maps

The items of a map are its entries, each with a `key` and a `value`.
The result of `map` or `where` is a sequence, not a new map:

```wren
var prices = {"tea": 2, "coffee": 5}
prices.where {|entry| entry.value > 3 }.map {|entry| entry.key }.toList // => [coffee]
prices.keys.all {|name| name.count > 2 } // => true
```

## Only for its effect

`each` calls a function on each item, and ignores the results:

```wren
["one", "two"].each {|word| System.print(word) }
// => one
// => two
```

It always gives `null`, and cannot be left early, so a `for` loop is often the better choice.

## Methods or loops?

These methods say *what* the result is, and a loop says *how* to get it.
For a single step, such as changing every item, the methods are shorter and clearer.
A loop is clearer when it does several things at once, needs the position of each item, or has to stop in the middle.

The [Reduce concept][concept-reduce] covers one more method, for combining all the items into one value, and the [Custom Sequences concept][concept-custom-sequences] shows how to write a sequence of your own.

[concept-custom-sequences]: https://exercism.org/tracks/wren/concepts/custom-sequences
[concept-functions]: https://exercism.org/tracks/wren/concepts/functions
[concept-reduce]: https://exercism.org/tracks/wren/concepts/reduce
[ref-core-sequence]: https://wren.io/modules/core/sequence.html
