# Introduction

## Null

`null` is the value that stands for "nothing here":

```wren
var nickname = null
nickname // => null
```

It is what you get from a variable without a first value, and from a method with a body on several lines that ends without `return`.

`null` is not the same as `0` or an empty string, and it does not have their methods:

```wren
nickname.count // Error: Null does not implement 'count'.
```

If you see `Null` in a message like this, find out which value was missing.

### Checking for null

`==` and `!=` tell whether a value is `null`:

```wren
class Pet {
  static greet(name) {
    if (name == null) return "Hello, you!"
    return "Hello, %(name)!"
  }
}

Pet.greet("Rex") // => Hello, Rex!
Pet.greet(null) // => Hello, you!
```

### What counts as true

A condition can be any value, not only a boolean.
`false` and `null` count as false, and **everything else counts as true**, even `0` and `""`:

```wren
null ? "yes" : "no" // => no
0 ? "yes" : "no" // => yes
"" ? "yes" : "no" // => yes
```

So `if (name)` means "if there is a name", as long as `name` is never `false`.

### A value in place of null

`||` gives its left side if that counts as true, and otherwise its right side.
That makes it a short way to replace `null` with something else:

```wren
null || "unknown" // => unknown
"Rex" || "unknown" // => Rex
```

Several of them in a row give the first value that is not missing:

```wren
null || null || "Bella" // => Bella
```

`&&` gives one of its sides too: the left one if that counts as false, and otherwise the right one.
So its result can be `null` where you expect `false`:

```wren
null && true // => null
```
