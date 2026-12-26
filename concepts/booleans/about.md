# About

A [*boolean*][ref-guide-booleans] is one of two values, `true` and `false`, always in lower case.
They are the only two objects of the class [`Bool`][ref-core-bool].

## Operators

| Operator | Meaning | Result                                |
| -------- | ------- | ------------------------------------- |
| `!`      | not     | the opposite value                    |
| `&&`     | and     | `true` if both sides are `true`       |
| `\|\|`   | or      | `true` if at least one side is `true` |

```wren
!true // => false
true && false // => false
true || false // => true
```

Unlike in Python, there are no words `and`, `or` and `not`.

There is no operator for "exactly one of the two", but `!=`, which means "not equal", does the same for booleans:

```wren
true != false // => true
true != true // => false
```

## Order of operations

`!` comes first, then `&&`, then `||`.
Parentheses change the [order][ref-guide-precedence]:

```wren
true || true && false // => true
(true || true) && false // => false
!false || true // => true
!(false || true) // => false
```

Parentheses that are not needed do no harm, and can make a mixture of `&&` and `||` easier to read.

## Short circuits

`&&` and `||` look at their left side first, and at the right side only if it can still make a difference:

- `false && x` is `false`, whatever `x` is;
- `true || x` is `true`, whatever `x` is.

This is called a [*short circuit*][wiki-short-circuit].
It matters when the right side is slow, does something else as well, or would stop the program:

```wren
class Alarm {
  static ring() {
    System.print("Ring!")
    return true
  }
}

false && Alarm.ring() // => false
true && Alarm.ring()
// => Ring!
```

## Booleans in methods

A method that returns a boolean needs nothing more than the expression:

```wren
class Boat {
  static isSafe(isStormy, isInHarbor) { !isStormy || isInHarbor }
}

Boat.isSafe(true, false) // => false
```

By convention, the name of such a method, parameter or variable reads like a question or a fact, as in `isSafe`, `hasTicket` or `canGo`.

Comparing a boolean with `true` or `false` adds nothing: `isStormy == true` is the same as `isStormy`, and `isStormy == false` is the same as `!isStormy`.

When an expression gets long, variables can give names to its parts:

```wren
class Trip {
  static canGo(isStormy, hasBoat, hasTicket) {
    var hasOwnWay = hasBoat && !isStormy
    return hasOwnWay || hasTicket
  }
}

Trip.canGo(true, true, false) // => false
```

## Long conditions

A long expression can be split over several lines after an operator, but not before one, since a line break ends a statement:

```wren
var isReady = true &&
  !false
isReady // => true
```

## Other values

`!`, `&&` and `||` accept any value, not only booleans.
The [Null concept][concept-null] shows what they do then, and which values count as true.

Booleans are often the result of a comparison, such as `3 < 4`, and decide which code runs.
The [Conditionals concept][concept-conditionals] covers both.

[concept-conditionals]: https://exercism.org/tracks/wren/concepts/conditionals
[concept-null]: https://exercism.org/tracks/wren/concepts/null
[ref-core-bool]: https://wren.io/modules/core/bool.html
[ref-guide-booleans]: https://wren.io/values.html#booleans
[ref-guide-precedence]: https://wren.io/syntax.html#precedence-and-associativity
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
