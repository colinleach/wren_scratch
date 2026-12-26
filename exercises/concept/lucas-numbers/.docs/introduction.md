# Introduction

## Custom Sequences

A `for` loop works for lists, strings and ranges.
It also works for objects of your own classes, if they have two methods:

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

### What the loop does

1. The loop calls `iterate(null)`, which gives the first iterator.
2. It calls `iteratorValue` with that iterator, and runs its block with the result.
3. It calls `iterate` with the same iterator, which gives the next one, and goes on with step 2.
4. If `iterate` gives `false`, the loop ends.

So `iterate` has to deal with `null` at the start, and to give `false` at the end.
`0` does not end the loop, since it counts as true: only `false` does, and `null`.

### An iterator that remembers more

Sometimes one number is not enough to work out the next step.
Then the iterator can be a list.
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

### Extending `Sequence`

The two methods are enough for a `for` loop.
With `is Sequence`, the class also inherits all the methods of sequences, such as `map`, `where`, `join` and `toList`:

```wren
Countdown.new(3).toList // => [3, 2, 1, 0]
Countdown.new(3).map {|n| n * n }.join(" ") // => 9 4 1 0
```

### Sequences without an end

`Sums` never gives `false`, so it goes on forever.
That is fine, as long as only a part of it is used.
`take` works out only as many values as it needs:

```wren
Sums.new().take(5).toList // => [1, 3, 6, 10, 15]
```

Without `take`, `toList` would never finish.
A `for` loop over such a sequence needs a `break` or a `return`.
