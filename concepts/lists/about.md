# About

A [list][ref-guide-lists] holds any number of values, in order.
Its class is [`List`][ref-core-list].
It is written with square brackets, and commas between the *items*, which can be of different types, and even other lists:

```wren
var scores = [12, 7, 9]
var mixed = [1, true, null, [2, 3]]
mixed // => [1, true, null, [2, 3]]
```

A long list can be spread over several lines, and a comma after the last item is allowed.

`List.filled` makes a list with the same value in every place:

```wren
List.filled(4, 0) // => [0, 0, 0, 0]
```

## Finding an item

The [index][ref-guide-access] of the first item is 0.
Negative numbers count from the end, so `-1` is the last item:

```wren
scores[0] // => 12
scores[-1] // => 9
```

An index that does not exist is an error, unlike in JavaScript:

```wren
scores[3] // Error: Subscript out of bounds.
```

The index must be a whole number, so a calculated one may need rounding:

```wren
scores[scores.count / 2] // Error: Subscript must be an integer.
```

An empty list has no index at all, so check `isEmpty` before asking for the last item.

A range in the brackets gives part of the list, which the [Ranges concept][concept-ranges] covers.

## Asking about a list

```wren
var numbers = [4, 8, 15, 8]
numbers.count // => 4
numbers.isEmpty // => false
numbers.contains(15) // => true
numbers.indexOf(8) // => 1
numbers.indexOf(99) // => -1
```

`indexOf` gives the first index if there are several, and -1 if there is none.
Take care: `-1` is also a valid index, that of the last item.

## Changing a list

| Expression                 | Effect                                           | Result              |
| -------------------------- | ------------------------------------------------ | ------------------- |
| `list[index] = item`       | replaces an item                                 | the item            |
| `list.add(item)`           | adds an item at the end                          | the item            |
| `list.addAll(other)`       | adds all the items of another list               | the other list      |
| `list.insert(index, item)` | adds an item at the index, and moves the rest up | the item            |
| `list.removeAt(index)`     | removes the item at the index                    | the item            |
| `list.remove(item)`        | removes the first item that is equal to this one | the item, or `null` |
| `list.swap(i, j)`          | exchanges two items                              | `null`              |
| `list.clear()`             | removes everything                               | `null`              |

```wren
var queue = [5, 6]
queue.add(7) // => 7
queue.insert(0, 4) // => 4
queue.removeAt(1) // => 5
queue // => [4, 6, 7]
```

None of them returns the list, so `var longer = queue.add(7)` does not do what it seems to.

An assignment cannot make a list longer: `list[list.count] = item` is an error, and `add` is the way to do it.

With `insert`, a negative index counts from the end of the new list, so `list.insert(-1, item)` adds the item at the very end:

```wren
var letters = [1, 2]
letters.insert(-1, 3)
letters // => [1, 2, 3]
```

Adding and removing at the end is fast.
At the start of a very long list it is slow, since every other item has to move.

## Making a new list

`+` and `*` leave their lists alone, and give a new one:

```wren
[1, 2] + [3] // => [1, 2, 3]
[0, 1] * 2 // => [0, 1, 0, 1]
```

A single item must be put in a list first, so write `list + [item]`.
Take care with a string, which is split into its characters: `[1] + "ab"` gives `[1, a, b]`.

## Lists are shared

Assigning a list to another variable, or passing it to a method, does not copy it.
Both names stand for the same list, and a change through one is seen through the other:

```wren
var original = [1, 2]
var other = original
other.add(3)
original // => [1, 2, 3]
```

`toList` makes a copy:

```wren
var copy = original.toList
copy.add(4)
original // => [1, 2, 3]
copy // => [1, 2, 3, 4]
```

The same trap is hidden in `List.filled` when the value is itself a list, since every place gets the same one:

```wren
var rows = List.filled(2, [])
rows[0].add(1)
rows // => [[1], [1]]
```

A method that changes a list it was given should say so, or work on a copy.

## Equality

`==` tells whether two values are the same list, not whether their items are equal:

```wren
[1, 2] == [1, 2] // => false
original == other // => true
```

The tests of the exercises compare the items, so you do not have to worry about this there.

## What comes next

The [Loops concept][concept-loops] shows how to work through all the items, and the [Sequences concept][concept-sequences] has methods that do it for you.

[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[concept-ranges]: https://exercism.org/tracks/wren/concepts/ranges
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-core-list]: https://wren.io/modules/core/list.html
[ref-guide-access]: https://wren.io/lists.html#accessing-elements
[ref-guide-lists]: https://wren.io/lists.html
