# Introduction

## Functions

A *function* is a piece of code that can be used like any other value.
It can be kept in a variable, put in a list, or passed to a method.

Functions are not methods.
A method belongs to a class, but a function is an object of its own, of the class `Fn`.

### Making and calling a function

`Fn.new` is followed by a block of code.
The parameters come first, between two vertical bars:

```wren
var double = Fn.new {|n| n * 2 }
double.call(5) // => 10

var add = Fn.new {|a, b| a + b }
add.call(2, 3) // => 5
```

A function is called with its method `call`.
`double(5)` does not work.

Without parameters, there are no bars:

```wren
var greet = Fn.new { "Hello!" }
greet.call() // => Hello!
```

As with methods, a body on one line returns its value, and a longer one needs `return`:

```wren
var size = Fn.new {|n|
  if (n > 100) return "large"
  return "small"
}
size.call(7) // => small
```

### Passing a function to a method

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

### Block arguments

If the last argument is a function, there is a shorter form.
Leave out `Fn.new`, and write the block after the parentheses:

```wren
Tool.applyTwice(5) {|n| n + 1 } // => 7
```

This is a *block argument*.
It is a normal function, and still counts as an argument: the call is to `applyTwice(_,_)`.

If the function is the only argument, the parentheses are left out as well:

```wren
class Repeat {
  static threeTimes(function) {
    for (i in 1..3) {
      function.call(i)
    }
  }
}

Repeat.threeTimes {|i| System.print("Round %(i)") }
// => Round 1
// => Round 2
// => Round 3
```
