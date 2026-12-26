# Instructions

You are a fan of videos about mathematics, and have just seen one about the [Lucas numbers][wiki-lucas].
They are similar to the better-known Fibonacci numbers.

The first two Lucas numbers are 2 and 1.
Each further number is the sum of the two before it, so the series goes on with 3, 4, 7, 11, 18 and so on, without an end.

## 1. Generate the Lucas numbers

An object of the class `LucasNumbers` is the sequence of **all** the Lucas numbers.

Complete the methods `iterate(iterator)` and `iteratorValue(iterator)`.
Decide what the iterator has to be, so that the next number can be worked out from it.
The class has a constructor already, and is a subclass of `Sequence`.

```wren
var lucas = LucasNumbers.new()
lucas.take(5).toList // => [2, 1, 3, 4, 7]
```

It must be possible to use the same object in several loops, even at the same time.

## 2. Get the first numbers

Complete the static method `first(count)`.
It returns a list with this many Lucas numbers, from the start of the series.

```wren
LucasNumbers.first(6) // => [2, 1, 3, 4, 7, 11]
```

## 3. Get the numbers up to a limit

Complete the static method `upTo(limit)`.
It takes a limit, which is at least 2, and returns a list with all the Lucas numbers that are not larger than it.

```wren
LucasNumbers.upTo(20) // => [2, 1, 3, 4, 7, 11, 18]
```

## 4. Halve a number

In the next video, a number is divided by 2 again and again, and is always rounded down.

The class `Halving` is a sequence of this kind.
It gives the starting number first, and ends before the number becomes 0.
If the starting number is 0, the sequence is empty.

Make the class a subclass of `Sequence`, and complete its constructor `new(start)` and the methods `iterate(iterator)` and `iteratorValue(iterator)`.
The start is a whole number that is not negative.

```wren
Halving.new(10).toList // => [10, 5, 2, 1]
Halving.new(0).toList // => []
```

[wiki-lucas]: https://en.wikipedia.org/wiki/Lucas_number
