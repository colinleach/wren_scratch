# About

A *loop* runs the same code several times.
Wren has two kinds: `for` works through a sequence of values, and `while` goes on as long as a condition is true.

## Going through the items

A [`for` loop][ref-guide-for] takes the items of a list one by one, and runs its block for each of them:

```wren
for (name in ["Ana", "Ben"]) {
  System.print("Hello, %(name)!")
}
// => Hello, Ana!
// => Hello, Ben!
```

It works for everything that is a *sequence*.
A list gives its items, a range its numbers, a string its characters, and a map its entries, which the [Maps concept][concept-maps] covers:

```wren
for (number in 1..3) {
  System.print(number * number)
}
// => 1
// => 4
// => 9

for (letter in "Hi") {
  System.print(letter)
}
// => H
// => i
```

A single number is not a sequence, which is a common mistake:

```wren
for (i in 5) System.print(i) // Error: Num does not implement 'iterate(_)'.
```

If the sequence is empty, the block does not run at all.

As with `if`, the braces can be left out if there is a single action on the same line.

## Adding things up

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

A new list can be built in the same way, starting from `[]`, with `add` in the loop.

## Block scope

A variable belongs to the block in which it is declared, and is gone at the end of it.
This is its [*scope*][ref-guide-scope]:

```wren
for (i in 1..3) {
  var square = i * i
}
square // Error: Variable is used but not defined.
```

In a method, the message is a different one, such as `Shop metaclass does not implement 'square'.`, since Wren then looks for a method of that name.

The same goes for the variable of the loop, and for the blocks of `if` and `while`.
A `var` inside a block makes a new variable, even if there is one with the same name outside, so leave out `var` to change the outer one:

```wren
var best = 0
for (score in [4, 9, 6]) {
  if (score > best) best = score
}
best // => 9
```

## Changing the items of a list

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
Mind that `0..prices.count - 1` is not the same: for an empty list it is `0..-1`, which goes *down*, and has two numbers in it.

Do not add or remove items while a loop goes through the list, since it will skip some of them:

```wren
var letters = ["a", "b", "c", "d"]
for (letter in letters) letters.remove(letter)
letters // => [b, d]
```

## Repeating while a condition is true

A [`while` loop][ref-guide-while] checks its condition before each round, and ends when it is no longer true:

```wren
var number = 1
while (number < 100) {
  number = number * 3
}
number // => 243
```

Use it when the number of rounds is not known beforehand, or to count in steps other than 1:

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

Something in the block has to make the condition false at some point.
If your tests never finish, look for a `while` loop that does not do so.

## Leaving a loop early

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

The last `return` comes after the loop, not in an `else` inside it, since all the items must be looked at before giving up.

[`break`][ref-guide-break] leaves only the loop, and `continue` goes straight on to its next round:

```wren
for (number in [4, 0, -2, 7]) {
  if (number == 0) continue
  if (number < 0) break
  System.print(number)
}
// => 4
```

With one loop inside another, they apply to the inner one.

`while (true)` with a `break` inside gives a loop whose end is somewhere in the middle.

## Without a loop

Many loops can be written in a shorter way with methods such as `map` and `where`, which are the subject of the [Sequences concept][concept-sequences].

[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-guide-break]: https://wren.io/control-flow.html#break-statements
[ref-guide-for]: https://wren.io/control-flow.html#for-statements
[ref-guide-scope]: https://wren.io/variables.html#scope
[ref-guide-while]: https://wren.io/control-flow.html#while-statements
