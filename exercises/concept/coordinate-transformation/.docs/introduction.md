# Introduction

## Closures

A function can use the variables that exist where it is written, not only its own parameters:

```wren
var tax = 5
var total = Fn.new {|price| price + tax }
total.call(20) // => 25
```

The function keeps its connection to these variables, wherever it goes.
Such a function is called a *closure*.

### Methods that return a function

A method can make a function that remembers the arguments of the method, even after the method has ended:

```wren
class Make {
  static adder(number) {
    return Fn.new {|n| n + number }
  }
}

var addThree = Make.adder(3)
var addTen = Make.adder(10)
addThree.call(1) // => 4
addTen.call(1) // => 11
```

Each call of `adder` has its own `number`, so the two functions do not disturb each other.

A function can be remembered in the same way.
Here, the new function calls the old one:

```wren
class Change {
  static twice(function) {
    return Fn.new {|n| function.call(function.call(n)) }
  }
}

Change.twice(addThree).call(1) // => 7
```

### Keeping state

A closure can also assign to the variables that it remembers.
The parameters of the method count as variables here too.
They all keep their value from one call to the next:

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

Declare the variable *outside* the function, as here.
With `var count = 0` inside, every call would start again from 0.

Nobody but the function can reach `count`.
