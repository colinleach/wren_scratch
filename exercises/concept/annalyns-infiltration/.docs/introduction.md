# Introduction

## Booleans

A *boolean* is one of two values, `true` and `false`, always in lower case.

Three operators work on them:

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

`!` goes directly in front of its value.

Methods can take and return booleans, like any other value:

```wren
class Boat {
  static isSafe(isStormy, isInHarbor) { !isStormy || isInHarbor }
}

Boat.isSafe(true, true) // => true
Boat.isSafe(true, false) // => false
```

### Order of operations

`!` comes first, then `&&`, then `||`.
Parentheses change the order:

```wren
true || true && false // => true
(true || true) && false // => false
!false || true // => true
!(false || true) // => false
```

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
