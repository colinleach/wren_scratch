# About

A `for` loop works for lists, strings, ranges and maps.
It also works for objects of your own classes, if they follow the [*iterator protocol*][ref-guide-protocol], which has two methods:

- `iterate(iterator)` moves on to the next step;
- `iteratorValue(iterator)` gives the value for the current step.

The *iterator* is any value that says where the loop is, and you decide what it is.
In this example, it is simply the current number:

```wren
class Countdown is Sequence {
  construct new(start) {
    _start = start
  }

  iterate(number) {
    if (number == null) return _start
    if (number == 0) return false
    return number - 1
  }

  iteratorValue(number) { number }
}

for (number in Countdown.new(2)) {
  System.print(number)
}
// => 2
// => 1
// => 0
```

## What the loop does

The loop above is a short form of this one:

```wren
var sequence = Countdown.new(2)
var iterator = null
while (iterator = sequence.iterate(iterator)) {
  var number = sequence.iteratorValue(iterator)
  System.print(number)
}
// => 2
// => 1
// => 0
```

The single `=` in the condition is on purpose: it stores the new iterator, and the loop ends if that is `false`.

- `iterate(null)` gives the first iterator, or `false` if there are no values at all.
- `iterate(iterator)` gives the next one, or `false` at the end.

An iterator may be `0` or an empty string, since these count as true in Wren.
It should not be `null`, which would end the loop too.

## Lists do the same

The built-in sequences have these methods as well.
For a list, the iterator is the index:

```wren
var letters = ["a", "b"]
letters.iterate(null) // => 0
letters.iterate(0) // => 1
letters.iterate(1) // => false
letters.iteratorValue(1) // => b
```

A class that keeps its data in a list can just pass the calls on:

```wren
class Playlist is Sequence {
  construct new(songs) {
    _songs = songs
  }

  iterate(iterator) { _songs.iterate(iterator) }
  iteratorValue(iterator) { _songs.iteratorValue(iterator) }
}

Playlist.new(["Intro", "Finale"]).toList // => [Intro, Finale]
```

## Where to keep the state

Sometimes one number is not enough to work out the next step.
Then the iterator can be a list, or an object of a class of its own.
Here, each value is the sum of all the numbers up to a certain one, and the iterator holds the number and the sum:

```wren
class Sums is Sequence {
  construct new() {}

  iterate(state) {
    if (state == null) return [1, 1]
    var next = state[0] + 1
    return [next, state[1] + next]
  }

  iteratorValue(state) { state[1] }
}
```

It would be possible to keep the state in fields of the sequence instead.
But then two loops over the same object would disturb each other, for example when one is inside the other.
With the state in the iterator, each loop has its own.

## Extending `Sequence`

The two methods are enough for a `for` loop.
With `is Sequence`, the class also inherits all the methods of [sequences][concept-sequences], which are built on them:

```wren
Countdown.new(3).toList // => [3, 2, 1, 0]
Countdown.new(3).map {|n| n * n }.join(" ") // => 9 4 1 0
Countdown.new(3).contains(2) // => true
```

Some of these can be done in a better way for a certain class.
`count`, for example, goes through all the values, although a `Countdown` could calculate the answer, so a class may override it.

## Sequences without an end

`Sums` never gives `false`, so it goes on forever.
That is fine, as long as only a part of it is used.
The lazy methods, such as `map`, `where` and `take`, work out only the values that are needed:

```wren
Sums.new().take(5).toList // => [1, 3, 6, 10, 15]
Sums.new().where {|n| n % 2 == 0 }.take(3).toList // => [6, 10, 28]
```

Anything that needs all the values, such as `toList`, `count` or `reduce`, never finishes without `take`.
`where` does not help, since it cannot know that no more values will follow.

A `for` loop over such a sequence needs a `break` or a `return`.

## Fibers

A [fiber][concept-fibers] can also give values one by one.
It is easier to write when the steps are complicated, but it can be used only once, and has none of the methods of a sequence.

[concept-fibers]: https://exercism.org/tracks/wren/concepts/fibers
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-guide-protocol]: https://wren.io/control-flow.html#the-iterator-protocol
