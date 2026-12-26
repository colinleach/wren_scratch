# Introduction

A program does not have to be in a single file.
Each file of Wren code is a *module*, and one module can use the classes of another by *importing* them.

Suppose that there is a file `shapes.wren`:

```wren-ignore
class Square {
  construct new(side) {
    _side = side
  }

  area { _side * _side }
}

var MaxSide = 100
```

Another file in the same folder can use the class and the variable like this:

```wren-ignore
import "./shapes" for Square, MaxSide

System.print(Square.new(3).area) // => 9
System.print(MaxSide) // => 100
```

The path starts with `./` for the same folder, and has no `.wren` at the end.
After `for` come the names that you want to use.
`MaxSide` starts with a capital letter, so that methods can use it too.

The tests of the exercises begin in the same way, which is how they find your solution.

## Modules that come with Wren

Some modules are part of Wren itself, and are imported by their name, without a path:

```wren
import "random" for Random

var generator = Random.new()
generator.int(10) < 10 // => true
```

`Random.new()` makes an object that gives random numbers, and `int(10)` asks it for a whole number from 0 to 9.
