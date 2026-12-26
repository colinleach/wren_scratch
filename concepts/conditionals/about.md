# About

## Comparisons

These operators compare two numbers, and give a boolean:

| Operator | Meaning                  |
| -------- | ------------------------ |
| `==`     | equal to                 |
| `!=`     | not equal to             |
| `<`      | less than                |
| `<=`     | less than or equal to    |
| `>`      | greater than             |
| `>=`     | greater than or equal to |

```wren
3 < 4 // => true
3 == 4 // => false
```

They are worked out after the arithmetic, and before `&&` and `||`:

```wren
var age = 20
age >= 13 && age < 13 + 7 // => false
```

Python's short form, `13 <= age < 20`, does not work, since the first comparison gives a boolean, which cannot be compared with a number:

```wren
13 <= 15 < 20 // Error: Bool does not implement '<(_)'.
```

`==` and `!=` accept any two values.
Values of different types are never equal, and there is no `===`:

```wren
1 == true // => false
```

Numbers with a fractional part are rarely worth testing with `==`, as the [Numbers concept][concept-numbers] explains.

`<` and the others are only for numbers.
The [Operator Overloading concept][concept-operator-overloading] shows how to define them for your own classes.

## Choosing with `if`

[`if`][ref-guide-if] runs a block of code only if a condition is true.
`else if` and `else` give the alternatives:

```wren
class Ticket {
  static price(age) {
    if (age < 6) {
      return 0
    } else if (age < 18) {
      return 5
    } else {
      return 10
    }
  }
}

Ticket.price(4) // => 0
Ticket.price(6) // => 5
Ticket.price(40) // => 10
```

The conditions are tried from top to bottom, and only the first one that is true counts, so their order matters.

`else` is optional.
Without it, nothing happens if no condition is true.

## Where the lines break

The parentheses around the condition are needed, and the line breaks matter:

- `else` must be on the same line as the `}` before it.
- Braces can be left out if there is a single action, and it is on the same line as the `if`.

```wren
var age = 15
if (age < 18) System.print("child") // => child
```

```wren
if (3 < 4) {
  System.print("less")
}
else { // Error: Expected expression.
  System.print("not less")
}
```

Wren takes the `if` for complete at the end of the line, and does not expect `else` to start a new one.

## Returning early

`return` leaves the method at once.
A method that deals with the special cases first often needs no `else`:

```wren
class Fare {
  static price(age) {
    if (age < 6) return 0
    if (age < 18) return 5
    return 10
  }
}

Fare.price(6) // => 5
```

`if` is a statement and has no value, so the body of such a method cannot be on one line:

```wren
class Discount {
  static rate(age) { if (age < 18) 20 } // Error: Expected expression.
}
```

If a method can come to its end without reaching a `return`, it gives `null` there, so check that every case is covered.

## Choosing a value

The [*conditional operator*][ref-guide-conditional], `condition ? a : b`, has a value: `a` if the condition is true, and `b` if not.
Only the one that is chosen is worked out:

```wren
class Parking {
  static fee(hours) { hours > 2 ? 8 : 3 }
}

Parking.fee(1) // => 3
Parking.fee(5) // => 8
```

It can be split over two lines after the `?` or the `:`.
One inside another is allowed, but `if` is easier to read when there are more than two cases.

It is of no use for choosing between `true` and `false`.
Return the condition itself: `age < 18`, not `age < 18 ? true : false`.

## No `switch`

Wren has no `switch`, `case` or `match`.
A series of `if` and `else if` does the same job, and the [Maps concept][concept-maps] shows how to look up a result in a table instead.

## A single `=`

`=` inside a condition is not an error, but changes the variable:

```wren
var level = 1
if (level = 5) System.print(level) // => 5
```

If a condition seems always to be true, check that it has `==`.

## What counts as true

A condition does not have to be a boolean.
The [Null concept][concept-null] shows which other values count as true.

[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-null]: https://exercism.org/tracks/wren/concepts/null
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-operator-overloading]: https://exercism.org/tracks/wren/concepts/operator-overloading
[ref-guide-conditional]: https://wren.io/control-flow.html#the-conditional-operator-
[ref-guide-if]: https://wren.io/control-flow.html#if-statements
