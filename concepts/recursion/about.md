# About

A method that calls itself is [*recursive*][wiki-recursion].
This works if each call gets a smaller problem to solve, until the problem is so small that the answer is known:

```wren
class Sum {
  static upTo(n) {
    if (n == 0) return 0
    return n + upTo(n - 1)
  }
}

Sum.upTo(4) // => 10
```

There are always two parts:

- the *base case*, which gives an answer without another call;
- the *recursive case*, which calls the method with an argument that is closer to the base case.

Each call has its own parameters and variables, and waits for the call inside it.

## Finding the two cases

Start with the base case: for which argument is the answer obvious?
Often this is 0, 1, an empty list or an empty string.

For the recursive case, suppose that the method already works for a smaller problem.
What is left to do to get the answer for this one?

```wren
class Text {
  static reverse(text) {
    if (text.count <= 1) return text
    return reverse(text[1..-1]) + text[0]
  }
}

Text.reverse("stressed") // => desserts
```

The rest of the word, reversed, and then the first letter.

## When the calls never end

If the base case is missing, or is never reached, the calls go on and on.
Wren has no limit for this, and shows no error: the program uses more and more memory, until something else stops it.

So make sure that every argument leads to the base case.
`Sum.upTo(-1)` does not, but it would with `if (n <= 0) return 0`.

On the other hand, deep recursion is no problem, unlike in Python or JavaScript:

```wren
Sum.upTo(20000) // => 200010000
```

## Recursion or a loop?

Everything that can be done with recursion can also be done with a [loop][concept-loops], and the other way round.
A loop is usually faster, and is the natural choice in Wren for adding up a list.

Recursion is at its best when the data or the problem contains smaller copies of itself, such as folders in folders, or lists in lists.
A loop needs a lot more code for these:

```wren
class Nested {
  static sum(value) {
    if (value is Num) return value
    var total = 0
    for (item in value) total = total + sum(item)
    return total
  }
}

Nested.sum([1, [2, 3], [[4], 5]]) // => 15
```

`value is Num` tells whether the value is a number, as the [Type Checking concept][concept-type-checking] explains.

## An accumulator

Instead of doing its work after the inner call returns, a method can pass on what it has so far in another parameter, called an *accumulator*.
The method with the accumulator is a helper, and [overloading][concept-overloading] lets it have the same name:

```wren
class Factorial {
  static of(n) { of(n, 1) }
  static of(n, soFar) { n <= 1 ? soFar : of(n - 1, soFar * n) }
}

Factorial.of(5) // => 120
```

In some languages, this form saves memory, since the compiler turns it into a loop.
Wren does not do that, so use it only when it makes the method clearer.

## Repeated work

A method that calls itself twice can become very slow, because the same results are worked out again and again:

```wren
class Fibonacci {
  static slow(n) { n < 2 ? n : slow(n - 1) + slow(n - 2) }

  static fast(n) { fast(n, {}) }

  static fast(n, known) {
    if (n < 2) return n
    if (!known.containsKey(n)) known[n] = fast(n - 1, known) + fast(n - 2, known)
    return known[n]
  }
}

Fibonacci.slow(15) // => 610
Fibonacci.fast(60) // => 1548008755920
```

`slow(60)` would take many years.
`fast` keeps the results in a [map][concept-maps], which is called [*memoization*][wiki-memoization].

## Functions

A [function][concept-functions], which is an object and not a method, can call itself only through the variable that holds it.
Methods are simpler for recursion.

[concept-functions]: https://exercism.org/tracks/wren/concepts/functions
[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-overloading]: https://exercism.org/tracks/wren/concepts/overloading
[concept-type-checking]: https://exercism.org/tracks/wren/concepts/type-checking
[wiki-memoization]: https://en.wikipedia.org/wiki/Memoization
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
