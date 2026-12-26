# Introduction

## Loops

A *loop* runs the same code several times.

### Going through the items

A `for` loop takes the items of a list one by one, and runs its block for each of them:

```wren
for (name in ["Ana", "Ben"]) {
  System.print("Hello, %(name)!")
}
// => Hello, Ana!
// => Hello, Ben!
```

`name` is a new variable that only exists inside the loop.

A string gives its characters, and a range its numbers:

```wren
for (number in 1..3) {
  System.print(number * number)
}
// => 1
// => 4
// => 9
```

### Adding things up

To keep a result, declare a variable before the loop, and assign a new value to it inside:

```wren
class Shop {
  static total(prices) {
    var sum = 0
    for (price in prices) {
      sum = sum + price
    }
    return sum
  }
}

Shop.total([3, 5, 2]) // => 10
Shop.total([]) // => 0
```

Wren has no `+=` or `++`.

A variable that is declared inside a block is gone at the end of the block, so `var sum = 0` must come before the loop.
If it were inside, `return sum` would give the error `Shop metaclass does not implement 'sum'.`, since Wren would look for a method of that name.

### Changing the items of a list

The variable of the loop is only a name for the item, so assigning to it does not change the list.
To do that, loop over the positions, and assign to the item at each one:

```wren
var prices = [3, 5, 2]
for (i in 0...prices.count) {
  prices[i] = prices[i] * 2
}
prices // => [6, 10, 4]
```

With three dots, the range stops at the last position, and is empty if the list is.

### Repeating while a condition is true

A `while` loop checks its condition before each round, and ends when it is no longer true:

```wren
var number = 1
while (number < 100) {
  number = number * 3
}
number // => 243
```

It also helps to count in steps other than 1:

```wren
var i = 0
while (i < 10) {
  System.print(i)
  i = i + 4
}
// => 0
// => 4
// => 8
```

Something in the block has to make the condition false at some point, or the loop never ends.

### Leaving a loop early

`return` inside a loop leaves the whole method, which is useful when searching:

```wren
class Search {
  static firstNegative(numbers) {
    for (number in numbers) {
      if (number < 0) return number
    }
    return null
  }
}

Search.firstNegative([4, -2, 7, -9]) // => -2
```

`break` leaves only the loop, and `continue` goes straight on to its next round:

```wren
for (number in [4, 0, -2, 7]) {
  if (number == 0) continue
  if (number < 0) break
  System.print(number)
}
// => 4
```
