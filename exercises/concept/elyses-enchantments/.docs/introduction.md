# Introduction

## Lists

A *list* holds any number of values, in order.
It is written with square brackets, and commas between the *items*:

```wren
var scores = [12, 7, 9]
scores.count // => 3
[].count // => 0
```

The getter `count` gives the number of items, and `[]` is an empty list.

### Finding an item

A number in square brackets after the list gives the item at that position, or *index*.
The first item has the index 0:

```wren
scores[0] // => 12
scores[2] // => 9
```

Negative numbers count from the end, so `-1` is the last item:

```wren
scores[-1] // => 9
```

An index that does not exist is an error:

```wren
scores[3] // Error: Subscript out of bounds.
```

*Subscript* is another word for the index in brackets.

### Changing a list

An assignment replaces an item:

```wren
scores[1] = 8
scores // => [12, 8, 9]
```

These methods add and remove items:

| Method                | Effect                                            |
| --------------------- | ------------------------------------------------- |
| `add(item)`           | adds an item at the end                           |
| `insert(index, item)` | adds an item at that index, and moves the rest up |
| `removeAt(index)`     | removes the item at that index                    |

```wren
var queue = [5, 6]
queue.add(7)
queue // => [5, 6, 7]
queue.insert(0, 4)
queue // => [4, 5, 6, 7]
queue.removeAt(1)
queue // => [4, 6, 7]
```

All of them change the list itself.
They do not return the list, but the item that was added or removed:

```wren
queue.add(8) // => 8
queue.removeAt(0) // => 4
```

So a method that has to return the changed list does that in a separate step:

```wren
class Queue {
  static join(people, person) {
    people.add(person)
    return people
  }
}

Queue.join([1, 2], 3) // => [1, 2, 3]
```
