# Introduction

## Conditionals

### Comparisons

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

### Choosing with `if`

`if` runs a block of code only if a condition is true.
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

The conditions are tried from top to bottom, and only the first one that is true counts.
So `age < 18` does not have to say again that `age` is at least 6.

The parentheses around the condition are needed.
`else` must be on the same line as the `}` before it.

### Returning early

`return` leaves the method at once, so the same method can be written without `else`:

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

The braces can be left out if there is a single action, and it is on the same line as the `if`.

`if` has no value of its own, so each branch needs its `return`, and the body of the method cannot be on one line.

### Choosing a value

The *conditional operator*, `condition ? a : b`, does have a value.
It is `a` if the condition is true, and `b` if not:

```wren
class Parking {
  static fee(hours) { hours > 2 ? 8 : 3 }
}

Parking.fee(1) // => 3
Parking.fee(5) // => 8
```
