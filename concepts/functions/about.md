# About

A [*function*][ref-guide-functions] is a piece of code that can be used like any other value.
It can be kept in a variable, put in a list or a map, or passed to a method.

Functions are not methods.
A method belongs to a class, but a function is an object of its own, of the class [`Fn`][ref-core-fn].

## Making and calling a function

`Fn.new` is followed by a block of code.
The parameters come first, between two vertical bars:

```wren
var double = Fn.new {|n| n * 2 }
double.call(5) // => 10

var greet = Fn.new { "Hello!" }
greet.call() // => Hello!
```

A function is called with its method `call`.
Wren takes `double(5)` for the call of a method named `double`, not of the function in the variable, so it does not work.

As with methods, a body on one line returns its value, and a longer one gives `null` unless it has `return`:

```wren
var size = Fn.new {|n|
  if (n > 100) return "large"
  return "small"
}
size.call(7) // => small

var forgotten = Fn.new {|n|
  n * 2
}
forgotten.call(7) // => null
```

`return` leaves only the function, not the method in which it is written.

## The number of arguments

The getter `arity` gives the number of parameters.
Too few arguments are an error, but extra ones are ignored, unlike with methods:

```wren
double.arity // => 1
double.call(5, 6) // => 10
double.call() // Error: Function expects more arguments.
```

A method can use this to offer more than a function needs.
For example, it may pass an item and its position, while the function takes only the item.

## Passing a function to a method

A method can take a function as an argument, and call it when it needs to:

```wren
class Tool {
  static applyTwice(value, function) {
    var first = function.call(value)
    return function.call(first)
  }
}

Tool.applyTwice(5, double) // => 20
```

The method decides *when* to call the function and with which values, and the caller decides *what* it does.
Functions or methods that work with other functions are called [*higher-order functions*][wiki-higher-order].

## Block arguments

If the last argument is a function, there is a shorter form, the [*block argument*][ref-guide-block].
Leave out `Fn.new`, and write the block after the parentheses:

```wren
Tool.applyTwice(5) {|n| n + 1 } // => 7
```

It is a normal function, and still counts as an argument: the call is to `applyTwice(_,_)`.

If the function is the only argument, the parentheses are left out as well:

```wren
class Repeat {
  static threeTimes(function) {
    for (i in 1..3) function.call(i)
  }
}

Repeat.threeTimes {|i| System.print("Round %(i)") }
// => Round 1
// => Round 2
// => Round 3
```

`Fn.new` itself is an example of this: it is a constructor with a block argument.

Many methods of Wren take a block argument, as the [Sequences concept][concept-sequences] shows.

## Methods as arguments

A method is not a value, so its name alone cannot be passed as an argument.
The name would be a call, and Wren looks for a getter:

```wren
class Calculator {
  static square(n) { n * n }
  static wrong(n) { Tool.applyTwice(n, square) }
}
```

```wren
Calculator.wrong(3) // Error: Calculator metaclass does not implement 'square'.
```

Wrap the method in a function instead:

```wren
Tool.applyTwice(3) {|n| Calculator.square(n) } // => 81
```

## A table of functions

Since functions are values, a map can hold them.
That can replace a series of `if`:

```wren
var operations = {
  "add": Fn.new {|a, b| a + b },
  "multiply": Fn.new {|a, b| a * b }
}

operations["multiply"].call(6, 7) // => 42
```

## When to use a method, and when a function

Use a method for anything that has a name and is used in several places.
Use a function when a piece of code has to be handed over to someone else.

A function can also use the variables around it, which is the subject of the [Closures concept][concept-closures].

[concept-closures]: https://exercism.org/tracks/wren/concepts/closures
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[ref-core-fn]: https://wren.io/modules/core/fn.html
[ref-guide-block]: https://wren.io/functions.html#block-arguments
[ref-guide-functions]: https://wren.io/functions.html
[wiki-higher-order]: https://en.wikipedia.org/wiki/Higher-order_function
