# About

A function can use the variables that exist where it is written, not only its own parameters:

```wren
var tax = 5
var total = Fn.new {|price| price + tax }
total.call(20) // => 25
```

The function keeps its connection to these variables, wherever it goes.
Such a function is called a [*closure*][ref-guide-closures], because it "closes over" the variables.

## Methods that return a function

A method can make a function that remembers the arguments and variables of the method, even after the method has ended:

```wren
class Make {
  static adder(number) {
    return Fn.new {|n| n + number }
  }

  static twice(function) {
    return Fn.new {|n| function.call(function.call(n)) }
  }
}

var addThree = Make.adder(3)
var addTen = Make.adder(10)
addThree.call(1) // => 4
addTen.call(1) // => 11
Make.twice(addThree).call(1) // => 7
```

Each call of `adder` has its own `number`, so the functions do not disturb each other.

## The variable, not its value

A closure remembers the variable itself, not a copy of the value.
If the variable changes later, the function sees the new value:

```wren
var rate = 2
var convert = Fn.new {|amount| amount * rate }
convert.call(10) // => 20
rate = 3
convert.call(10) // => 30
```

## Keeping state

A closure can also assign to the variables that it remembers.
They keep their value from one call to the next:

```wren
class Counter {
  static start() {
    var count = 0
    return Fn.new {
      count = count + 1
      return count
    }
  }
}

var next = Counter.start()
next.call() // => 1
next.call() // => 2
Counter.start().call() // => 1
```

Nobody but the function can reach `count`, much like a field of an object.
In fact, a closure is a bit like an object with only one method, `call`.
If you need several methods that work with the same data, write a class.

## Closures in loops

A `for` loop makes a new variable in each round, so functions that are made in the loop each remember their own:

```wren
var functions = []
for (i in 1..3) functions.add(Fn.new { i })
functions[0].call() // => 1
functions[2].call() // => 3
```

With `while`, the variable is declared before the loop, so there is only one.
All the functions share it, and see its last value:

```wren
var others = []
var k = 1
while (k <= 3) {
  others.add(Fn.new { k })
  k = k + 1
}
others[0].call() // => 4
```

If this is not what you want, copy the value into a variable that is declared inside the loop.

## Changing outer variables from a block

A block argument is a function too, so it can change the variables around it:

```wren
var sum = 0
[4, 5, 6].each {|n| sum = sum + n }
sum // => 15
```

`each`, which calls a function for every item, comes back in the [Sequences concept][concept-sequences].

## Fields and `this`

In a function that is written inside a method of an object, `this` and the fields are those of that object:

```wren
class Lamp {
  construct new() {
    _on = false
  }

  on { _on }

  makeSwitch() {
    return Fn.new { _on = !_on }
  }
}

var lamp = Lamp.new()
var button = lamp.makeSwitch()
button.call()
lamp.on // => true
```

This is like an arrow function in JavaScript, but not like one written with `function`, where `this` depends on how it is called.

## Remembering results

A closure can hold on to the results of another function, so that they are worked out only once.
This is called [*memoization*][wiki-memoization]:

```wren
class Memo {
  static of(function) {
    var known = {}
    return Fn.new {|n|
      if (!known.containsKey(n)) known[n] = function.call(n)
      return known[n]
    }
  }
}

var calls = 0
var square = Memo.of {|n|
  calls = calls + 1
  return n * n
}
square.call(12) // => 144
square.call(12) // => 144
calls // => 1
```

[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-guide-closures]: https://wren.io/functions.html#closures
[wiki-memoization]: https://en.wikipedia.org/wiki/Memoization
