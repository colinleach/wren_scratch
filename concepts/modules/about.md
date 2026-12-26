# About

A program does not have to be in a single file.
Each file of Wren code is a [*module*][ref-guide-modules], and one module can use the classes of another by *importing* them.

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

After `for` come the names that you want to use.
There is no way to import everything at once.

## What can be imported

Everything at the top level of a module can be imported: classes, and variables, including those that hold a function.
There is no `export`, and no `private`: nothing at the top level can be hidden.

A single method cannot be imported, only the class that it belongs to.
This is why each exercise of this track asks for a class with a certain name, and why its tests start with a line such as `import "./lasagna" for Lasagna`.

If the name does not exist in the module, or the module does not exist, the program stops:

```wren
import "random" for Rnadom // Error: Could not find a variable named 'Rnadom' in module 'random'.
```

## Paths and names

| Import                 | Where Wren looks                                         |
| ---------------------- | -------------------------------------------------------- |
| `"./shapes"`           | the file `shapes.wren` in the folder of this file        |
| `"./math/shapes"`      | the file `shapes.wren` in the folder `math` beside it    |
| `"../shapes"`          | the file `shapes.wren` in the folder above               |
| `"random"`             | a module that comes with Wren, or an installed package   |

There is never a `.wren` at the end.
Without `./` at the start, Wren does not look in the folder of the file, which is a common mistake.

A path starts from the file that contains the `import`, not from the folder in which the program was started.

## Another name

If two modules have the same name for something, or a name is too long, `as` gives it another one:

```wren
import "random" for Random as Dice

Dice.new(7).int(1) // => 0
```

## When the code of a module runs

A module is run from top to bottom when it is imported for the first time.
So a `System.print` at the top level of `shapes.wren` would show its text at that moment.
If it is imported again, also from another module, it is not run a second time, and everyone shares the same classes.

Variables are different: `import` makes a new variable with the value at that time.
If `shapes.wren` changes `MaxSide` later, the importing file does not notice.
A static getter of a class always gives the newest value.

`import "./shapes"` without `for` only runs the module.

`import` can also stand inside a block, and then the names are known only there.

## Modules that come with Wren

The *core* classes, such as `List`, `Num` and `Fiber`, are always there, and need no import.

Two [optional modules][ref-module-list] are part of the language:

- `random`, with the class `Random`, which the [Randomness concept][concept-randomness] covers;
- `meta`, with the class `Meta`, which can run code that is in a string.

```wren
import "meta" for Meta

Meta.compileExpression("6 * 7").call() // => 42
```

This track uses [Wren Console][web-console], which has more modules, most of them for working with the computer:

| Module  | Some of its classes       | Use                                          |
| ------- | ------------------------- | -------------------------------------------- |
| `io`    | `File`, `Directory`, `Stdin` | files, folders, and input from the keyboard |
| `os`    | `Process`, `Platform`     | the arguments of the program, and the system |
| `timer` | `Timer`                   | waiting for some time                        |

```wren
import "os" for Process

Process.arguments // => []
```

Other programs that contain Wren, such as games, have other modules, so these cannot be relied on everywhere.

## Packages

Code that others have written comes in *packages*.
Each exercise has a file `package.wren`, which names the packages that the exercise depends on.
The only one is `wren-testie`, which runs the tests.

This command downloads them into a folder called `wren_modules`:

```shell
wrenc package.wren install
```

After that, `import "wren-testie/testie" for Testie` finds the package by its name.

[concept-randomness]: https://exercism.org/tracks/wren/concepts/randomness
[ref-guide-modules]: https://wren.io/modularity.html
[ref-module-list]: https://wren.io/modules/
[web-console]: https://github.com/joshgoebel/wren-console
